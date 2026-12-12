import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十五条（节选）　违反本条例第二十一条规定，物业服务企业采取停止供电、供水、供燃气或者限制业主及其车辆出入、限制使用电梯等方式催交物业费的，由县（区）物业管理主管部门责令限期改正，
限期指令核对
-/
def check_fc821af5943a_35 : Rule := ⟨"违反本条例第二十一条规定，物业服务企业采取停止供电、供水、供燃气或者限制业主及其车辆出入、限制使用电梯等方式催交物业费的", "县（区）物业管理主管部门", "", .deadline, "改正"⟩
theorem rule_fc821af5943a_35 (e : Evidence) :
    review check_fc821af5943a_35 e = .matched ↔ matched check_fc821af5943a_35 e :=
  matched_iff check_fc821af5943a_35 e
example : tests check_fc821af5943a_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
