import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第三十条（节选）　拒不补种树木或者补种不符合国家有关规定的，由县级以上地方人民政府林业和草原主管部门组织代为补种，所需费用由违法者支付。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_edd8197f25fa_30 : Rule :=
  ⟨"拒不补种树木或者补种不符合国家有关规定的", "由县级以上地方人民政府林业和草原主管部门组织代为补种，所需费用由违法者支付", .assignment⟩
theorem rule_edd8197f25fa_30 (e : Evidence) :
    applyRule check_edd8197f25fa_30 e = result check_edd8197f25fa_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edd8197f25fa_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edd8197f25fa_30.response = .yes :=
  triggered_iff check_edd8197f25fa_30 e
example : tests check_edd8197f25fa_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十条（节选）　属于国家级、省级的，由州、县（市）人民政府文化行政主管部门逐级上报，提出重新认定非遗代表性传承人的建议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9cd403870e4a_20 : Rule :=
  ⟨"属于国家级、省级的", "由州、县（市）人民政府文化行政主管部门逐级上报，提出重新认定非遗代表性传承人的建议", .assignment⟩
theorem rule_9cd403870e4a_20 (e : Evidence) :
    applyRule check_9cd403870e4a_20 e = result check_9cd403870e4a_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9cd403870e4a_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9cd403870e4a_20.response = .yes :=
  triggered_iff check_9cd403870e4a_20 e
example : tests check_9cd403870e4a_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
