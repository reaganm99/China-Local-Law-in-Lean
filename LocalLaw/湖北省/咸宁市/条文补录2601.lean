import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第三十一条（节选）　违反本条例第二十条第四款规定，擅自移动、损毁古桂花树保护标志或者保护设施的，由古桂花树主管部门责令限期恢复原状；
限期指令核对
-/
def check_1d395759dc42_31 : Rule := ⟨"违反本条例第二十条第四款规定，擅自移动、损毁古桂花树保护标志或者保护设施的", "古桂花树主管部门", "", .deadline, "恢复原状"⟩
theorem rule_1d395759dc42_31 (e : Evidence) :
    review check_1d395759dc42_31 e = .matched ↔ matched check_1d395759dc42_31 e :=
  matched_iff check_1d395759dc42_31 e
example : tests check_1d395759dc42_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
