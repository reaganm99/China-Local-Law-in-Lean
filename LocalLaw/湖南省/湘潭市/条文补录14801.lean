import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第十一条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
明列经办方与办理记录
-/
def check_465b776b4f52_11 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案，", "有关的专门委员会", .listed, "进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_465b776b4f52_11 (e : Evidence) :
    recorded check_465b776b4f52_11 e = true ↔ e.inScope check_465b776b4f52_11.context = true ∧
      e.sameMatter = true ∧ required check_465b776b4f52_11 e :=
  recorded_iff check_465b776b4f52_11 e
example : tests check_465b776b4f52_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
