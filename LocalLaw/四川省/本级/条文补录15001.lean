import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第六条（节选）　对在自然保护区的保护、建设、管理和有关的科学研究工作中做出显著成绩的单位和个人，由县级以上人民政府给予表彰或者奖励。
明列经办方与办理记录
-/
def check_b90efb018fd0_6 : Rule :=
  ⟨"对在自然保护区的保护、建设、管理和有关的科学研究工作中做出显著成绩的单位和个人，", "县级以上人民政府", .listed, "给予表彰或者奖励"⟩
theorem rule_b90efb018fd0_6 (e : Evidence) :
    recorded check_b90efb018fd0_6 e = true ↔ e.inScope check_b90efb018fd0_6.context = true ∧
      e.sameMatter = true ∧ required check_b90efb018fd0_6 e :=
  recorded_iff check_b90efb018fd0_6 e
example : tests check_b90efb018fd0_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
