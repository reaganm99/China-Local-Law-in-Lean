import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十九条（节选）　违反本条例第九条第一项规定，放牧的，由大荔县林业行政主管部门责令改正，
责令事项核对
-/
def check_00025105e10a_19 : Rule := ⟨"违反本条例第九条第一项规定，放牧的", "大荔县林业行政主管部门", "", .unmarked, "改正"⟩
theorem rule_00025105e10a_19 (e : Evidence) :
    review check_00025105e10a_19 e = .matched ↔ matched check_00025105e10a_19 e :=
  matched_iff check_00025105e10a_19 e
example : tests check_00025105e10a_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
