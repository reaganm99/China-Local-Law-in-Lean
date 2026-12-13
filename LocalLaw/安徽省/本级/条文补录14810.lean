import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十七条（节选）　因保护、开发和利用风景名胜资源的需要，确需对风景区详细规划进行修改的，应当报请原审批机关批准。
完整前件与应办分支
-/
def check_e398a73395eb_17 : Rule :=
  ⟨"因保护、开发和利用风景名胜资源的需要，确需对风景区详细规划进行修改的", "应当报请原审批机关批准", .duty⟩
theorem rule_e398a73395eb_17 (e : Evidence) :
    applyRule check_e398a73395eb_17 e = result check_e398a73395eb_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e398a73395eb_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e398a73395eb_17.response = .yes :=
  triggered_iff check_e398a73395eb_17 e
example : tests check_e398a73395eb_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第十七条（节选）　利用河道、湖泊、水库从事养殖、旅游、体育、餐饮等活动的，应当符合水功能区划，服从防洪安全和水工程运行安全的需要。
完整前件与应办分支
-/
def check_d947b7882b46_17 : Rule :=
  ⟨"利用河道、湖泊、水库从事养殖、旅游、体育、餐饮等活动的", "应当符合水功能区划，服从防洪安全和水工程运行安全的需要", .duty⟩
theorem rule_d947b7882b46_17 (e : Evidence) :
    applyRule check_d947b7882b46_17 e = result check_d947b7882b46_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d947b7882b46_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d947b7882b46_17.response = .yes :=
  triggered_iff check_d947b7882b46_17 e
example : tests check_d947b7882b46_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
