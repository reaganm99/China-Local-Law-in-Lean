import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第三十二条（节选）　鼓励社会力量依法设立科学技术研究开发机构，按照国家和自治区有关规定，在承担科学技术计划项目、享受人才政策、获取创新资源、享受优惠政策等方面，与利用财政性资金设立的科学技术研究开发机构享有同等权利，公平参与竞争。
两类引用要求核对
-/
def check_a983a44f3999_32 : Rule :=
  ⟨"鼓励社会力量依法设立科学技术研究开发机构，", "按照国家和自治区有关规定", .national, (some .regional), "在承担科学技术计划项目、享受人才政策、获取创新资源、享受优惠政策等方面，与利用财政性资金设立的科学技术研究开发机构享有同等权利，公平参与竞争"⟩
theorem rule_a983a44f3999_32 (e : Evidence) :
    review check_a983a44f3999_32 e = .conforms ↔ aligned check_a983a44f3999_32 e :=
  aligned_iff check_a983a44f3999_32 e
example : tests check_a983a44f3999_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
