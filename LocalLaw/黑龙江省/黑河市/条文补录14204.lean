import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十三条（节选）　按照层高加收热费超过百分之百的，供热用热双方可以协商收费。
触发事实下的可选路径记录
-/
def check_1ea02266a5bf_13 : Rule :=
  ⟨"按照层高加收热费超过百分之百的", "供热用热双方", "协商收费", .condition, .option⟩
theorem rule_1ea02266a5bf_13 (e : Evidence) :
    review check_1ea02266a5bf_13 e = .selected ↔ e.scope = .yes ∧ e.facts check_1ea02266a5bf_13.condition = .yes ∧
      e.sameSubject check_1ea02266a5bf_13.subject = .yes ∧ stageFact check_1ea02266a5bf_13 e = .yes ∧
      e.occurrence check_1ea02266a5bf_13.action = .yes :=
  positive_iff check_1ea02266a5bf_13 e
example : tests check_1ea02266a5bf_13 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
