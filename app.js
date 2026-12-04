'use strict';
const {history, scenarios, outages} = window.study;
const eventNames = {
  NOTAM:'FAA NOTAM · Jan 2023', CROWDSTRIKE:'CrowdStrike · Jul 2024',
  NEWARK:'Newark telecom · Apr 2025', FAA_NOV:'FAA ground stop · Nov 2026',
  DELTA_DEC:'Delta IT · Dec 2026'
};
const el = id => document.getElementById(id);
const number = new Intl.NumberFormat('en-US');
const money = new Intl.NumberFormat('en-US',{style:'currency',currency:'USD',maximumFractionDigits:2});
const percent = (n,d) => d ? (100*n/d).toFixed(2)+'%' : '—';
for (const key of Object.keys(eventNames)) el('event').add(new Option(eventNames[key],key));
el('event').value = 'CROWDSTRIKE';

function renderHistory() {
  const key = el('event').value;
  const event = outages.find(item => item.event_id === key);
  const rows = history.filter(item => item.event === key);
  const body = el('history');
  body.replaceChildren();
  el('event-note').textContent = [event.scope, event.documented_interval,
    event.operational_recovery, rows.length ? '' : 'BTS flight records are outside the verified release.']
    .filter(Boolean).join(' · ');
  for (const {day,carrier,actual:a,control:b,control_days} of rows) {
    const row = body.insertRow();
    for (const value of [day,carrier,number.format(a[0]),percent(a[1],a[0]),
      percent(b[1],b[0]),percent(a[4],a[3]),percent(b[4],b[3]),control_days]) {
      row.insertCell().textContent = value;
    }
  }
  if (!rows.length) {
    const cell = body.insertRow().insertCell();
    cell.colSpan = 8;
    cell.textContent = 'No event-day or matched flight metrics available.';
  }
}
function renderModel() {
  const s = scenarios.find(item => item.scenario === el('scenario').value);
  const rate = s.ops_usd_hr + s.pax_hr*s.pax_usd;
  const incident = s.fixed_usd + rate*s.downtime_min/60;
  const minutes = Math.min(Number(el('minutes').value),s.downtime_min);
  const savings = minutes*rate/60;
  const costDL = s.delta_handling+s.delta_care+s.delta_capacity;
  const costPartner = s.partner_fare+s.partner_handling+s.partner_care;
  const net = costDL-costPartner;
  const hours = s.delta_hours-s.partner_hours;
  const seats = Math.min(s.eligible_pax,s.partner_seats);
  const move = net>0 && hours>0 ? seats : 0;
  el('metrics').innerHTML = [
    ['Incremental incident cost',money.format(incident)],
    ['Avoidable cost per hour',money.format(rate)],
    ['Savings from first hour',money.format(rate*Math.min(s.downtime_min,60)/60)]
  ].map(([label,value])=>'<div class="metric"><span>'+label+'</span><strong>'+value+'</strong></div>').join('');
  el('backup').textContent = number.format(Math.ceil(s.backup_usd_yr/savings))+
    ' comparable outages/year at '+money.format(savings)+' saved per event and '+
    money.format(s.backup_usd_yr)+' annualized cost. Effective reduction: '+minutes+' min.';
  el('rebook').textContent = 'Delta '+money.format(costDL)+' / '+s.delta_hours+
    ' h. Partner '+money.format(costPartner)+' / '+s.partner_hours+' h. Move '+move+
    ' of '+s.eligible_pax+' eligible travelers with '+s.partner_seats+' available seats. Net savings '+
    money.format(move ? move*net : 0)+' and '+(move*hours)+' passenger-hours. Partner fare must be below '+
    money.format(costDL-s.partner_handling-s.partner_care)+'.';
  const assumptions = el('assumptions');
  assumptions.replaceChildren();
  for (const [label,value] of Object.entries(s)) {
    const term=document.createElement('dt'), description=document.createElement('dd');
    term.textContent=label.replaceAll('_',' ');
    description.textContent=value;
    assumptions.append(term,description);
  }
}
for (const o of outages) {
  const item=document.createElement('li'), link=document.createElement('a');
  link.href=o.source; link.textContent=eventNames[o.event_id]; item.append(link); el('sources').append(item);
}
el('event').addEventListener('change',renderHistory);
el('scenario').addEventListener('change',renderModel);
el('minutes').addEventListener('change',renderModel);
renderHistory();
renderModel();
