import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第三十一条（节选）　违反本条例第十三条规定，擅自占用、挖掘公园绿地，擅自砍伐、移植和非正常修剪公园树木的，由城市综合管理执法部门责令改正，
责令事项核对
-/
def check_88088082a1b0_31 : Rule := ⟨"违反本条例第十三条规定，擅自占用、挖掘公园绿地，擅自砍伐、移植和非正常修剪公园树木的", "城市综合管理执法部门", "", .unmarked, "改正"⟩
theorem rule_88088082a1b0_31 (e : Evidence) :
    review check_88088082a1b0_31 e = .matched ↔ matched check_88088082a1b0_31 e :=
  matched_iff check_88088082a1b0_31 e
example : tests check_88088082a1b0_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
