import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十一条（节选）　游艇所有权人为中国公民，在珠海有住所或者主要营业所的，可以向海事机构申请办理船舶所有权登记和船舶国籍登记。
触发事实下的可选路径记录
-/
def check_3c4dcfe661fa_11 : Rule :=
  ⟨"游艇所有权人为中国公民，在珠海有住所或者主要营业所的", "", "向海事机构申请办理船舶所有权登记和船舶国籍登记", .condition, .option⟩
theorem rule_3c4dcfe661fa_11 (e : Evidence) :
    review check_3c4dcfe661fa_11 e = .selected ↔ e.scope = .yes ∧ e.facts check_3c4dcfe661fa_11.condition = .yes ∧
      e.sameSubject check_3c4dcfe661fa_11.subject = .yes ∧ stageFact check_3c4dcfe661fa_11 e = .yes ∧
      e.occurrence check_3c4dcfe661fa_11.action = .yes :=
  positive_iff check_3c4dcfe661fa_11 e
example : tests check_3c4dcfe661fa_11 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
