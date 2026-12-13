import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第十八条（节选）　房屋安全鉴定由房屋安全责任人委托依法设立的房屋安全鉴定机构实施。
明列经办方与办理记录
-/
def check_37e02e8eeca7_18 : Rule :=
  ⟨"房屋安全鉴定", "房屋安全责任人", .listed, "委托依法设立的房屋安全鉴定机构实施"⟩
theorem rule_37e02e8eeca7_18 (e : Evidence) :
    recorded check_37e02e8eeca7_18 e = true ↔ e.inScope check_37e02e8eeca7_18.context = true ∧
      e.sameMatter = true ∧ required check_37e02e8eeca7_18 e :=
  recorded_iff check_37e02e8eeca7_18 e
example : tests check_37e02e8eeca7_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第二十条（节选）　（二）县级以上河道管理范围内的绿化由水利行政主管部门负责保护和管理。
明列经办方与办理记录
-/
def check_737f61e9ffd7_20 : Rule :=
  ⟨"（二）县级以上河道管理范围内的绿化", "水利行政主管部门", .listed, "负责保护和管理"⟩
theorem rule_737f61e9ffd7_20 (e : Evidence) :
    recorded check_737f61e9ffd7_20 e = true ↔ e.inScope check_737f61e9ffd7_20.context = true ∧
      e.sameMatter = true ∧ required check_737f61e9ffd7_20 e :=
  recorded_iff check_737f61e9ffd7_20 e
example : tests check_737f61e9ffd7_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
