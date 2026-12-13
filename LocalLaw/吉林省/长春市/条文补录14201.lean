import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十一条（节选）　大会秘书处根据大会审议意见，起草关于市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院工作报告的决议草案，并由主席团会议通过后提交各代表团审议，提请大会全体会议表决。
明列经办方与办理记录
-/
def check_ba56b5dabdff_41 : Rule :=
  ⟨"大会秘书处根据大会审议意见，起草关于市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院工作报告的决议草案，并", "主席团会议", .listed, "通过后提交各代表团审议，提请大会全体会议表决"⟩
theorem rule_ba56b5dabdff_41 (e : Evidence) :
    recorded check_ba56b5dabdff_41 e = true ↔ e.inScope check_ba56b5dabdff_41.context = true ∧
      e.sameMatter = true ∧ required check_ba56b5dabdff_41 e :=
  recorded_iff check_ba56b5dabdff_41 e
example : tests check_ba56b5dabdff_41 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
