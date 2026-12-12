import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十九条（节选）　实施学历教育的民办学校的受教育者，完成学业并考试合格的，由所在学校按照国家有关规定颁发毕业证书。
单类引用要求核对
-/
def check_039f9bb9df6c_19 : Rule :=
  ⟨"实施学历教育的民办学校的受教育者，完成学业并考试合格的，由所在学校", "按照国家有关规定", .national, none, "颁发毕业证书"⟩
theorem rule_039f9bb9df6c_19 (e : Evidence) :
    review check_039f9bb9df6c_19 e = .conforms ↔ aligned check_039f9bb9df6c_19 e :=
  aligned_iff check_039f9bb9df6c_19 e
example : tests check_039f9bb9df6c_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十八条（节选）　出版发行科普类读物、音像制品，依照国家有关规定享受优惠政策。
单类引用要求核对
-/
def check_beea3571e9a6_38 : Rule :=
  ⟨"出版发行科普类读物、音像制品，", "依照国家有关规定", .national, none, "享受优惠政策"⟩
theorem rule_beea3571e9a6_38 (e : Evidence) :
    review check_beea3571e9a6_38 e = .conforms ↔ aligned check_beea3571e9a6_38 e :=
  aligned_iff check_beea3571e9a6_38 e
example : tests check_beea3571e9a6_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
