import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十七条（节选）　擅自移动、损毁山体保护界碑或者标志的，由城市管理行政执法主管部门责令限期恢复原状。
限期指令核对
-/
def check_a770aac2e55d_27 : Rule := ⟨"擅自移动、损毁山体保护界碑或者标志的", "城市管理行政执法主管部门", "", .deadline, "恢复原状"⟩
theorem rule_a770aac2e55d_27 (e : Evidence) :
    review check_a770aac2e55d_27 e = .matched ↔ matched check_a770aac2e55d_27 e :=
  matched_iff check_a770aac2e55d_27 e
example : tests check_a770aac2e55d_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
