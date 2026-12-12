import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第七条（节选）　自治州、县（市）每年对在艾滋病防治工作中做出显著成绩的单位和个人，按照国家有关规定给予表扬和奖励。
单类引用要求核对
-/
def check_24060305691a_7 : Rule :=
  ⟨"自治州、县（市）每年对在艾滋病防治工作中做出显著成绩的单位和个人，", "按照国家有关规定", .national, none, "给予表扬和奖励"⟩
theorem rule_24060305691a_7 (e : Evidence) :
    review check_24060305691a_7 e = .conforms ↔ aligned check_24060305691a_7 e :=
  aligned_iff check_24060305691a_7 e
example : tests check_24060305691a_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
