import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律、法规以及本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_ddab9aed31ca_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律、法规以及本条例的相关规定", "执行"⟩
theorem rule_ddab9aed31ca_2 (e : Evidence) :
    review check_ddab9aed31ca_2 e = .matched ↔ confirmed check_ddab9aed31ca_2 e :=
  matched_iff check_ddab9aed31ca_2 e
example : tests check_ddab9aed31ca_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五十四条（节选）　市、县（市、区）人民政府根据生态环境功能需要，因地制宜建设人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态治理与保护工程，
实际情况和需要核对
-/
def check_4454751c6179_54 : Rule :=
  ⟨"市、县（市、区）人民政府", .record, .need, "根据生态环境功能需要", "因地制宜建设人工湿地、水源涵养林、沿河沿湖植被缓冲带和隔离带等生态治理与保护工程"⟩
theorem rule_4454751c6179_54 (e : Evidence) :
    review check_4454751c6179_54 e = .matched ↔ confirmed check_4454751c6179_54 e :=
  matched_iff check_4454751c6179_54 e
example : tests check_4454751c6179_54 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第七条（节选）　河（湖）长和林长的设置、职责和工作机制，按照有关规定执行。
明列依据与办理记录核对
-/
def check_78dccac06942_7 : Rule :=
  ⟨"河（湖）长和林长的设置、职责和工作机制，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_78dccac06942_7 (e : Evidence) :
    review check_78dccac06942_7 e = .matched ↔ confirmed check_78dccac06942_7 e :=
  matched_iff check_78dccac06942_7 e
example : tests check_78dccac06942_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
