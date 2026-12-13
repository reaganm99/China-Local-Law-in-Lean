import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十四条（节选）　举办大型赛会和其他社会公益活动需要志愿服务的，举办方可以委托或者联合志愿服务组织共同开展志愿服务活动。
触发事实下的可选路径记录
-/
def check_bac16612ad55_24 : Rule :=
  ⟨"举办大型赛会和其他社会公益活动需要志愿服务的", "举办方", "委托或者联合志愿服务组织共同开展志愿服务活动", .condition, .option⟩
theorem rule_bac16612ad55_24 (e : Evidence) :
    review check_bac16612ad55_24 e = .selected ↔ e.scope = .yes ∧ e.facts check_bac16612ad55_24.condition = .yes ∧
      e.sameSubject check_bac16612ad55_24.subject = .yes ∧ stageFact check_bac16612ad55_24 e = .yes ∧
      e.occurrence check_bac16612ad55_24.action = .yes :=
  positive_iff check_bac16612ad55_24 e
example : tests check_bac16612ad55_24 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
