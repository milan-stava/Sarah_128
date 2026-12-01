// Main CODE payload from a complete BASIC + main + bank-6 loader tape.
module.exports=function(file){
 const bytes=require('fs').readFileSync(file),blocks=[];
 for(let p=0;p<bytes.length;){
  const n=bytes.readUInt16LE(p);
  if(n<2||p+2+n>bytes.length)throw Error('Invalid TAP block');
  blocks.push(bytes.subarray(p+3,p+n+1));p+=n+2;
 }
 if(blocks.length!==6)throw Error('Expected complete SARA loader TAP');
 return blocks[3];
};
