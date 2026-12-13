import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第二十六条（节选）　所有权人下落不明，且无法定继承人或者合法代理人的，传统建筑所在地村民委员会经过公告满一年无人认领可以依法代管，并承担传统建筑的维护、修缮责任。
触发事实下的可选路径记录
-/
def check_2523b0ec3d4b_26 : Rule :=
  ⟨"所有权人下落不明，且无法定继承人或者合法代理人的", "传统建筑所在地村民委员会经过公告满一年无人认领", "依法代管，并承担传统建筑的维护、修缮责任", .condition, .option⟩
theorem rule_2523b0ec3d4b_26 (e : Evidence) :
    review check_2523b0ec3d4b_26 e = .selected ↔ e.scope = .yes ∧ e.facts check_2523b0ec3d4b_26.condition = .yes ∧
      e.sameSubject check_2523b0ec3d4b_26.subject = .yes ∧ stageFact check_2523b0ec3d4b_26 e = .yes ∧
      e.occurrence check_2523b0ec3d4b_26.action = .yes :=
  positive_iff check_2523b0ec3d4b_26 e
example : tests check_2523b0ec3d4b_26 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
