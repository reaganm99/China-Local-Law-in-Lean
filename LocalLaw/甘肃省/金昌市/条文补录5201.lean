import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第五十九条（节选）　规范性文件的备案审查，依照有关法律法规规定办理。
两类引用要求核对
-/
def check_a7ab5fc4ae73_59 : Rule :=
  ⟨"规范性文件的备案审查，", "依照有关法律法规规定", .laws, (some .regulations), "办理"⟩
theorem rule_a7ab5fc4ae73_59 (e : Evidence) :
    review check_a7ab5fc4ae73_59 e = .conforms ↔ aligned check_a7ab5fc4ae73_59 e :=
  aligned_iff check_a7ab5fc4ae73_59 e
example : tests check_a7ab5fc4ae73_59 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
