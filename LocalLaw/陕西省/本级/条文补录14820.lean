import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十八条（节选）　县级以上地方各级人民代表大会专门委员会、工作委员会或者常务委员会办事机构在办理代表议案时，应当与代表联系沟通，充分听取意见，将办理结果书面答复代表，并印发下一次人民代表大会会议。
办理场合下的义务记录
-/
def check_b2b4f1052571_38 : Rule :=
  ⟨"县级以上地方各级人民代表大会专门委员会、工作委员会或者常务委员会办事机构在办理代表议案时", "", "与代表联系沟通，充分听取意见，将办理结果书面答复代表，并印发下一次人民代表大会会议", .during, .duty⟩
theorem rule_b2b4f1052571_38 (e : Evidence) :
    review check_b2b4f1052571_38 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b2b4f1052571_38.condition = .yes ∧
      e.sameSubject check_b2b4f1052571_38.subject = .yes ∧ stageFact check_b2b4f1052571_38 e = .yes ∧
      e.occurrence check_b2b4f1052571_38.action = .yes :=
  positive_iff check_b2b4f1052571_38 e
example : tests check_b2b4f1052571_38 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
