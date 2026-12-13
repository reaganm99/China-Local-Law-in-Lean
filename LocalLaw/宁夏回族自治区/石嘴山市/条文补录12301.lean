import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第八条（节选）　工业遗产核心物项涉及多个所有权人、管理人或者使用人的，各利害关系人协商一致后可以联合提出申请。
触发事实下的可选路径记录
-/
def check_5d52a1278cf9_8 : Rule :=
  ⟨"工业遗产核心物项涉及多个所有权人、管理人或者使用人的", "各利害关系人协商一致后", "联合提出申请", .condition, .option⟩
theorem rule_5d52a1278cf9_8 (e : Evidence) :
    review check_5d52a1278cf9_8 e = .selected ↔ e.scope = .yes ∧ e.facts check_5d52a1278cf9_8.condition = .yes ∧
      e.sameSubject check_5d52a1278cf9_8.subject = .yes ∧ stageFact check_5d52a1278cf9_8 e = .yes ∧
      e.occurrence check_5d52a1278cf9_8.action = .yes :=
  positive_iff check_5d52a1278cf9_8 e
example : tests check_5d52a1278cf9_8 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
