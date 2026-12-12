import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十八条（节选）　违反本条例第十二条第一款规定的，由林业主管部门责令限期改正，
限期指令核对
-/
def check_bf13a5c89a4c_28 : Rule := ⟨"违反本条例第十二条第一款规定的", "林业主管部门", "", .deadline, "改正"⟩
theorem rule_bf13a5c89a4c_28 (e : Evidence) :
    review check_bf13a5c89a4c_28 e = .matched ↔ matched check_bf13a5c89a4c_28 e :=
  matched_iff check_bf13a5c89a4c_28 e
example : tests check_bf13a5c89a4c_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
