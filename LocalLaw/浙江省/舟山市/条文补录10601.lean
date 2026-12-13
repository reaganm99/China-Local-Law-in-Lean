import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十七条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_f406f8e72cc4_17 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿"⟩
theorem rule_f406f8e72cc4_17 (e : Evidence) :
    review check_f406f8e72cc4_17 e = .recorded ↔ e.scope check_f406f8e72cc4_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f406f8e72cc4_17 e = .yes ∧ e.office check_f406f8e72cc4_17.handling = .yes ∧
      e.action check_f406f8e72cc4_17.handling = .yes :=
  recorded_iff check_f406f8e72cc4_17 e
example : tests check_f406f8e72cc4_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_f406f8e72cc4_18 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_f406f8e72cc4_18 (e : Evidence) :
    review check_f406f8e72cc4_18 e = .recorded ↔ e.scope check_f406f8e72cc4_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f406f8e72cc4_18 e = .yes ∧ e.office check_f406f8e72cc4_18.handling = .yes ∧
      e.action check_f406f8e72cc4_18.handling = .yes :=
  recorded_iff check_f406f8e72cc4_18 e
example : tests check_f406f8e72cc4_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
