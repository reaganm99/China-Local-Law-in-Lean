import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第三十四条（节选）　在纠纷化解过程中当事人扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的，纠纷化解工作人员可以终止纠纷化解工作，并由有权机关依法处理。
触发事实下的可选路径记录
-/
def check_8818c79ee13a_34 : Rule :=
  ⟨"在纠纷化解过程中当事人扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的", "纠纷化解工作人员", "终止纠纷化解工作，并由有权机关依法处理", .condition, .option⟩
theorem rule_8818c79ee13a_34 (e : Evidence) :
    review check_8818c79ee13a_34 e = .selected ↔ e.scope = .yes ∧ e.facts check_8818c79ee13a_34.condition = .yes ∧
      e.sameSubject check_8818c79ee13a_34.subject = .yes ∧ stageFact check_8818c79ee13a_34 e = .yes ∧
      e.occurrence check_8818c79ee13a_34.action = .yes :=
  positive_iff check_8818c79ee13a_34 e
example : tests check_8818c79ee13a_34 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
