import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第四十八条（节选）　有关行政主管部门依照法律规定作出要求当事人履行排除妨碍、恢复原状等义务的行政决定，当事人逾期不履行，经催告仍不履行，其后果已经或者将危害交通安全、造成环境污染或者破坏自然资源的，有关行政主管部门可以代履行，或者委托没有利害关系的第三人代履行。
触发事实下的可选路径记录
-/
def check_c30e87c6a164_48 : Rule :=
  ⟨"有关行政主管部门依照法律规定作出要求当事人履行排除妨碍、恢复原状等义务的行政决定，当事人逾期不履行，经催告仍不履行，其后果已经或者将危害交通安全、造成环境污染或者破坏自然资源的", "有关行政主管部门", "代履行，或者委托没有利害关系的第三人代履行", .condition, .option⟩
theorem rule_c30e87c6a164_48 (e : Evidence) :
    review check_c30e87c6a164_48 e = .selected ↔ e.scope = .yes ∧ e.facts check_c30e87c6a164_48.condition = .yes ∧
      e.sameSubject check_c30e87c6a164_48.subject = .yes ∧ stageFact check_c30e87c6a164_48 e = .yes ∧
      e.occurrence check_c30e87c6a164_48.action = .yes :=
  positive_iff check_c30e87c6a164_48 e
example : tests check_c30e87c6a164_48 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
