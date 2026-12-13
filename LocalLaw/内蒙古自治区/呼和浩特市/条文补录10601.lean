import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十一条（节选）　市人民代表大会举行会议之前，由市人民代表大会常务委员会或者委托旗县区人民代表大会常务委员会、呼和浩特警备区政治工作处围绕会议建议议程组织本辖区内的代表进行视察。
所列节点之前的承办核对
-/
def check_271db2382d6f_11 : Rule :=
  ⟨"市人民代表大会举行会议之前", .earlier, "市人民代表大会常务委员会或者委托旗县区人民代表大会常务委员会、呼和浩特警备区政治工作处围绕会议建议议程组织本辖区内的代表进行视察"⟩
theorem rule_271db2382d6f_11 (e : Evidence) :
    review check_271db2382d6f_11 e = .recorded ↔ e.scope check_271db2382d6f_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_271db2382d6f_11 e = .yes ∧ e.office check_271db2382d6f_11.handling = .yes ∧
      e.action check_271db2382d6f_11.handling = .yes :=
  recorded_iff check_271db2382d6f_11 e
example : tests check_271db2382d6f_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五十九条（节选）　地方性法规修订草案（修正草案），经常务委员会审议后，由法制委员会提出修订草案（修正草案）审议结果的报告和修订草案表决稿、修改该地方性法规的决定草案。
所列节点之后的承办核对
-/
def check_6d9f1df4566d_59 : Rule :=
  ⟨"地方性法规修订草案（修正草案），经常务委员会审议后", .later, "法制委员会提出修订草案（修正草案）审议结果的报告和修订草案表决稿、修改该地方性法规的决定草案"⟩
theorem rule_6d9f1df4566d_59 (e : Evidence) :
    review check_6d9f1df4566d_59 e = .recorded ↔ e.scope check_6d9f1df4566d_59.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6d9f1df4566d_59 e = .yes ∧ e.office check_6d9f1df4566d_59.handling = .yes ∧
      e.action check_6d9f1df4566d_59.handling = .yes :=
  recorded_iff check_6d9f1df4566d_59 e
example : tests check_6d9f1df4566d_59 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十七条（节选）　制定地方性法规的经费，由市人民政府财政部门根据市人民代表大会常务委员会编制的立法计划列入财政预算。
明列事项的承办核对
-/
def check_6d9f1df4566d_67 : Rule :=
  ⟨"制定地方性法规的经费", .matter, "市人民政府财政部门根据市人民代表大会常务委员会编制的立法计划列入财政预算"⟩
theorem rule_6d9f1df4566d_67 (e : Evidence) :
    review check_6d9f1df4566d_67 e = .recorded ↔ e.scope check_6d9f1df4566d_67.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6d9f1df4566d_67 e = .yes ∧ e.office check_6d9f1df4566d_67.handling = .yes ∧
      e.action check_6d9f1df4566d_67.handling = .yes :=
  recorded_iff check_6d9f1df4566d_67 e
example : tests check_6d9f1df4566d_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第五十五条（节选）　常务委员会组成人员和代表在视察工作中，对发现的问题，提出的建议，由常务委员会办公室交有关机关和组织研究处理。
明列事项的承办核对
-/
def check_1e6d29cf4ee6_55 : Rule :=
  ⟨"常务委员会组成人员和代表在视察工作中，对发现的问题，提出的建议", .matter, "常务委员会办公室交有关机关和组织研究处理"⟩
theorem rule_1e6d29cf4ee6_55 (e : Evidence) :
    review check_1e6d29cf4ee6_55 e = .recorded ↔ e.scope check_1e6d29cf4ee6_55.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1e6d29cf4ee6_55 e = .yes ∧ e.office check_1e6d29cf4ee6_55.handling = .yes ∧
      e.action check_1e6d29cf4ee6_55.handling = .yes :=
  recorded_iff check_1e6d29cf4ee6_55 e
example : tests check_1e6d29cf4ee6_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
