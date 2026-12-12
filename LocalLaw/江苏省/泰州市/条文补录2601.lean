import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第四十条（节选）　违反本条例第十七条第二款规定，企业未按规定公开其执行的标准的，由标准化行政主管部门责令限期改正；
限期指令核对
-/
def check_8b345bf64c37_40 : Rule := ⟨"违反本条例第十七条第二款规定，企业未按规定公开其执行的标准的", "标准化行政主管部门", "", .deadline, "改正"⟩
theorem rule_8b345bf64c37_40 (e : Evidence) :
    review check_8b345bf64c37_40 e = .matched ↔ matched check_8b345bf64c37_40 e :=
  matched_iff check_8b345bf64c37_40 e
example : tests check_8b345bf64c37_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
