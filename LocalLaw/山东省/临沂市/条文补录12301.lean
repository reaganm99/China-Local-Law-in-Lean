import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十五条（节选）　对已具备供热条件的住宅小区，申请用热户数达到总户数百分之五十以上的，供热企业应当供热。
触发事实下的义务记录
-/
def check_48a761f06ac4_15 : Rule :=
  ⟨"对已具备供热条件的住宅小区，申请用热户数达到总户数百分之五十以上的", "供热企业", "供热", .condition, .duty⟩
theorem rule_48a761f06ac4_15 (e : Evidence) :
    review check_48a761f06ac4_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_48a761f06ac4_15.condition = .yes ∧
      e.sameSubject check_48a761f06ac4_15.subject = .yes ∧ stageFact check_48a761f06ac4_15 e = .yes ∧
      e.occurrence check_48a761f06ac4_15.action = .yes :=
  positive_iff check_48a761f06ac4_15 e
example : tests check_48a761f06ac4_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
