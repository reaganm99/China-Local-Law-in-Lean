import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第二十六条（节选）　未按规定设置、维护和更新地名标志或地名标志书写不规范的，由民政部门责令限期改正。
限期指令核对
-/
def check_757790bf5f3e_26 : Rule := ⟨"未按规定设置、维护和更新地名标志或地名标志书写不规范的", "民政部门", "", .deadline, "改正"⟩
theorem rule_757790bf5f3e_26 (e : Evidence) :
    review check_757790bf5f3e_26 e = .matched ↔ matched check_757790bf5f3e_26 e :=
  matched_iff check_757790bf5f3e_26 e
example : tests check_757790bf5f3e_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第五十五条（节选）　未经许可举办幼儿园和早期教育指导机构的，由教育行政部门责令限期改正；
限期指令核对
-/
def check_a2ace94286c2_55 : Rule := ⟨"未经许可举办幼儿园和早期教育指导机构的", "教育行政部门", "", .deadline, "改正"⟩
theorem rule_a2ace94286c2_55 (e : Evidence) :
    review check_a2ace94286c2_55 e = .matched ↔ matched check_a2ace94286c2_55 e :=
  matched_iff check_a2ace94286c2_55 e
example : tests check_a2ace94286c2_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
