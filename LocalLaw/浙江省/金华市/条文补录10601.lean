import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十九条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_9b09218cc756_19 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿"⟩
theorem rule_9b09218cc756_19 (e : Evidence) :
    review check_9b09218cc756_19 e = .recorded ↔ e.scope check_9b09218cc756_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9b09218cc756_19 e = .yes ∧ e.office check_9b09218cc756_19.handling = .yes ∧
      e.action check_9b09218cc756_19.handling = .yes :=
  recorded_iff check_9b09218cc756_19 e
example : tests check_9b09218cc756_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_9b09218cc756_20 : Rule :=
  ⟨"列入市人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_9b09218cc756_20 (e : Evidence) :
    review check_9b09218cc756_20 e = .recorded ↔ e.scope check_9b09218cc756_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9b09218cc756_20 e = .yes ∧ e.office check_9b09218cc756_20.handling = .yes ∧
      e.action check_9b09218cc756_20.handling = .yes :=
  recorded_iff check_9b09218cc756_20 e
example : tests check_9b09218cc756_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第二十九条（节选）　重点流域干流、支流具体范围，由市、县（市、区）人民政府确定并向社会公布。
明列事项的承办核对
-/
def check_9e23f9250b2d_29 : Rule :=
  ⟨"重点流域干流、支流具体范围", .matter, "市、县（市、区）人民政府确定并向社会公布"⟩
theorem rule_9e23f9250b2d_29 (e : Evidence) :
    review check_9e23f9250b2d_29 e = .recorded ↔ e.scope check_9e23f9250b2d_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e23f9250b2d_29 e = .yes ∧ e.office check_9e23f9250b2d_29.handling = .yes ∧
      e.action check_9e23f9250b2d_29.handling = .yes :=
  recorded_iff check_9e23f9250b2d_29 e
example : tests check_9e23f9250b2d_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
