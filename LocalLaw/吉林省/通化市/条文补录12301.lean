import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估，评估情况由法制委员会在审议结果报告中予以说明。
前置时点下的可选路径记录
-/
def check_1eeca84e8c15_45 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", "常务委员会工作机构", "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估，评估情况由法制委员会在审议结果报告中予以说明", .before, .option⟩
theorem rule_1eeca84e8c15_45 (e : Evidence) :
    review check_1eeca84e8c15_45 e = .selected ↔ e.scope = .yes ∧ e.facts check_1eeca84e8c15_45.condition = .yes ∧
      e.sameSubject check_1eeca84e8c15_45.subject = .yes ∧ stageFact check_1eeca84e8c15_45 e = .yes ∧
      e.occurrence check_1eeca84e8c15_45.action = .yes :=
  positive_iff check_1eeca84e8c15_45 e
example : tests check_1eeca84e8c15_45 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .selected, .otherStage, .otherStage] := by rfl

end LocalLaw.Supplement
