import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十五条（节选）　传统建筑所有权人下落不明，且无法定继承人或者合法代理人的，传统建筑所在地村民委员会经过公告满一年无人认领可以依法代管，承担传统建筑的维护、修缮责任。
触发事实下的可选路径记录
-/
def check_dae0d98ef92d_15 : Rule :=
  ⟨"传统建筑所有权人下落不明，且无法定继承人或者合法代理人的", "传统建筑所在地村民委员会经过公告满一年无人认领", "依法代管，承担传统建筑的维护、修缮责任", .condition, .option⟩
theorem rule_dae0d98ef92d_15 (e : Evidence) :
    review check_dae0d98ef92d_15 e = .selected ↔ e.scope = .yes ∧ e.facts check_dae0d98ef92d_15.condition = .yes ∧
      e.sameSubject check_dae0d98ef92d_15.subject = .yes ∧ stageFact check_dae0d98ef92d_15 e = .yes ∧
      e.occurrence check_dae0d98ef92d_15.action = .yes :=
  positive_iff check_dae0d98ef92d_15 e
example : tests check_dae0d98ef92d_15 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
