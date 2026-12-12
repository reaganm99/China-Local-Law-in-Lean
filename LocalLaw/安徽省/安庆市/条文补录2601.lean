import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第四十九条（节选）　违反本条例第十八条第二款规定，擅自设置大型户外广告，影响市容的，由城市管理主管部门责令停止违法行为，
责令事项核对
-/
def check_574d7433afa3_49 : Rule := ⟨"违反本条例第十八条第二款规定，擅自设置大型户外广告，影响市容的", "城市管理主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_574d7433afa3_49 (e : Evidence) :
    review check_574d7433afa3_49 e = .matched ↔ matched check_574d7433afa3_49 e :=
  matched_iff check_574d7433afa3_49 e
example : tests check_574d7433afa3_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第二十三条（节选）　违反本条例第九条第一款规定，在高排放非道路移动机械禁用区域内使用高排放非道路移动机械的，由生态环境部门责令改正，
责令事项核对
-/
def check_610e69c3c7a6_23 : Rule := ⟨"违反本条例第九条第一款规定，在高排放非道路移动机械禁用区域内使用高排放非道路移动机械的", "生态环境部门", "", .unmarked, "改正"⟩
theorem rule_610e69c3c7a6_23 (e : Evidence) :
    review check_610e69c3c7a6_23 e = .matched ↔ matched check_610e69c3c7a6_23 e :=
  matched_iff check_610e69c3c7a6_23 e
example : tests check_610e69c3c7a6_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
