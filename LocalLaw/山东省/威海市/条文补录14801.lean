import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十五条（节选）　已建成排放污染物的建设项目，由有管辖权的人民政府依法责令拆除或者关闭，并进行生态修复。
明列经办方与办理记录
-/
def check_ccbaa8488601_15 : Rule :=
  ⟨"已建成排放污染物的建设项目，", "有管辖权的人民政府", .listed, "依法责令拆除或者关闭，并进行生态修复"⟩
theorem rule_ccbaa8488601_15 (e : Evidence) :
    recorded check_ccbaa8488601_15 e = true ↔ e.inScope check_ccbaa8488601_15.context = true ∧
      e.sameMatter = true ∧ required check_ccbaa8488601_15 e :=
  recorded_iff check_ccbaa8488601_15 e
example : tests check_ccbaa8488601_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
