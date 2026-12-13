import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第十九条（节选）　建设工程施工单位暂时不能开工建设的，应当采取扬尘污染防治措施。
分句明示条件·完整前件与应办分支
-/
def check_3aa44e4adc25_19 : Rule :=
  ⟨"建设工程施工单位暂时不能开工建设的", "应当采取扬尘污染防治措施", .duty⟩
theorem rule_3aa44e4adc25_19 (e : Evidence) :
    applyRule check_3aa44e4adc25_19 e = result check_3aa44e4adc25_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3aa44e4adc25_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3aa44e4adc25_19.response = .yes :=
  triggered_iff check_3aa44e4adc25_19 e
example : tests check_3aa44e4adc25_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三十条（节选）　集体和个人所有的人工商品林依法实行自主经营，在不超出年采伐限额的前提下，实行林木采伐限额五年总额控制，主伐年龄由经营者根据实际情况自主决定，主伐限额年度有结余的，按照国家和省有关规定结转使用。
分句明示条件·完整前件与适用依据分支
-/
def check_dc6d3b0dbf17_30 : Rule :=
  ⟨"集体和个人所有的人工商品林依法实行自主经营，在不超出年采伐限额的前提下，实行林木采伐限额五年总额控制，主伐年龄由经营者根据实际情况自主决定，主伐限额年度有结余的", "按照国家和省有关规定结转使用", .referral⟩
theorem rule_dc6d3b0dbf17_30 (e : Evidence) :
    applyRule check_dc6d3b0dbf17_30 e = result check_dc6d3b0dbf17_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc6d3b0dbf17_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc6d3b0dbf17_30.response = .yes :=
  triggered_iff check_dc6d3b0dbf17_30 e
example : tests check_dc6d3b0dbf17_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第三十四条（节选）　违反本条例道路通行规定，情节轻微未影响道路通行的，公安机关交通管理部门应当指出违法行为，给予口头警告后放行。
分句明示条件·完整前件与应办分支
-/
def check_1ccf96265737_34 : Rule :=
  ⟨"违反本条例道路通行规定，情节轻微未影响道路通行的", "公安机关交通管理部门应当指出违法行为，给予口头警告后放行", .duty⟩
theorem rule_1ccf96265737_34 (e : Evidence) :
    applyRule check_1ccf96265737_34 e = result check_1ccf96265737_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ccf96265737_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ccf96265737_34.response = .yes :=
  triggered_iff check_1ccf96265737_34 e
example : tests check_1ccf96265737_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
