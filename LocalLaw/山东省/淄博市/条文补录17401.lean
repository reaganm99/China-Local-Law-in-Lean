import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三十六条（节选）　本章未作规定的，适用本条例的其他规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_c7fd25d443ef_36 : Rule :=
  ⟨"本章未作规定的", "适用本条例的其他规定", .referral⟩
theorem rule_c7fd25d443ef_36 (e : Evidence) :
    applyRule check_c7fd25d443ef_36 e = result check_c7fd25d443ef_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7fd25d443ef_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7fd25d443ef_36.response = .yes :=
  triggered_iff check_c7fd25d443ef_36 e
example : tests check_c7fd25d443ef_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第六十三条（节选）　情节严重的，由工商行政管理机关吊销营业执照。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c4f65ec0abb4_63 : Rule :=
  ⟨"情节严重的", "由工商行政管理机关吊销营业执照", .assignment⟩
theorem rule_c4f65ec0abb4_63 (e : Evidence) :
    applyRule check_c4f65ec0abb4_63 e = result check_c4f65ec0abb4_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4f65ec0abb4_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4f65ec0abb4_63.response = .yes :=
  triggered_iff check_c4f65ec0abb4_63 e
example : tests check_c4f65ec0abb4_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
