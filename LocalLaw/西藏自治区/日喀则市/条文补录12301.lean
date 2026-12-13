import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十八条（节选）　建设单位在申请办理房屋所有权首次登记时，应当将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施和物业服务用房及其占用范围内的建设用地使用权一并申请登记为业主共有。
办理场合下的义务记录
-/
def check_b6f896f333dd_18 : Rule :=
  ⟨"建设单位在申请办理房屋所有权首次登记时", "", "将建筑区划内依法属于业主共有的道路、绿地、其他公共场所、公用设施和物业服务用房及其占用范围内的建设用地使用权一并申请登记为业主共有", .during, .duty⟩
theorem rule_b6f896f333dd_18 (e : Evidence) :
    review check_b6f896f333dd_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b6f896f333dd_18.condition = .yes ∧
      e.sameSubject check_b6f896f333dd_18.subject = .yes ∧ stageFact check_b6f896f333dd_18 e = .yes ∧
      e.occurrence check_b6f896f333dd_18.action = .yes :=
  positive_iff check_b6f896f333dd_18 e
example : tests check_b6f896f333dd_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement
