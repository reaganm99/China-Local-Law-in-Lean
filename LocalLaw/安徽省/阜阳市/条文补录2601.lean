import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十六条（节选）　违反本条例第二十六条第七项规定，物业服务企业采取中断、限时限量供水、供电、供气、供热或者限制业主及其车辆进出小区、限制使用电梯等方式催交物业费的，由物业管理主管部门责令限期改正。
限期指令核对
-/
def check_abd2098a1b60_36 : Rule := ⟨"违反本条例第二十六条第七项规定，物业服务企业采取中断、限时限量供水、供电、供气、供热或者限制业主及其车辆进出小区、限制使用电梯等方式催交物业费的", "物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_abd2098a1b60_36 (e : Evidence) :
    review check_abd2098a1b60_36 e = .matched ↔ matched check_abd2098a1b60_36 e :=
  matched_iff check_abd2098a1b60_36 e
example : tests check_abd2098a1b60_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十八条（节选）　违反本条例第二十八条规定，物业服务企业不按照规定建立和保存相关档案、资料的，由物业管理主管部门责令限期改正。
限期指令核对
-/
def check_abd2098a1b60_38 : Rule := ⟨"违反本条例第二十八条规定，物业服务企业不按照规定建立和保存相关档案、资料的", "物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_abd2098a1b60_38 (e : Evidence) :
    review check_abd2098a1b60_38 e = .matched ↔ matched check_abd2098a1b60_38 e :=
  matched_iff check_abd2098a1b60_38 e
example : tests check_abd2098a1b60_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
