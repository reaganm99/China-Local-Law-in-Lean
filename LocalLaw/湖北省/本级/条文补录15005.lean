import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十七条（节选）　公民申请法律援助的事项属于非诉讼法律事项的，可以向有权处理机关所在地、申请人住所地或者事项发生地的法律援助机构提出。
触发事实下的可选路径记录
-/
def check_09bf010a5a0e_17 : Rule :=
  ⟨"公民申请法律援助的事项属于非诉讼法律事项的", "", "向有权处理机关所在地、申请人住所地或者事项发生地的法律援助机构提出", .condition, .option⟩
theorem rule_09bf010a5a0e_17 (e : Evidence) :
    review check_09bf010a5a0e_17 e = .selected ↔ e.scope = .yes ∧ e.facts check_09bf010a5a0e_17.condition = .yes ∧
      e.sameSubject check_09bf010a5a0e_17.subject = .yes ∧ stageFact check_09bf010a5a0e_17 e = .yes ∧
      e.occurrence check_09bf010a5a0e_17.action = .yes :=
  positive_iff check_09bf010a5a0e_17 e
example : tests check_09bf010a5a0e_17 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
