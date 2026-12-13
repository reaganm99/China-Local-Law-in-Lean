import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十四条（节选）　红色资源名录中属于档案、可移动文物的，按照有关法律法规规定，实施保护管理；
两类引用要求核对
-/
def check_37432314a98e_34 : Rule :=
  ⟨"红色资源名录中属于档案、可移动文物的，", "按照有关法律法规规定", .laws, (some .regulations), "实施保护管理"⟩
theorem rule_37432314a98e_34 (e : Evidence) :
    review check_37432314a98e_34 e = .conforms ↔ aligned check_37432314a98e_34 e :=
  aligned_iff check_37432314a98e_34 e
example : tests check_37432314a98e_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
