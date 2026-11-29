let cart=[];
function addToCart(id,name,price,mode='fixed'){
 if(mode==='sqft'){
  const w=Number(prompt('Enter width in FEET (ft):','')); if(!Number.isFinite(w)||w<=0)return;
  const h=Number(prompt('Enter height in FEET (ft):','')); if(!Number.isFinite(h)||h<=0)return;
  const areaSqft=w*h; cart.push({id,name,price,qty:1,width_ft:w,height_ft:h,area_sqft:areaSqft,description:`Size: ${w} ft × ${h} ft = ${areaSqft.toFixed(2)} sq ft`});
 }else{let found=cart.find(x=>x.id===id);if(found)found.qty+=1;else cart.push({id,name,price,qty:1});}
 renderCart();
}
function addCustomItem(){
 const name=document.getElementById('customName')?.value.trim();
 const description=document.getElementById('customDescription')?.value.trim()||'';
 const price=Number(document.getElementById('customPrice')?.value||0);
 const qty=Number(document.getElementById('customQty')?.value||1);
 if(!name||price<=0||qty<=0){alert('Enter item name, valid price and quantity.');return;}
 cart.push({id:0,name,description,price,qty});
 ['customName','customDescription','customPrice'].forEach(id=>{const e=document.getElementById(id);if(e)e.value='';});
 renderCart();
}
function renderCart(){
 const box=document.getElementById('cartItems');if(!box)return;box.innerHTML='';
 if(!cart.length)box.innerHTML='<div class="empty">Your cart is empty.</div>';
 cart.forEach((x,i)=>{
  const row=document.createElement('div');row.className='cart-line';
  const title=document.createElement('div');const b=document.createElement('b');b.textContent=x.name;title.appendChild(b);
  const sm=document.createElement('small');sm.textContent=(x.description?x.description+' · ':'')+'₱'+Number(x.price).toFixed(2)+(x.area_sqft?' / sqft':' each');title.appendChild(sm);
  const qty=document.createElement('label');qty.className='qty-select';qty.textContent='Quantity';const q=document.createElement('input');q.type='number';q.min='0.01';q.step='0.01';q.inputMode='decimal';q.value=x.qty;q.setAttribute('aria-label','Quantity for '+x.name);q.onchange=()=>{const v=Number(q.value);if(!Number.isFinite(v)||v<=0){q.value=x.qty;return;}x.qty=v;renderCart();};qty.appendChild(q);
  const rm=document.createElement('button');rm.type='button';rm.className='cart-remove';rm.textContent='×';rm.setAttribute('aria-label','Remove '+x.name+' from current sale');rm.title='Remove item';rm.onclick=()=>{cart.splice(i,1);renderCart();};
  const lineTotal=x.qty*x.price*(x.area_sqft||1);row.append(title,q,document.createTextNode('₱'+lineTotal.toFixed(2)),rm);box.appendChild(row);
 });
 const sub=cart.reduce((a,x)=>a+x.qty*x.price*(x.area_sqft||1),0),discInput=Math.max(0,Number(document.getElementById('discount')?.value||0)),mode=document.getElementById('discountMode')?.value||'amount',disc=mode==='percent'?sub*Math.min(100,discInput)/100:Math.min(sub,discInput),total=Math.max(0,sub-disc);
 document.getElementById('subtotal').textContent='₱'+sub.toFixed(2);const da=document.getElementById('discountAmount');if(da)da.textContent='₱'+disc.toFixed(2);document.getElementById('total').textContent='₱'+total.toFixed(2);
 const paid=document.getElementById('paid');if(paid)paid.min=total;
}
function clearCart(){cart=[];renderCart();}
function prepareCheckout(){
 if(!cart.length){alert('Add at least one item.');return false;}
 document.getElementById('cartJson').value=JSON.stringify(cart);
 const total=Number(document.getElementById('total').textContent.replace(/[₱,]/g,'')),paid=Number(document.getElementById('paid').value||0);
 if(paid<total){alert('Amount paid is not enough.');return false;}return confirm('Complete this sale and open the printable receipt?');
}
function editJob(id,title,description,qty,total){
 const t=prompt('Edit job title / item list:',title);if(t===null)return;
 const d=prompt('Edit item description:',description);if(d===null)return;
 const q=prompt('Quantity:',qty);if(q===null||Number(q)<=0)return;
 const v=prompt('Updated total price (cannot be lower than amount already paid):',total);if(v===null||Number(v)<0)return;
 document.getElementById('jobId').value=id;document.getElementById('jobTitle').value=t;document.getElementById('jobDescription').value=d;document.getElementById('jobQuantity').value=q;document.getElementById('jobTotal').value=v;document.getElementById('editJobForm').submit();
}
function filterPosProducts(){const q=(document.getElementById('productSearch')?.value||'').toLowerCase();const cat=(document.getElementById('productCategory')?.value||'all').toLowerCase();const tiles=[...document.querySelectorAll('.product-tile')];tiles.sort((a,b)=>{const ca=a.dataset.category||'',cb=b.dataset.category||'';return ca.localeCompare(cb)||a.querySelector('b').textContent.localeCompare(b.querySelector('b').textContent);}).forEach(t=>document.getElementById('productGrid')?.appendChild(t));tiles.forEach(t=>{const matchCat=cat==='all'||t.dataset.category===cat;const matchSearch=(t.dataset.search||'').includes(q);t.style.display=matchCat&&matchSearch?'flex':'none';});}
document.getElementById('productSearch')?.addEventListener('input',filterPosProducts);document.getElementById('productCategory')?.addEventListener('change',filterPosProducts);filterPosProducts();
renderCart();

