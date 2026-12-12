import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三十一条（节选）　对在孔目江水体保护工作中作出显著成绩的公民、法人和其他组织，由当地人民政府按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_44f06a5d86ea_31 : Rule :=
  ⟨"对在孔目江水体保护工作中作出显著成绩的公民、法人和其他组织，由当地人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_44f06a5d86ea_31 (e : Evidence) :
    review check_44f06a5d86ea_31 e = .conforms ↔ aligned check_44f06a5d86ea_31 e :=
  aligned_iff check_44f06a5d86ea_31 e
example : tests check_44f06a5d86ea_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
