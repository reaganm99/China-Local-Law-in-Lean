import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第三十一条（节选）　有关行政机关作出要求山体修复治理责任人对破损山体限期修复治理、恢复原状等义务的行政决定，山体修复治理责任人逾期不履行，经催告仍不履行的，有关行政机关可以代履行，或者委托没有利害关系的第三人代履行，所需费用由责任人承担。
触发事实下的可选路径记录
-/
def check_7fc810291c8b_31 : Rule :=
  ⟨"有关行政机关作出要求山体修复治理责任人对破损山体限期修复治理、恢复原状等义务的行政决定，山体修复治理责任人逾期不履行，经催告仍不履行的", "有关行政机关", "代履行，或者委托没有利害关系的第三人代履行，所需费用由责任人承担", .condition, .option⟩
theorem rule_7fc810291c8b_31 (e : Evidence) :
    review check_7fc810291c8b_31 e = .selected ↔ e.scope = .yes ∧ e.facts check_7fc810291c8b_31.condition = .yes ∧
      e.sameSubject check_7fc810291c8b_31.subject = .yes ∧ stageFact check_7fc810291c8b_31 e = .yes ∧
      e.occurrence check_7fc810291c8b_31.action = .yes :=
  positive_iff check_7fc810291c8b_31 e
example : tests check_7fc810291c8b_31 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