// Quotation builder: product-backed and custom lines, with sqft pricing kept separate from quantity.
let quoteLines=[];
function quoteMoney(v){return '₱'+Number(v||0).toFixed(2);}
function qLineKey(x){return [Number(x.id||0),String(x.name||'').trim().toLowerCase(),String(x.description||'').trim().toLowerCase(),Number(x.price||0),Number(x.width_ft||0),Number(x.height_ft||0)].join('|');}
function addQuoteProduct(){
 const sel=document.getElementById('quoteProduct'),o=sel?.selectedOptions[0];if(!o||!o.value){alert('Select a product or service first.');return;}
 const mode=o.dataset.mode||'fixed',qty=Number(document.getElementById('quoteProductQty').value||1);if(qty<=0){alert('Quantity must be greater than zero.');return;}
 let w=null,h=null,desc='';if(mode==='sqft'){w=Number(document.getElementById('quoteWidth').value||0);h=Number(document.getElementById('quoteHeight').value||0);if(w<=0||h<=0){alert('Enter width and height in feet.');return;}desc=`Size: ${w} ft × ${h} ft = ${(w*h).toFixed(2)} sqft`;}
 const item={id:Number(o.value),name:o.dataset.name,description:desc,price:Number(o.dataset.price),qty,width_ft:w,height_ft:h,mode};const key=qLineKey(item),existing=quoteLines.find(x=>qLineKey(x)===key);if(existing)existing.qty+=qty;else quoteLines.push(item);renderQuoteLines();
}
function addQuoteCustom(){const name=document.getElementById('quoteCustomName').value.trim(),description=document.getElementById('quoteCustomDescription').value.trim(),price=Number(document.getElementById('quoteCustomPrice').value||0),qty=Number(document.getElementById('quoteCustomQty').value||1);if(!name||price<=0||qty<=0){alert('Enter custom item name, valid price and quantity.');return;}const item={id:0,name,description,price,qty,mode:'fixed'},key=qLineKey(item),existing=quoteLines.find(x=>qLineKey(x)===key);if(existing)existing.qty+=qty;else quoteLines.push(item);['quoteCustomName','quoteCustomDescription','quoteCustomPrice'].forEach(id=>document.getElementById(id).value='');renderQuoteLines();}
function renderQuoteLines(){
 const box=document.getElementById('quoteItemRows');if(!box)return;let total=0;box.innerHTML='';if(!quoteLines.length){box.innerHTML='<p class="muted">No items added yet.</p>';document.getElementById('quoteGrandTotal').textContent=quoteMoney(0);const ss=document.getElementById('quoteSubtotal'),dd=document.getElementById('quoteDiscountAmount');if(ss)ss.textContent=quoteMoney(0);if(dd)dd.textContent=quoteMoney(0);return;}
 const table=document.createElement('table');table.innerHTML='<tr><th>Item / Description</th><th>Qty</th><th>Price</th><th>Amount</th><th></th></tr>';
 quoteLines.forEach((x,i)=>{const area=x.mode==='sqft'&&x.width_ft&&x.height_ft?x.width_ft*x.height_ft:1,line=x.qty*x.price*area;total+=line;const tr=document.createElement('tr');const itemCell=document.createElement('td');const name=document.createElement('input');name.value=x.name;name.setAttribute('aria-label','Item name');name.onchange=()=>{x.name=name.value.trim();};itemCell.appendChild(name);const description=document.createElement('input');description.value=x.description||'';description.placeholder='Description / size';description.setAttribute('aria-label','Item description');description.onchange=()=>{x.description=description.value;};itemCell.appendChild(description);tr.appendChild(itemCell);
 const qcell=document.createElement('td'),qty=document.createElement('input');qty.type='number';qty.min='.01';qty.step='.01';qty.value=x.qty;qty.style.width='75px';qty.onchange=()=>{const v=Number(qty.value);if(v>0){x.qty=v;renderQuoteLines();}};qcell.appendChild(qty);tr.appendChild(qcell);
 const pcell=document.createElement('td'),price=document.createElement('input');price.type='number';price.min='.01';price.step='.01';price.value=x.price;price.style.width='95px';price.onchange=()=>{const v=Number(price.value);if(v>0){x.price=v;renderQuoteLines();}};pcell.appendChild(price);if(x.mode==='sqft'){const dims=document.createElement('small');dims.textContent='per sqft · '+(x.width_ft||0)+' × '+(x.height_ft||0)+' ft';pcell.appendChild(dims);}tr.appendChild(pcell);
 const amount=document.createElement('td');amount.textContent=quoteMoney(line);tr.appendChild(amount);const action=document.createElement('td'),remove=document.createElement('button');remove.type='button';remove.className='btn small danger';remove.textContent='Remove';remove.onclick=()=>{quoteLines.splice(i,1);renderQuoteLines();};action.appendChild(remove);tr.appendChild(action);table.appendChild(tr);
 });box.appendChild(table);const di=Number(document.getElementById('quoteDiscount')?.value||0),dm=document.getElementById('quoteDiscountMode')?.value||'amount',discount=dm==='percent'?total*Math.min(100,Math.max(0,di))/100:Math.min(total,Math.max(0,di));const ss=document.getElementById('quoteSubtotal'),dd=document.getElementById('quoteDiscountAmount');if(ss)ss.textContent=quoteMoney(total);if(dd)dd.textContent=quoteMoney(discount);document.getElementById('quoteGrandTotal').textContent=quoteMoney(Math.max(0,total-discount));
}
function prepareQuotation(){if(!quoteLines.length){alert('Add at least one item to the quotation.');return false;}const form=document.getElementById('quotationForm');if(form?.dataset.submitted==='1')return false;document.getElementById('quotationItemsJson').value=JSON.stringify(quoteLines);if(form)form.dataset.submitted='1';const btn=form?.querySelector('button[type=submit],button:not([type])');if(btn){btn.disabled=true;btn.textContent='Saving...';}return true;}
document.getElementById('quoteProduct')?.addEventListener('change',e=>{const sqft=e.target.selectedOptions[0]?.dataset.mode==='sqft';document.getElementById('quoteWidthWrap').hidden=!sqft;document.getElementById('quoteHeightWrap').hidden=!sqft;});
if(document.getElementById('quotationForm')){quoteLines=(window.quoteInitialItems||[]).map(x=>({...x,mode:x.width_ft&&x.height_ft?'sqft':'fixed'}));if(window.quoteInitialDiscount){document.getElementById('quoteDiscountMode').value=window.quoteInitialDiscount.mode||'amount';document.getElementById('quoteDiscount').value=window.quoteInitialDiscount.value||0;}renderQuoteLines();}

// POS quick calculator (standalone; does not change cart totals)
let calcBuffer='0',calcStored=null,calcOperator=null,calcNewValue=false;
function calcRender(){const el=document.getElementById('calcDisplay');if(el)el.textContent=calcBuffer;}
function calcClear(){calcBuffer='0';calcStored=null;calcOperator=null;calcNewValue=false;calcRender();}
function calcInput(v){if(['+','−','×','÷'].includes(String(v))){calcStored=Number(calcBuffer);calcOperator=String(v);calcNewValue=true;return;}if(v==='.'&&calcBuffer.includes('.'))return;calcBuffer=calcNewValue?(v==='.'?'0.':String(v)):(calcBuffer==='0'&&v!=='.'?String(v):calcBuffer+String(v));calcNewValue=false;calcRender();}
function calcEquals(){if(calcStored===null||!calcOperator)return;const b=Number(calcBuffer);let r=calcOperator==='+'?calcStored+b:calcOperator==='−'?calcStored-b:calcOperator==='×'?calcStored*b:(b===0?'Error':calcStored/b);calcBuffer=typeof r==='number'&&Number.isFinite(r)?String(Math.round(r*1000000)/1000000):String(r);calcStored=null;calcOperator=null;calcNewValue=true;calcRender();}
