import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第六十三条（节选）　违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_b5e6b62656eb_63 : Rule := ⟨"违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_b5e6b62656eb_63 (e : Evidence) :
    review check_b5e6b62656eb_63 e = .matched ↔ matched check_b5e6b62656eb_63 e :=
  matched_iff check_b5e6b62656eb_63 e
example : tests check_b5e6b62656eb_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
