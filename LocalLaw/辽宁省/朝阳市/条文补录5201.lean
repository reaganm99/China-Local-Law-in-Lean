import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第八条（节选）　对在气象灾害防御工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_5f9258328499_8 : Rule :=
  ⟨"对在气象灾害防御工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_5f9258328499_8 (e : Evidence) :
    review check_5f9258328499_8 e = .conforms ↔ aligned check_5f9258328499_8 e :=
  aligned_iff check_5f9258328499_8 e
example : tests check_5f9258328499_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
