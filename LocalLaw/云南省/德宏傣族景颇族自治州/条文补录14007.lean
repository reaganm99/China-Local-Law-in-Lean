import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十六条（节选）　绿化新增的林地需划入生态公益林的，由自治州、县（市）林业和草原部门会同财政部门提出区划界定，报同级人民政府批准公布后实施。
完整前件与指定办理分支
-/
def check_86d9aa2f4eb2_16 : Rule :=
  ⟨"绿化新增的林地需划入生态公益林的", "由自治州、县（市）林业和草原部门会同财政部门提出区划界定，报同级人民政府批准公布后实施", .assignment⟩
theorem rule_86d9aa2f4eb2_16 (e : Evidence) :
    applyRule check_86d9aa2f4eb2_16 e = result check_86d9aa2f4eb2_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86d9aa2f4eb2_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86d9aa2f4eb2_16.response = .yes :=
  triggered_iff check_86d9aa2f4eb2_16 e
example : tests check_86d9aa2f4eb2_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第九条（节选）　委托他人办理的，应当提供委托书和被委托人身份证明。
完整前件与应办分支
-/
def check_a0f84fdbd3e2_9 : Rule :=
  ⟨"委托他人办理的", "应当提供委托书和被委托人身份证明", .duty⟩
theorem rule_a0f84fdbd3e2_9 (e : Evidence) :
    applyRule check_a0f84fdbd3e2_9 e = result check_a0f84fdbd3e2_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0f84fdbd3e2_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0f84fdbd3e2_9.response = .yes :=
  triggered_iff check_a0f84fdbd3e2_9 e
example : tests check_a0f84fdbd3e2_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十八条（节选）　一般管理区内饲养烈性犬、大型犬的，应当采取安全措施，进行拴养、圈养。
完整前件与应办分支
-/
def check_a0f84fdbd3e2_18 : Rule :=
  ⟨"一般管理区内饲养烈性犬、大型犬的", "应当采取安全措施，进行拴养、圈养", .duty⟩
theorem rule_a0f84fdbd3e2_18 (e : Evidence) :
    applyRule check_a0f84fdbd3e2_18 e = result check_a0f84fdbd3e2_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0f84fdbd3e2_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0f84fdbd3e2_18.response = .yes :=
  triggered_iff check_a0f84fdbd3e2_18 e
example : tests check_a0f84fdbd3e2_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第二十三条（节选）　对违反本条例规定的行为，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_a0f84fdbd3e2_23 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_a0f84fdbd3e2_23 (e : Evidence) :
    applyRule check_a0f84fdbd3e2_23 e = result check_a0f84fdbd3e2_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0f84fdbd3e2_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0f84fdbd3e2_23.response = .yes :=
  triggered_iff check_a0f84fdbd3e2_23 e
example : tests check_a0f84fdbd3e2_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第二十二条（节选）　符合文化产业发展优惠政策的，可以享受相关扶持资金。
完整前件与可选分支
-/
def check_1e943acc02a0_22 : Rule :=
  ⟨"符合文化产业发展优惠政策的", "可以享受相关扶持资金", .option⟩
theorem rule_1e943acc02a0_22 (e : Evidence) :
    applyRule check_1e943acc02a0_22 e = result check_1e943acc02a0_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e943acc02a0_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e943acc02a0_22.response = .yes :=
  triggered_iff check_1e943acc02a0_22 e
example : tests check_1e943acc02a0_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十五条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_1e943acc02a0_35 : Rule :=
  ⟨"违反本条例规定，法律法规已有规定的", "从其规定", .referral⟩
theorem rule_1e943acc02a0_35 (e : Evidence) :
    applyRule check_1e943acc02a0_35 e = result check_1e943acc02a0_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e943acc02a0_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e943acc02a0_35.response = .yes :=
  triggered_iff check_1e943acc02a0_35 e
example : tests check_1e943acc02a0_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
