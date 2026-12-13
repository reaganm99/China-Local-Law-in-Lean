import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十四条（节选）　在历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当经区建设主管部门会同同级自然资源主管部门、文物主管部门批准。
触发事实下的义务记录
-/
def check_998ca2410280_24 : Rule :=
  ⟨"在历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的", "", "经区建设主管部门会同同级自然资源主管部门、文物主管部门批准", .condition, .duty⟩
theorem rule_998ca2410280_24 (e : Evidence) :
    review check_998ca2410280_24 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_998ca2410280_24.condition = .yes ∧
      e.sameSubject check_998ca2410280_24.subject = .yes ∧ stageFact check_998ca2410280_24 e = .yes ∧
      e.occurrence check_998ca2410280_24.action = .yes :=
  positive_iff check_998ca2410280_24 e
example : tests check_998ca2410280_24 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十条（节选）　非国有历史建筑所有权人按照本条例规定进行维护修缮，承担维护修缮费用仍有困难的，市、区人民政府可以给予维护修缮补助。
触发事实下的可选路径记录
-/
def check_998ca2410280_40 : Rule :=
  ⟨"非国有历史建筑所有权人按照本条例规定进行维护修缮，承担维护修缮费用仍有困难的", "市、区人民政府", "给予维护修缮补助", .condition, .option⟩
theorem rule_998ca2410280_40 (e : Evidence) :
    review check_998ca2410280_40 e = .selected ↔ e.scope = .yes ∧ e.facts check_998ca2410280_40.condition = .yes ∧
      e.sameSubject check_998ca2410280_40.subject = .yes ∧ stageFact check_998ca2410280_40 e = .yes ∧
      e.occurrence check_998ca2410280_40.action = .yes :=
  positive_iff check_998ca2410280_40 e
example : tests check_998ca2410280_40 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
