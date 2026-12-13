import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第八条（节选）　在确定为历史建筑之前，自然资源主管部门应当会同同级文化旅游主管部门征求建筑物、构筑物所有权人、其他利害关系人和公众的意见，并组织专家委员会评审。
前置时点下的义务记录
-/
def check_80df0ed8ef3c_8 : Rule :=
  ⟨"在确定为历史建筑之前", "自然资源主管部门", "会同同级文化旅游主管部门征求建筑物、构筑物所有权人、其他利害关系人和公众的意见，并组织专家委员会评审", .before, .duty⟩
theorem rule_80df0ed8ef3c_8 (e : Evidence) :
    review check_80df0ed8ef3c_8 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_80df0ed8ef3c_8.condition = .yes ∧
      e.sameSubject check_80df0ed8ef3c_8.subject = .yes ∧ stageFact check_80df0ed8ef3c_8 e = .yes ∧
      e.occurrence check_80df0ed8ef3c_8.action = .yes :=
  positive_iff check_80df0ed8ef3c_8 e
example : tests check_80df0ed8ef3c_8 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

end LocalLaw.Supplement
