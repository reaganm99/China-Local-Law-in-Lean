import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第五十一条（节选）　设区的市法规案的提出、审议和表决程序，参照《中华人民共和国立法法》和本条例第四章、第五章、第九章的规定，由本级人民代表大会规定。
明列经办方与办理记录
-/
def check_0c4bde179be1_51 : Rule :=
  ⟨"设区的市法规案的提出、审议和表决程序，参照《中华人民共和国立法法》和本条例第四章、第五章、第九章的规定，", "本级人民代表大会", .listed, "规定"⟩
theorem rule_0c4bde179be1_51 (e : Evidence) :
    recorded check_0c4bde179be1_51 e = true ↔ e.inScope check_0c4bde179be1_51.context = true ∧
      e.sameMatter = true ∧ required check_0c4bde179be1_51 e :=
  recorded_iff check_0c4bde179be1_51 e
example : tests check_0c4bde179be1_51 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
