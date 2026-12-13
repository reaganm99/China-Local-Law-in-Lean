import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第六条（节选）　禁止饲养犬类名录由州农业农村部门确定，并向社会公布。
明列经办方与办理记录
-/
def check_448475a3e855_6 : Rule :=
  ⟨"禁止饲养犬类名录", "州农业农村部门", .listed, "确定，并向社会公布"⟩
theorem rule_448475a3e855_6 (e : Evidence) :
    recorded check_448475a3e855_6 e = true ↔ e.inScope check_448475a3e855_6.context = true ∧
      e.sameMatter = true ∧ required check_448475a3e855_6 e :=
  recorded_iff check_448475a3e855_6 e
example : tests check_448475a3e855_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
