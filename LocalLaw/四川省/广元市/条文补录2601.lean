import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十八条（节选）　其他单位和个人违反本条例相关规定，损害营商环境的，由有关部门责令限期改正，
限期指令核对
-/
def check_d8e580e6f49d_48 : Rule := ⟨"其他单位和个人违反本条例相关规定，损害营商环境的", "有关部门", "", .deadline, "改正"⟩
theorem rule_d8e580e6f49d_48 (e : Evidence) :
    review check_d8e580e6f49d_48 e = .matched ↔ matched check_d8e580e6f49d_48 e :=
  matched_iff check_d8e580e6f49d_48 e
example : tests check_d8e580e6f49d_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
