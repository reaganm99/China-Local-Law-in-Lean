import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《汕头市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd
原文节选
第九条（节选）　荣誉市民违反中华人民共和国法律受刑事追究的，由市人民政府提请市人民代表大会常务委员会撤销其荣誉市民称号。
分句明示条件·完整前件与指定办理分支
-/
def check_86be86dab0b2_9 : Rule :=
  ⟨"荣誉市民违反中华人民共和国法律受刑事追究的", "由市人民政府提请市人民代表大会常务委员会撤销其荣誉市民称号", .assignment⟩
theorem rule_86be86dab0b2_9 (e : Evidence) :
    applyRule check_86be86dab0b2_9 e = result check_86be86dab0b2_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86be86dab0b2_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86be86dab0b2_9.response = .yes :=
  triggered_iff check_86be86dab0b2_9 e
example : tests check_86be86dab0b2_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第十四条（节选）　未经设计审核或者设计审核不合格的，不得施工；
分句明示条件·完整前件与禁止分支
-/
def check_07793d49dbc8_14 : Rule :=
  ⟨"未经设计审核或者设计审核不合格的", "不得施工", .ban⟩
theorem rule_07793d49dbc8_14 (e : Evidence) :
    applyRule check_07793d49dbc8_14 e = result check_07793d49dbc8_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07793d49dbc8_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07793d49dbc8_14.response = .yes :=
  triggered_iff check_07793d49dbc8_14 e
example : tests check_07793d49dbc8_14 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
