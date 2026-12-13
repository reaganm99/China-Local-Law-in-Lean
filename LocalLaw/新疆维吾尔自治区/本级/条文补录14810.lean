import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十七条（节选）　需要绕行的，标明绕行路线，不能绕行的，应当修建临时道路，采取疏导措施，及时修复，保证车辆和行人通行。
触发事实下的义务记录
-/
def check_abedd4760fa5_17 : Rule :=
  ⟨"需要绕行的，标明绕行路线，不能绕行的", "", "修建临时道路，采取疏导措施，及时修复，保证车辆和行人通行", .condition, .duty⟩
theorem rule_abedd4760fa5_17 (e : Evidence) :
    review check_abedd4760fa5_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_abedd4760fa5_17.condition = .yes ∧
      e.sameSubject check_abedd4760fa5_17.subject = .yes ∧ stageFact check_abedd4760fa5_17 e = .yes ∧
      e.occurrence check_abedd4760fa5_17.action = .yes :=
  positive_iff check_abedd4760fa5_17 e
example : tests check_abedd4760fa5_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
