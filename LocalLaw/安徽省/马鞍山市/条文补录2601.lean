import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十六条（节选）　违反本规定第十条第二款规定，建设单位拒绝出租停车设施的，由县（区）人民政府住房和城乡建设部门责令限期改正。
限期指令核对
-/
def check_c77c1758e643_16 : Rule := ⟨"违反本规定第十条第二款规定，建设单位拒绝出租停车设施的", "县（区）人民政府住房和城乡建设部门", "", .deadline, "改正"⟩
theorem rule_c77c1758e643_16 (e : Evidence) :
    review check_c77c1758e643_16 e = .matched ↔ matched check_c77c1758e643_16 e :=
  matched_iff check_c77c1758e643_16 e
example : tests check_c77c1758e643_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
