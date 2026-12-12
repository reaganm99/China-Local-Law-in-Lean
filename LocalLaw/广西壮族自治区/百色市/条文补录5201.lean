import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第二十四条（节选）　水库水质保护范围内的水上船舶，应当按照国家有关规定配置相应的防污设备和器材，并持有合法有效的防止水域环境污染的证书与文书。
单类引用要求核对
-/
def check_1f6e60c8bd0c_24 : Rule :=
  ⟨"水库水质保护范围内的水上船舶，应当", "按照国家有关规定", .national, none, "配置相应的防污设备和器材，并持有合法有效的防止水域环境污染的证书与文书"⟩
theorem rule_1f6e60c8bd0c_24 (e : Evidence) :
    review check_1f6e60c8bd0c_24 e = .conforms ↔ aligned check_1f6e60c8bd0c_24 e :=
  aligned_iff check_1f6e60c8bd0c_24 e
example : tests check_1f6e60c8bd0c_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
