import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第十条（节选）　采矿许可证有效期满需要继续采矿的，采矿权人应当在有效期届满前30日内，办理延续审批手续。
完整前件与应办分支
-/
def check_48bfa20e89df_10 : Rule :=
  ⟨"采矿许可证有效期满需要继续采矿的", "采矿权人应当在有效期届满前30日内，办理延续审批手续", .duty⟩
theorem rule_48bfa20e89df_10 (e : Evidence) :
    applyRule check_48bfa20e89df_10 e = result check_48bfa20e89df_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48bfa20e89df_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48bfa20e89df_10.response = .yes :=
  triggered_iff check_48bfa20e89df_10 e
example : tests check_48bfa20e89df_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十四条（节选）　造成重大经济损失或人员伤亡的，由所在地县(市)以上人民政府组织相关部门进行调查处理。
完整前件与指定办理分支
-/
def check_101afdfa5aa6_34 : Rule :=
  ⟨"造成重大经济损失或人员伤亡的", "由所在地县(市)以上人民政府组织相关部门进行调查处理", .assignment⟩
theorem rule_101afdfa5aa6_34 (e : Evidence) :
    applyRule check_101afdfa5aa6_34 e = result check_101afdfa5aa6_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_101afdfa5aa6_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_101afdfa5aa6_34.response = .yes :=
  triggered_iff check_101afdfa5aa6_34 e
example : tests check_101afdfa5aa6_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
