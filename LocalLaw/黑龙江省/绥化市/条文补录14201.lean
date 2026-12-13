import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第七十七条（节选）　地方性法规适用中，如果与省人民政府规章对同一事项的规定不一致，不能确定如何适用时，执行机关应当向市人民代表大会常务委员会及时报告，由市人民代表大会常务委员会报请省人民代表大会常务委员会研究、提出处理意见。
明列经办方与办理记录
-/
def check_6afa2c987780_77 : Rule :=
  ⟨"地方性法规适用中，如果与省人民政府规章对同一事项的规定不一致，不能确定如何适用时，执行机关应当向市人民代表大会常务委员会及时报告，", "市人民代表大会常务委员会", .listed, "报请省人民代表大会常务委员会研究、提出处理意见"⟩
theorem rule_6afa2c987780_77 (e : Evidence) :
    recorded check_6afa2c987780_77 e = true ↔ e.inScope check_6afa2c987780_77.context = true ∧
      e.sameMatter = true ∧ required check_6afa2c987780_77 e :=
  recorded_iff check_6afa2c987780_77 e
example : tests check_6afa2c987780_77 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
