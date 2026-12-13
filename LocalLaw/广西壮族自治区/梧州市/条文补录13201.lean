import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十七条（节选）　法律、法规没有规定的，由城市绿化行政主管部门按照有利于绿化建设和方便养护的原则指定或者委托管理养护责任人。
完整前件与指定办理分支
-/
def check_2f3a3e84ee96_27 : Rule :=
  ⟨"法律、法规没有规定的", "由城市绿化行政主管部门按照有利于绿化建设和方便养护的原则指定或者委托管理养护责任人", .assignment⟩
theorem rule_2f3a3e84ee96_27 (e : Evidence) :
    applyRule check_2f3a3e84ee96_27 e = result check_2f3a3e84ee96_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f3a3e84ee96_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f3a3e84ee96_27.response = .yes :=
  triggered_iff check_2f3a3e84ee96_27 e
example : tests check_2f3a3e84ee96_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第十二条（节选）　不具备原址保护条件的，参照文物保护的相关规定，实施保护管理。
完整前件与适用依据分支
-/
def check_63389f3fca5b_12 : Rule :=
  ⟨"不具备原址保护条件的", "参照文物保护的相关规定，实施保护管理", .referral⟩
theorem rule_63389f3fca5b_12 (e : Evidence) :
    applyRule check_63389f3fca5b_12 e = result check_63389f3fca5b_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63389f3fca5b_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63389f3fca5b_12.response = .yes :=
  triggered_iff check_63389f3fca5b_12 e
example : tests check_63389f3fca5b_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
