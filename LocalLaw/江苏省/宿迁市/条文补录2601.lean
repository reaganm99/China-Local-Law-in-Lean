import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八十条（节选）　建设单位违反本条例第六十九条第三款规定，未按照要求交存专项维修资金的，由物业管理行政主管部门责令限期改正；
限期指令核对
-/
def check_9df7081475d8_80 : Rule := ⟨"建设单位违反本条例第六十九条第三款规定，未按照要求交存专项维修资金的", "物业管理行政主管部门", "", .deadline, "改正"⟩
theorem rule_9df7081475d8_80 (e : Evidence) :
    review check_9df7081475d8_80 e = .matched ↔ matched check_9df7081475d8_80 e :=
  matched_iff check_9df7081475d8_80 e
example : tests check_9df7081475d8_80 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
