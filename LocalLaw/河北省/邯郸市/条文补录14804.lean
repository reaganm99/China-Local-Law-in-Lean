import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第二十条（节选）　离婚、丧偶妇女有权根据户籍管理规定迁移户口，暂无固定住所的，可以申请将户口迁移至现户口所在派出所公共地址上。
触发事实下的可选路径记录
-/
def check_b5fa0ed35a9c_20 : Rule :=
  ⟨"离婚、丧偶妇女有权根据户籍管理规定迁移户口，暂无固定住所的", "", "申请将户口迁移至现户口所在派出所公共地址上", .condition, .option⟩
theorem rule_b5fa0ed35a9c_20 (e : Evidence) :
    review check_b5fa0ed35a9c_20 e = .selected ↔ e.scope = .yes ∧ e.facts check_b5fa0ed35a9c_20.condition = .yes ∧
      e.sameSubject check_b5fa0ed35a9c_20.subject = .yes ∧ stageFact check_b5fa0ed35a9c_20 e = .yes ∧
      e.occurrence check_b5fa0ed35a9c_20.action = .yes :=
  positive_iff check_b5fa0ed35a9c_20 e
example : tests check_b5fa0ed35a9c_20 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
