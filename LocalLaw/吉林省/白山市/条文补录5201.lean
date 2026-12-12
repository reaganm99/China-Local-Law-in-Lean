import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第十六条（节选）　逾期未补建的，依据有关法律法规规定处理。
两类引用要求核对
-/
def check_c542d4b2f023_16 : Rule :=
  ⟨"逾期未补建的，", "依据有关法律法规规定", .laws, (some .regulations), "处理"⟩
theorem rule_c542d4b2f023_16 (e : Evidence) :
    review check_c542d4b2f023_16 e = .conforms ↔ aligned check_c542d4b2f023_16 e :=
  aligned_iff check_c542d4b2f023_16 e
example : tests check_c542d4b2f023_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十三条（节选）　向污水集中处理设施排放工业废水的，应当按照国家有关规定进行预处理，达到集中处理设施处理工艺要求后方可排放。
单类引用要求核对
-/
def check_d69535dbb2d1_23 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", "按照国家有关规定", .national, none, "进行预处理，达到集中处理设施处理工艺要求后方可排放"⟩
theorem rule_d69535dbb2d1_23 (e : Evidence) :
    review check_d69535dbb2d1_23 e = .conforms ↔ aligned check_d69535dbb2d1_23 e :=
  aligned_iff check_d69535dbb2d1_23 e
example : tests check_d69535dbb2d1_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
