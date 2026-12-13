import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第八条（节选）　农贸市场区域由县（市、区）人民政府划定。
明列经办方与办理记录
-/
def check_a218b639cc4c_8 : Rule :=
  ⟨"农贸市场区域", "县（市、区）人民政府", .listed, "划定"⟩
theorem rule_a218b639cc4c_8 (e : Evidence) :
    recorded check_a218b639cc4c_8 e = true ↔ e.inScope check_a218b639cc4c_8.context = true ∧
      e.sameMatter = true ∧ required check_a218b639cc4c_8 e :=
  recorded_iff check_a218b639cc4c_8 e
example : tests check_a218b639cc4c_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
