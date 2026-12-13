import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三十四条（节选）　饮用水水源一级保护区内已建成的与供水设施和水源保护无关的项目，由县级以上人民政府责令限期拆除或者关闭，并进行生态修复。
明列经办方与办理记录
-/
def check_c65d18a93cf7_34 : Rule :=
  ⟨"饮用水水源一级保护区内已建成的与供水设施和水源保护无关的项目，", "县级以上人民政府", .listed, "责令限期拆除或者关闭，并进行生态修复"⟩
theorem rule_c65d18a93cf7_34 (e : Evidence) :
    recorded check_c65d18a93cf7_34 e = true ↔ e.inScope check_c65d18a93cf7_34.context = true ∧
      e.sameMatter = true ∧ required check_c65d18a93cf7_34 e :=
  recorded_iff check_c65d18a93cf7_34 e
example : tests check_c65d18a93cf7_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
