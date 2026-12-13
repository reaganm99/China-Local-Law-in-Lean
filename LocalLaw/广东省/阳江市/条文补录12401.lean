import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第六十五条（节选）　常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_39c4f781ddd1_65 : Rule :=
  ⟨"常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_39c4f781ddd1_65 (e : Evidence) :
    recorded check_39c4f781ddd1_65 e = true ↔ e.inScope check_39c4f781ddd1_65.context = true ∧
      e.sameMatter = true ∧ required check_39c4f781ddd1_65 e :=
  recorded_iff check_39c4f781ddd1_65 e
example : tests check_39c4f781ddd1_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
