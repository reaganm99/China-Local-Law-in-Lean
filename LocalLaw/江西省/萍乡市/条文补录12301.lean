import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《萍乡市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd440300b68a6
原文节选
第十八条（节选）　鼓励企业柔性引进高层次人才，对人才飞地引进的全职人员，经有关部门认定的，可以按照规定同等享受本市人才服务保障政策。
触发事实下的可选路径记录
-/
def check_4d6c492a59f3_18 : Rule :=
  ⟨"鼓励企业柔性引进高层次人才，对人才飞地引进的全职人员，经有关部门认定的", "", "按照规定同等享受本市人才服务保障政策", .condition, .option⟩
theorem rule_4d6c492a59f3_18 (e : Evidence) :
    review check_4d6c492a59f3_18 e = .selected ↔ e.scope = .yes ∧ e.facts check_4d6c492a59f3_18.condition = .yes ∧
      e.sameSubject check_4d6c492a59f3_18.subject = .yes ∧ stageFact check_4d6c492a59f3_18 e = .yes ∧
      e.occurrence check_4d6c492a59f3_18.action = .yes :=
  positive_iff check_4d6c492a59f3_18 e
example : tests check_4d6c492a59f3_18 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
