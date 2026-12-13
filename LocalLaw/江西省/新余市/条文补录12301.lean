import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第九条（节选）　森林公园内的森林、林木、林地及其他土地等自然资源和房屋等财产的所有权人、使用权人的合法权益受法律保护，因设立森林公园造成其财产损失的，应当依法给予补偿。
触发事实下的义务记录
-/
def check_cc1afb0255c4_9 : Rule :=
  ⟨"森林公园内的森林、林木、林地及其他土地等自然资源和房屋等财产的所有权人、使用权人的合法权益受法律保护，因设立森林公园造成其财产损失的", "", "依法给予补偿", .condition, .duty⟩
theorem rule_cc1afb0255c4_9 (e : Evidence) :
    review check_cc1afb0255c4_9 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_cc1afb0255c4_9.condition = .yes ∧
      e.sameSubject check_cc1afb0255c4_9.subject = .yes ∧ stageFact check_cc1afb0255c4_9 e = .yes ∧
      e.occurrence check_cc1afb0255c4_9.action = .yes :=
  positive_iff check_cc1afb0255c4_9 e
example : tests check_cc1afb0255c4_9 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
