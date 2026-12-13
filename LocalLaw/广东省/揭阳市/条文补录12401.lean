import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十条（节选）　市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_7c8889f3aa24_70 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_7c8889f3aa24_70 (e : Evidence) :
    recorded check_7c8889f3aa24_70 e = true ↔ e.inScope check_7c8889f3aa24_70.context = true ∧
      e.sameMatter = true ∧ required check_7c8889f3aa24_70 e :=
  recorded_iff check_7c8889f3aa24_70 e
example : tests check_7c8889f3aa24_70 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
