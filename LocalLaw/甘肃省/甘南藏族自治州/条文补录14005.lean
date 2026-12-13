import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第三十二条（节选）　公共文化设施开放收取费用的，应当每月定期向中小学生、老年人免费开放。
完整前件与应办分支
-/
def check_0d34c929c5ad_32 : Rule :=
  ⟨"公共文化设施开放收取费用的", "应当每月定期向中小学生、老年人免费开放", .duty⟩
theorem rule_0d34c929c5ad_32 (e : Evidence) :
    applyRule check_0d34c929c5ad_32 e = result check_0d34c929c5ad_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d34c929c5ad_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d34c929c5ad_32.response = .yes :=
  triggered_iff check_0d34c929c5ad_32 e
example : tests check_0d34c929c5ad_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第二条（节选）　法律、法规对面山区域绿化及其监督管理另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_7ff6ed31e8b0_2 : Rule :=
  ⟨"法律、法规对面山区域绿化及其监督管理另有规定的", "从其规定", .referral⟩
theorem rule_7ff6ed31e8b0_2 (e : Evidence) :
    applyRule check_7ff6ed31e8b0_2 e = result check_7ff6ed31e8b0_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ff6ed31e8b0_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ff6ed31e8b0_2.response = .yes :=
  triggered_iff check_7ff6ed31e8b0_2 e
example : tests check_7ff6ed31e8b0_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十七条（节选）　居民热用户室内温度低于二十摄氏度的，供热单位应当按照比例退费。
完整前件与应办分支
-/
def check_8b75c0677101_17 : Rule :=
  ⟨"居民热用户室内温度低于二十摄氏度的", "供热单位应当按照比例退费", .duty⟩
theorem rule_8b75c0677101_17 (e : Evidence) :
    applyRule check_8b75c0677101_17 e = result check_8b75c0677101_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b75c0677101_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b75c0677101_17.response = .yes :=
  triggered_iff check_8b75c0677101_17 e
example : tests check_8b75c0677101_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十七条（节选）　不符合排污口设置技术规范和标准的，应当在自治州人民政府生态环境主管部门规定的期限内完成整改。
完整前件与应办分支
-/
def check_276f5d20afaa_37 : Rule :=
  ⟨"不符合排污口设置技术规范和标准的", "应当在自治州人民政府生态环境主管部门规定的期限内完成整改", .duty⟩
theorem rule_276f5d20afaa_37 (e : Evidence) :
    applyRule check_276f5d20afaa_37 e = result check_276f5d20afaa_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_276f5d20afaa_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_276f5d20afaa_37.response = .yes :=
  triggered_iff check_276f5d20afaa_37 e
example : tests check_276f5d20afaa_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第九条（节选）　草原使用者、承包经营者对县（市）人民政府草原行政主管部门核定的载畜量有异议的，可以自公布之日起三十日内向县（市）人民政府申请复核。
完整前件与可选分支
-/
def check_5d437548f3d9_9 : Rule :=
  ⟨"草原使用者、承包经营者对县（市）人民政府草原行政主管部门核定的载畜量有异议的", "可以自公布之日起三十日内向县（市）人民政府申请复核", .option⟩
theorem rule_5d437548f3d9_9 (e : Evidence) :
    applyRule check_5d437548f3d9_9 e = result check_5d437548f3d9_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d437548f3d9_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d437548f3d9_9.response = .yes :=
  triggered_iff check_5d437548f3d9_9 e
example : tests check_5d437548f3d9_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
