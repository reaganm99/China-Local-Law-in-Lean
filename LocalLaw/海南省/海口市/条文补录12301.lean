import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第十五条（节选）　委托人委托房地产中介服务机构转让房地产的，应当向房地产中介服务机构提供所委托转让房地产的所有权、建筑面积、抵押、使用现状等情况，并对所提供资料的真实性负责。
触发事实下的义务记录
-/
def check_30a32e3b248e_15 : Rule :=
  ⟨"委托人委托房地产中介服务机构转让房地产的", "", "向房地产中介服务机构提供所委托转让房地产的所有权、建筑面积、抵押、使用现状等情况，并对所提供资料的真实性负责", .condition, .duty⟩
theorem rule_30a32e3b248e_15 (e : Evidence) :
    review check_30a32e3b248e_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_30a32e3b248e_15.condition = .yes ∧
      e.sameSubject check_30a32e3b248e_15.subject = .yes ∧ stageFact check_30a32e3b248e_15 e = .yes ∧
      e.occurrence check_30a32e3b248e_15.action = .yes :=
  positive_iff check_30a32e3b248e_15 e
example : tests check_30a32e3b248e_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
