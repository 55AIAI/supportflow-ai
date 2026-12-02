import type {Ticket} from './types';

export function AnalyticsPage({tickets,orgId}:{tickets:Ticket[];orgId:string}){
 const rows=tickets.filter(t=>t.org_id===orgId);
 const counts=(field:'status'|'category')=>{
  const map=new Map<string,number>();
  for(const t of rows){const key=t[field]||'Не указано';map.set(key,(map.get(key)||0)+1)}
  return [...map.entries()].sort((a,b)=>b[1]-a[1]||a[0].localeCompare(b[0]));
 };
 const groups=[{title:'Статусы обращений',data:counts('status')},{title:'Категории обращений',data:counts('category')}];
 return <section className="page"><h1>Аналитика</h1><p className="page-intro">Сводка по загруженным обращениям текущей организации. Не является оценкой качества AI.</p>
 <div className="check-summary"><b>Всего обращений: {rows.length}</b></div>
 {!rows.length?<p className="empty">Нет обращений для анализа</p>:groups.map(group=><section key={group.title}><h2>{group.title}</h2><div className="table-scroll"><table><thead><tr><th>Группа</th><th>Количество</th><th>Доля</th></tr></thead><tbody>{group.data.map(([label,count])=><tr key={label}><td>{label}</td><td>{count}</td><td><meter min={0} max={rows.length} value={count} aria-label={label}/>{' '+(100*count/rows.length).toFixed(1)+'%'}</td></tr>)}</tbody></table></div></section>)}
 </section>
}
