import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第十六条（节选）　具体收费标准和办法按照本省有关规定执行。
单类引用要求核对
-/
def check_8bed1bcc9ebe_16 : Rule :=
  ⟨"具体收费标准和办法", "按照本省有关规定", .provincial, none, "执行"⟩
theorem rule_8bed1bcc9ebe_16 (e : Evidence) :
    review check_8bed1bcc9ebe_16 e = .conforms ↔ aligned check_8bed1bcc9ebe_16 e :=
  aligned_iff check_8bed1bcc9ebe_16 e
example : tests check_8bed1bcc9ebe_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
