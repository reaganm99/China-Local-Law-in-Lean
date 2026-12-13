import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第九条（节选）　申请设立风景名胜区的人民政府在报请审批前，应当与风景名胜区内的土地、森林、滩涂、水流等自然资源和建（构）筑物等财产的所有权人、使用权人充分协商，并征求同级人民代表大会常务委员会的意见。
前置时点下的义务记录
-/
def check_5c502569772d_9 : Rule :=
  ⟨"申请设立风景名胜区的人民政府在报请审批前", "", "与风景名胜区内的土地、森林、滩涂、水流等自然资源和建（构）筑物等财产的所有权人、使用权人充分协商，并征求同级人民代表大会常务委员会的意见", .before, .duty⟩
theorem rule_5c502569772d_9 (e : Evidence) :
    review check_5c502569772d_9 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5c502569772d_9.condition = .yes ∧
      e.sameSubject check_5c502569772d_9.subject = .yes ∧ stageFact check_5c502569772d_9 e = .yes ∧
      e.occurrence check_5c502569772d_9.action = .yes :=
  positive_iff check_5c502569772d_9 e
example : tests check_5c502569772d_9 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

end LocalLaw.Supplement
