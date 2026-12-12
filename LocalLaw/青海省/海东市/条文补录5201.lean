import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十一条（节选）　对在河湟文化保护工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_1d37096abfea_11 : Rule :=
  ⟨"对在河湟文化保护工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_1d37096abfea_11 (e : Evidence) :
    review check_1d37096abfea_11 e = .conforms ↔ aligned check_1d37096abfea_11 e :=
  aligned_iff check_1d37096abfea_11 e
example : tests check_1d37096abfea_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
