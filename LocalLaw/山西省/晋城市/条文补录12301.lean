import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第十八条（节选）　自用充电基础设施所有权人不具备日常安全管理条件或者能力的，应当委托具有相关能力的运行维护管理单位进行管理，并签订协议明确运行维护管理内容。
触发事实下的义务记录
-/
def check_9fda3f706ca9_18 : Rule :=
  ⟨"自用充电基础设施所有权人不具备日常安全管理条件或者能力的", "", "委托具有相关能力的运行维护管理单位进行管理，并签订协议明确运行维护管理内容", .condition, .duty⟩
theorem rule_9fda3f706ca9_18 (e : Evidence) :
    review check_9fda3f706ca9_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9fda3f706ca9_18.condition = .yes ∧
      e.sameSubject check_9fda3f706ca9_18.subject = .yes ∧ stageFact check_9fda3f706ca9_18 e = .yes ∧
      e.occurrence check_9fda3f706ca9_18.action = .yes :=
  positive_iff check_9fda3f706ca9_18 e
example : tests check_9fda3f706ca9_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
