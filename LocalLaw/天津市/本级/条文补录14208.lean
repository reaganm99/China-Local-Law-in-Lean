import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第六条（节选）　市司法鉴定协会在市司法行政部门的指导、监督下，依照协会章程开展职业道德、执业纪律和行业规范等教育培训和管理，受理投诉和会员申诉，调解执业纠纷，实施行业惩戒。
转引依据与办理记录
-/
def check_ee98dc9bc782_6 : Rule :=
  ⟨"市司法鉴定协会在市司法行政部门的指导、监督下，", "协会章程", "开展职业道德、执业纪律和行业规范等教育培训和管理，受理投诉和会员申诉，调解执业纠纷，实施行业惩戒", .direct⟩
theorem rule_ee98dc9bc782_6 (e : Evidence) :
    documented check_ee98dc9bc782_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_ee98dc9bc782_6.matter = .yes ∧
      e.identified check_ee98dc9bc782_6.basis = .yes ∧ e.fits check_ee98dc9bc782_6.matter check_ee98dc9bc782_6.basis = .yes ∧
      condition check_ee98dc9bc782_6.mode e = true ∧ e.performed check_ee98dc9bc782_6.basis check_ee98dc9bc782_6.action = .yes :=
  documented_iff check_ee98dc9bc782_6 e
example : tests check_ee98dc9bc782_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
