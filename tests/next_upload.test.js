// Actual assembled Next upload splitter, UART transmit routine and ACK timeout.
const fs=require('fs'),vm=require('vm'),assert=require('assert');
vm.runInThisContext(fs.readFileSync('tests/z80-directory.js','utf8'));
const dot=process.argv.includes('--dot');
const S={};for(const m of fs.readFileSync(dot?'build/dot-a2.sym':'build/next.sym','utf8').matchAll(/^v(?:next|dot)\.(\S+): EQU 0x([0-9A-F]+)/gmi))S[m[1]]=parseInt(m[2],16);
const image=fs.readFileSync(dot?'build/dot-main.bin':'build/next-main.bin');
let checks=0;const ok=(v,s)=>{assert(v,s);checks++;};
if(dot){
 for(const initial of [7,8,12,14]){
  const changes=[];
  const u=makeCpu([],[],S,{image,hook(pc,r){
   if(pc===S.find_out_speed)throw Error('Next must not scan baud rates during FTP');
   if(pc===S.set_ud_speed_a){changes.push([r.de>>8,r.a]);return {ret:true,carry:false};}
  }});
  u.m[S.flag1]=64;u.m[S.flag1+7]=initial;u.m[S.flag1+8]=14;
  u.call(S.ftp_upload_baud_begin);
  ok(u.m[S.flag1+7]===12,'Next upload speed');
  u.call(S.ftp_upload_baud_restore);
  ok(u.m[S.flag1+7]===initial&&u.m[S.ftp_upload_baud_saved]===255,'restore verified baud');
  assert.deepEqual(changes,initial===12?[]:[[initial,12],[12,initial]]);
 }
 for(const [events,expected] of [[[6,4],4],[[6,5],5],[[6,6,4],4]]){
  const u=makeCpu([],[],S,{image,hook(pc){
   if(pc===S.at_next_event)return {ret:true,a:events.shift()};
  }});
  u.m[S.ftp_upload_wait]=1;
  const result=u.call(S.at_wait_send);
  ok(!events.length&&result.a===expected&&result.carry===(expected===5),'busy during payload ACK waits for terminal result');
 }
 for(const [phase,event,code] of [['P',6,6],['S',5,8]]){
  const stop={};let original=0;
  const u=makeCpu([],[],S,{image,hook(pc,r){
   if([S.set_20mhz,S.set_7mhz,S.set_3_5mhz,S.tree_error_cleanup,S.ftp_poll_delay,S.send_data,S.next_upload_data].includes(pc))return {ret:true,z:true,carry:false};
   if(pc===S.cipsend_lod)return {ret:true,a:phase==='P'?event:3,carry:phase==='P'};
   if(pc===S.at_wait_send)return {ret:true,a:event,carry:true};
   if(pc===S.send_abort)throw Error('ABOR masked failed UART operation');
   if(pc===S.ftp_recovery_begin){original=r.m[S.ftp_last_error];throw stop;}
  }});
  try{u.call(S.ftp_upl_send,{bc:256});}catch(e){if(e!==stop)throw e;}
  ok(original===code&&u.m[S.next_upload_phase]===phase.charCodeAt(0)&&u.m[S['next_upload_fault.event']]===48+event,'retain first failed block operation');
 }
 {
  const stop={};let displayed=0;
  const u=makeCpu([],[],S,{image,hook(pc,r){
   if([S.at_probe_drain,S.at_reset_stream,S.passive_receive_off,S.ftp_upload_baud_restore,S.ftp_mark_disconnected,S.print_ez1,S.PRINT].includes(pc))return {ret:true,carry:false};
   if(pc===S.auto_login||pc===S.menu_bank_call)throw Error('upload recovery selected another profile');
   if(pc===S.display_error){displayed=r.bc&255;throw stop;}
  }});
  u.m[S.next_upload_phase]=83;u.m[S.ftp_last_error]=48;u.m[S.startup_cfg_pending]=1;
  try{u.call(S['ftp_recovery_begin.closed']);}catch(e){if(e!==stop)throw e;}
  ok(displayed===48&&u.m[S.next_upload_phase]===0,'failed upload reports original error without login');
 }
 for(const [entry,command] of [['next_upload_request','cipsend_lod'],['next_close_request','at_send_ok']]){
  for(const responses of [[6,6,1],[6,6,6],[2],[5]]){
   let calls=0,delays=0;
   const u=makeCpu([],[],S,{image,hook(pc,r){
    if(pc===S[command]){
     if(command==='at_send_ok')assert.equal(r.hl,S.at_cipclose1);
     const a=responses[calls++];return {ret:true,a,carry:a!==1};
    }
    if(pc===S.ftp_poll_delay){delays++;return {ret:true};}
   }});
   const result=u.call(S[entry],{hl:S.at_cipclose1});
   ok(calls===responses.length&&delays===calls-1&&result.carry===(responses.at(-1)!==1),'only explicit busy retries, max three attempts');
  }
 }
 {
  let closed=0;
  const u=makeCpu([],[],S,{image,hook(pc,r){
   if(pc===0x2023){assert.equal(r.a,7);closed++;return {ret:true,carry:false};}
  }});
  u.m[S.file_handle]=7;u.m[S.next_upload_open]=1;
  u.call(S.next_upload_release);u.call(S.next_upload_release);
  ok(closed===1,'upload handle released once');
 }
 const payload=Buffer.from(Array.from({length:256},(_,i)=>i));
 const queued=makeCpu([],[],S,{image,statusBits:0x09});
 queued.m[S.next_upload_phase]=68;
 ok(queued.call(S.send_byte,{a:42,carry:true}).carry&&queued.sent.length===0,'payload waits until TX FIFO empty');
 const u=makeCpu([],[],S,{image,statusBits:0x19,txBusy:1,txHoldPolls:1,checkTxReady:true});
 u.m[S.next_upload_phase]=68;
 u.m.set(payload,0xc000);
 const result=u.call(S.next_upload_data,{hl:0xc000,bc:payload.length});
 ok(result.z&&result.polls===512&&Buffer.from(u.sent).equals(payload),'TX retries only before OUT, never on RX near full');
 for(const fault of [4,64]){
  let code;const stop={};
  const tx=makeCpu([],[],S,{image,statusBits:fault,hook(pc,r){
   if(pc===S.error_handler){code=r.bc&255;throw stop;}
  }});
  try{tx.call(S.next_upload_data,{hl:0xc000,bc:1});}catch(e){if(e!==stop)throw e;}
  ok(code===52&&tx.sent.length===0,'RX failure is detected before writing');
 }
}
{
 const sent=[],sizes=[];
 const data=Buffer.from(Array.from({length:2305},(_,i)=>(i*31)&255));
 const u=makeCpu([],[],S,{image,statusBits:0x10,checkTxReady:true,hook(pc,r){
  if(dot&&[S.set_20mhz,S.set_7mhz].includes(pc))throw Error('CPU speed changed during a block');
  if([S.set_20mhz,S.set_7mhz,S.KEYSCAN].includes(pc))return {ret:true,a:0};
  if(pc===S.cipsend_lod){sizes.push(r.m[S.ftp_upl_len]+256*r.m[S.ftp_upl_len+1]);return {ret:true,carry:false};}
  if(pc===S.send_byte){sent.push(r.a);return {ret:true,carry:false};}
  if(pc===S.at_wait_send){return {ret:true,carry:false,a:4};}
 }});
 u.m.set(data,0xc000);
 u.m[S.portion_len]=data.length&255;u.m[S.portion_len+1]=data.length>>8;
 u.call(S.ftp_send_loop);
 ok(sizes.join(',')===(dot?'2048,257':'256,256,256,256,256,256,256,256,256,1'),'Next upload requests bounded binary chunks');
 ok(Buffer.from(dot?u.sent:sent).equals(data),'every binary byte sent once, in order');
}
for(const cancel of [false,true]){
 let polls=0,reason;const stop={};
 const u=makeCpu([],[],S,{image,onIn:()=>0x33,onOut(){},hook(pc,r){
  if(pc===S.rece_byte){polls++;if(polls>128)throw Error('ACK timeout is unbounded');return {ret:true,z:true,carry:false,bc:1};}
  if(pc===S.inkey)return {ret:true,a:cancel?98:0};
  if(pc===S.error_handler||pc===S.ful_abort){reason=r.bc&255;throw stop;}
 }});
 u.m[S.ftp_upload_wait]=1;
 try{u.call(S.ftp_read_byte);}catch(e){if(e!==stop)throw e;}
 ok(reason===(cancel?20:48),cancel?'B still aborts':'missing SEND OK reaches timeout');
}
console.log({checks});
