import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五十二条（节选）　业主、物业使用人要求承租车位（库）的，建设单位不得以只售不租为由拒绝。
触发事实下的禁令记录
-/
def check_c8b7975faa86_52 : Rule :=
  ⟨"业主、物业使用人要求承租车位（库）的", "建设单位", "以只售不租为由拒绝", .condition, .ban⟩
theorem rule_c8b7975faa86_52 (e : Evidence) :
    review check_c8b7975faa86_52 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_c8b7975faa86_52.condition = .yes ∧
      e.sameSubject check_c8b7975faa86_52.subject = .yes ∧ stageFact check_c8b7975faa86_52 e = .yes ∧
      e.occurrence check_c8b7975faa86_52.action = .yes :=
  positive_iff check_c8b7975faa86_52 e
example : tests check_c8b7975faa86_52 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

end LocalLaw.Supplement
