import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第十四条（节选）　养犬具体管理办法，由市人民政府另行规定。
明列经办方与办理记录
-/
def check_6f4199595f01_14 : Rule :=
  ⟨"养犬具体管理办法，", "市人民政府", .listed, "另行规定"⟩
theorem rule_6f4199595f01_14 (e : Evidence) :
    recorded check_6f4199595f01_14 e = true ↔ e.inScope check_6f4199595f01_14.context = true ∧
      e.sameMatter = true ∧ required check_6f4199595f01_14 e :=
  recorded_iff check_6f4199595f01_14 e
example : tests check_6f4199595f01_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
