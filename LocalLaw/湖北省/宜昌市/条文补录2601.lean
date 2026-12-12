import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第五十二条（节选）　违反本条例第二十九条规定，供水、排水、供气专业经营单位未接收专业经营设施设备的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；
限期指令核对
-/
def check_e2d60c21cc54_52 : Rule := ⟨"违反本条例第二十九条规定，供水、排水、供气专业经营单位未接收专业经营设施设备的", "县级以上人民政府住房和城乡建设主管部门", "", .deadline, "改正"⟩
theorem rule_e2d60c21cc54_52 (e : Evidence) :
    review check_e2d60c21cc54_52 e = .matched ↔ matched check_e2d60c21cc54_52 e :=
  matched_iff check_e2d60c21cc54_52 e
example : tests check_e2d60c21cc54_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
