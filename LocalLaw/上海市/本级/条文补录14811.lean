import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十九条（节选）　经注册登记的车辆，发生登记事项变更、所有权转移、用作抵押以及报废、灭失等情况的，应当按照规定办理变更登记、转移登记、抵押登记和注销登记。
触发事实下的义务记录
-/
def check_6554fedcb342_19 : Rule :=
  ⟨"经注册登记的车辆，发生登记事项变更、所有权转移、用作抵押以及报废、灭失等情况的", "", "按照规定办理变更登记、转移登记、抵押登记和注销登记", .condition, .duty⟩
theorem rule_6554fedcb342_19 (e : Evidence) :
    review check_6554fedcb342_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_6554fedcb342_19.condition = .yes ∧
      e.sameSubject check_6554fedcb342_19.subject = .yes ∧ stageFact check_6554fedcb342_19 e = .yes ∧
      e.occurrence check_6554fedcb342_19.action = .yes :=
  positive_iff check_6554fedcb342_19 e
example : tests check_6554fedcb342_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
