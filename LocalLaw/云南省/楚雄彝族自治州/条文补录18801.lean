import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第三十四条（节选）　违反《中华人民共和国土地管理法》《中华人民共和国自然保护区条例》《风景名胜区条例》等有关法律法规规定的，除土林管理机构经批准授权行使的行政处罚权外，其他行政处罚权由有关行政主管部门依法行使。
事项与原文指定办理方
-/
def check_bbf0491bf909_34 : Rule :=
  ⟨"违反《中华人民共和国土地管理法》《中华人民共和国自然保护区条例》《风景名胜区条例》等有关法律法规规定的，除土林管理机构经批准授权行使的行政处罚权外，其他行政处罚权", "由有关行政主管部门依法行使", .assignment⟩
theorem rule_bbf0491bf909_34 (e : Evidence) :
    applyRule check_bbf0491bf909_34 e = result check_bbf0491bf909_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bbf0491bf909_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bbf0491bf909_34.response = .yes :=
  triggered_iff check_bbf0491bf909_34 e
example : tests check_bbf0491bf909_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
