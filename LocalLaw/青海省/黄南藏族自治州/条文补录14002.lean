import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十四条（节选）　资金补助办法由州人民政府制定。
明列经办方与办理记录
-/
def check_7bc50d582a7c_24 : Rule :=
  ⟨"资金补助办法", "州人民政府", .listed, "制定"⟩
theorem rule_7bc50d582a7c_24 (e : Evidence) :
    recorded check_7bc50d582a7c_24 e = true ↔ e.inScope check_7bc50d582a7c_24.context = true ∧
      e.sameMatter = true ∧ required check_7bc50d582a7c_24 e :=
  recorded_iff check_7bc50d582a7c_24 e
example : tests check_7bc50d582a7c_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十三条（节选）　具体权限由州人民政府依法确定、公布。
明列经办方与办理记录
-/
def check_77c69c4c8cf1_23 : Rule :=
  ⟨"具体权限", "州人民政府", .listed, "依法确定、公布"⟩
theorem rule_77c69c4c8cf1_23 (e : Evidence) :
    recorded check_77c69c4c8cf1_23 e = true ↔ e.inScope check_77c69c4c8cf1_23.context = true ∧
      e.sameMatter = true ∧ required check_77c69c4c8cf1_23 e :=
  recorded_iff check_77c69c4c8cf1_23 e
example : tests check_77c69c4c8cf1_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
