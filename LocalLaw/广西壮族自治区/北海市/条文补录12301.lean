import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十九条（节选）　在重点历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的，应当经市、县人民政府城乡规划主管部门会同同级文物主管部门批准。
触发事实下的义务记录
-/
def check_8ac48433caf4_19 : Rule :=
  ⟨"在重点历史文化街区核心保护范围内，拆除历史建筑以外的建筑物、构筑物或者其他设施的", "", "经市、县人民政府城乡规划主管部门会同同级文物主管部门批准", .condition, .duty⟩
theorem rule_8ac48433caf4_19 (e : Evidence) :
    review check_8ac48433caf4_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8ac48433caf4_19.condition = .yes ∧
      e.sameSubject check_8ac48433caf4_19.subject = .yes ∧ stageFact check_8ac48433caf4_19 e = .yes ∧
      e.occurrence check_8ac48433caf4_19.action = .yes :=
  positive_iff check_8ac48433caf4_19 e
example : tests check_8ac48433caf4_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
