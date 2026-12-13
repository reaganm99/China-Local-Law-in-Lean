import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_7bc50d582a7c_38 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_7bc50d582a7c_38 (e : Evidence) :
    applyRule check_7bc50d582a7c_38 e = result check_7bc50d582a7c_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7bc50d582a7c_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7bc50d582a7c_38.response = .yes :=
  triggered_iff check_7bc50d582a7c_38 e
example : tests check_7bc50d582a7c_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二条（节选）　法律法规对历史文化名城保护利用中涉及的文物、非物质文化遗产、自然保护地、宗教活动场所等另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_a2c899b65792_2 : Rule :=
  ⟨"法律法规对历史文化名城保护利用中涉及的文物、非物质文化遗产、自然保护地、宗教活动场所等另有规定的", "从其规定", .referral⟩
theorem rule_a2c899b65792_2 (e : Evidence) :
    applyRule check_a2c899b65792_2 e = result check_a2c899b65792_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a2c899b65792_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a2c899b65792_2.response = .yes :=
  triggered_iff check_a2c899b65792_2 e
example : tests check_a2c899b65792_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十八条（节选）　需要改变工程建设施工方案的，应当报经原批准机关同意。
完整前件与应办分支
-/
def check_77c69c4c8cf1_18 : Rule :=
  ⟨"需要改变工程建设施工方案的", "应当报经原批准机关同意", .duty⟩
theorem rule_77c69c4c8cf1_18 (e : Evidence) :
    applyRule check_77c69c4c8cf1_18 e = result check_77c69c4c8cf1_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77c69c4c8cf1_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77c69c4c8cf1_18.response = .yes :=
  triggered_iff check_77c69c4c8cf1_18 e
example : tests check_77c69c4c8cf1_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律法规的有关规定。
完整前件与适用依据分支
-/
def check_dd80a416f643_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律法规的有关规定", .referral⟩
theorem rule_dd80a416f643_3 (e : Evidence) :
    applyRule check_dd80a416f643_3 e = result check_dd80a416f643_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd80a416f643_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd80a416f643_3.response = .yes :=
  triggered_iff check_dd80a416f643_3 e
example : tests check_dd80a416f643_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第十七条（节选）　属于国家级、省级代表性传承人的，由自治州、县（市）人民政府文化和旅游主管部门逐级上报，提出重新认定该项目代表性传承人的建议。
完整前件与指定办理分支
-/
def check_dd80a416f643_17 : Rule :=
  ⟨"属于国家级、省级代表性传承人的", "由自治州、县（市）人民政府文化和旅游主管部门逐级上报，提出重新认定该项目代表性传承人的建议", .assignment⟩
theorem rule_dd80a416f643_17 (e : Evidence) :
    applyRule check_dd80a416f643_17 e = result check_dd80a416f643_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd80a416f643_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd80a416f643_17.response = .yes :=
  triggered_iff check_dd80a416f643_17 e
example : tests check_dd80a416f643_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
