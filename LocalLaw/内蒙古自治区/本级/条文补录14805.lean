import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第四十九条（节选）　供热设施发生故障需要抢修时，热源单位或者供热单位可以先行施工，后补办有关手续。
办理场合下的可选路径记录
-/
def check_bf8296c44935_49 : Rule :=
  ⟨"供热设施发生故障需要抢修时", "热源单位或者供热单位", "先行施工，后补办有关手续", .during, .option⟩
theorem rule_bf8296c44935_49 (e : Evidence) :
    review check_bf8296c44935_49 e = .selected ↔ e.scope = .yes ∧ e.facts check_bf8296c44935_49.condition = .yes ∧
      e.sameSubject check_bf8296c44935_49.subject = .yes ∧ stageFact check_bf8296c44935_49 e = .yes ∧
      e.occurrence check_bf8296c44935_49.action = .yes :=
  positive_iff check_bf8296c44935_49 e
example : tests check_bf8296c44935_49 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .selected, .otherStage] := by rfl

end LocalLaw.Supplement
