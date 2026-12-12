import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第三十三条（节选）　违反本条例第十一条第三项规定，在住宅小区内停放机动车妨碍其他车辆或者人员通行，经物业服务人员劝阻后仍不改正的，由综合行政执法部门责令改正，
责令事项核对
-/
def check_25db63ff0069_33 : Rule := ⟨"违反本条例第十一条第三项规定，在住宅小区内停放机动车妨碍其他车辆或者人员通行，经物业服务人员劝阻后仍不改正的", "综合行政执法部门", "", .unmarked, "改正"⟩
theorem rule_25db63ff0069_33 (e : Evidence) :
    review check_25db63ff0069_33 e = .matched ↔ matched check_25db63ff0069_33 e :=
  matched_iff check_25db63ff0069_33 e
example : tests check_25db63ff0069_33 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
