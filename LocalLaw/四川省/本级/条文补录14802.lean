import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十二条（节选）　非正常死亡者的遗体或无名尸体的火化，由县（市、区）以上司法机关出具火化通知。
明列经办方与办理记录
-/
def check_9ebfc8ee6000_12 : Rule :=
  ⟨"非正常死亡者的遗体或无名尸体的火化，", "县（市、区）以上司法机关", .listed, "出具火化通知"⟩
theorem rule_9ebfc8ee6000_12 (e : Evidence) :
    recorded check_9ebfc8ee6000_12 e = true ↔ e.inScope check_9ebfc8ee6000_12.context = true ∧
      e.sameMatter = true ∧ required check_9ebfc8ee6000_12 e :=
  recorded_iff check_9ebfc8ee6000_12 e
example : tests check_9ebfc8ee6000_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
