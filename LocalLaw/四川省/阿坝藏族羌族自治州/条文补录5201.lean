import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十五条（节选）　自治州各级人民团体、企事业单位和其他组织从事藏语言文字工作的专业技术人员，应当按照国家规定评定职称，享受同等专业技术人员待遇。
单类引用要求核对
-/
def check_13bff76714e9_35 : Rule :=
  ⟨"自治州各级人民团体、企事业单位和其他组织从事藏语言文字工作的专业技术人员，应当", "按照国家规定", .national, none, "评定职称，享受同等专业技术人员待遇"⟩
theorem rule_13bff76714e9_35 (e : Evidence) :
    review check_13bff76714e9_35 e = .conforms ↔ aligned check_13bff76714e9_35 e :=
  aligned_iff check_13bff76714e9_35 e
example : tests check_13bff76714e9_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
