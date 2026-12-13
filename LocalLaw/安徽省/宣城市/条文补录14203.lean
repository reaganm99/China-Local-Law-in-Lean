import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十一条（节选）　风景区内宗教活动及场所的管理，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_44669932dc69_21 : Rule :=
  ⟨"风景区内宗教活动及场所的管理，", "有关法律、法规", "执行", .direct⟩
theorem rule_44669932dc69_21 (e : Evidence) :
    documented check_44669932dc69_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_44669932dc69_21.matter = .yes ∧
      e.identified check_44669932dc69_21.basis = .yes ∧ e.fits check_44669932dc69_21.matter check_44669932dc69_21.basis = .yes ∧
      condition check_44669932dc69_21.mode e = true ∧ e.performed check_44669932dc69_21.basis check_44669932dc69_21.action = .yes :=
  documented_iff check_44669932dc69_21 e
example : tests check_44669932dc69_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
