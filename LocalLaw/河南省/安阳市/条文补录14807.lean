import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第十九条（节选）　城镇居民二次供水设施移交城镇公共供水企业统一管理的，城镇公共供水企业应当与最终用户签订供用水合同，实现由城镇公共供水企业计量到户、抄表到户、服务到户。
触发事实下的义务记录
-/
def check_2d399d8d95c9_19 : Rule :=
  ⟨"城镇居民二次供水设施移交城镇公共供水企业统一管理的", "城镇公共供水企业", "与最终用户签订供用水合同，实现由城镇公共供水企业计量到户、抄表到户、服务到户", .condition, .duty⟩
theorem rule_2d399d8d95c9_19 (e : Evidence) :
    review check_2d399d8d95c9_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_2d399d8d95c9_19.condition = .yes ∧
      e.sameSubject check_2d399d8d95c9_19.subject = .yes ∧ stageFact check_2d399d8d95c9_19 e = .yes ∧
      e.occurrence check_2d399d8d95c9_19.action = .yes :=
  positive_iff check_2d399d8d95c9_19 e
example : tests check_2d399d8d95c9_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
