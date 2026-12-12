import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第十条（节选）　饮用水水源保护区的划定和调整按照有关法律、法规规定进行。
两类引用要求核对
-/
def check_eb769f1df913_10 : Rule :=
  ⟨"饮用水水源保护区的划定和调整", "按照有关法律、法规规定", .laws, (some .regulations), "进行"⟩
theorem rule_eb769f1df913_10 (e : Evidence) :
    review check_eb769f1df913_10 e = .conforms ↔ aligned check_eb769f1df913_10 e :=
  aligned_iff check_eb769f1df913_10 e
example : tests check_eb769f1df913_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
