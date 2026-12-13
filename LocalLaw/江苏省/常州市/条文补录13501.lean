import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十七条（节选）　食品加工、餐饮服务、集体供餐等活动中产生的食物残余和废弃食用油脂等餐厨垃圾的管理，按照有关法律、法规和规章执行。
转引依据与办理记录
-/
def check_677d81819e91_57 : Rule :=
  ⟨"食品加工、餐饮服务、集体供餐等活动中产生的食物残余和废弃食用油脂等餐厨垃圾的管理，", "有关法律、法规和规章", "执行", .direct⟩
theorem rule_677d81819e91_57 (e : Evidence) :
    documented check_677d81819e91_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_677d81819e91_57.matter = .yes ∧
      e.identified check_677d81819e91_57.basis = .yes ∧ e.fits check_677d81819e91_57.matter check_677d81819e91_57.basis = .yes ∧
      condition check_677d81819e91_57.mode e = true ∧ e.performed check_677d81819e91_57.basis check_677d81819e91_57.action = .yes :=
  documented_iff check_677d81819e91_57 e
example : tests check_677d81819e91_57 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
