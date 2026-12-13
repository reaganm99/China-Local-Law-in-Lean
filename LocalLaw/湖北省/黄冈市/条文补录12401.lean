import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第十五条（节选）　市、县（市、区）人民政府制定城乡规划，应当根据革命遗址遗迹保护的需要，由城乡规划主管部门会同文物主管部门制定本行政区域内革命遗址遗迹保护措施，并纳入规划。
牵头方与会同方的同案记录
-/
def check_4b8fcd4debff_15 : Rule :=
  ⟨"市、县（市、区）人民政府制定城乡规划，应当根据革命遗址遗迹保护的需要，", "城乡规划主管部门", .joined "文物主管部门", "制定本行政区域内革命遗址遗迹保护措施，并纳入规划"⟩
theorem rule_4b8fcd4debff_15 (e : Evidence) :
    recorded check_4b8fcd4debff_15 e = true ↔ e.inScope check_4b8fcd4debff_15.context = true ∧
      e.sameMatter = true ∧ required check_4b8fcd4debff_15 e :=
  recorded_iff check_4b8fcd4debff_15 e
example : tests check_4b8fcd4debff_15 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
