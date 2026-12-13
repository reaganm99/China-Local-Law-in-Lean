import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第三十六条（节选）　经批准夜间作业的，必须公告附近居民，并采取措施降低噪声，减少对居民生活的干扰。
触发事实下的义务记录
-/
def check_0a398d4df8c8_36 : Rule :=
  ⟨"经批准夜间作业的", "", "公告附近居民，并采取措施降低噪声，减少对居民生活的干扰", .condition, .duty⟩
theorem rule_0a398d4df8c8_36 (e : Evidence) :
    review check_0a398d4df8c8_36 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0a398d4df8c8_36.condition = .yes ∧
      e.sameSubject check_0a398d4df8c8_36.subject = .yes ∧ stageFact check_0a398d4df8c8_36 e = .yes ∧
      e.occurrence check_0a398d4df8c8_36.action = .yes :=
  positive_iff check_0a398d4df8c8_36 e
example : tests check_0a398d4df8c8_36 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
