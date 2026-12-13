import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四条（节选）　居民日常生活以外的食品加工、餐饮服务、集体供餐等活动产生的餐厨废弃物管理，依照有关法律法规规章执行。
转引依据与办理记录
-/
def check_675c1008128c_4 : Rule :=
  ⟨"居民日常生活以外的食品加工、餐饮服务、集体供餐等活动产生的餐厨废弃物管理，", "有关法律法规规章", "执行", .direct⟩
theorem rule_675c1008128c_4 (e : Evidence) :
    documented check_675c1008128c_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_675c1008128c_4.matter = .yes ∧
      e.identified check_675c1008128c_4.basis = .yes ∧ e.fits check_675c1008128c_4.matter check_675c1008128c_4.basis = .yes ∧
      condition check_675c1008128c_4.mode e = true ∧ e.performed check_675c1008128c_4.basis check_675c1008128c_4.action = .yes :=
  documented_iff check_675c1008128c_4 e
example : tests check_675c1008128c_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
