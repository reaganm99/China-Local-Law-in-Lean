import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第七条（节选）　台湾同胞投资按照国家规定可以特许经营方式参与基础设施建设，通过合资、合作、并购重组等方式参与国有企业混合所有制改革。
单类引用要求核对
-/
def check_831bb188b522_7 : Rule :=
  ⟨"台湾同胞投资", "按照国家规定", .national, none, "可以特许经营方式参与基础设施建设，通过合资、合作、并购重组等方式参与国有企业混合所有制改革"⟩
theorem rule_831bb188b522_7 (e : Evidence) :
    review check_831bb188b522_7 e = .conforms ↔ aligned check_831bb188b522_7 e :=
  aligned_iff check_831bb188b522_7 e
example : tests check_831bb188b522_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
