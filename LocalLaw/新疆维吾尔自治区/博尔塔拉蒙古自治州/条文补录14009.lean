import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十条（节选）　主任会议决定不提请常务委员会审议的，应当向常务委员会会议报告，或者向提案人作出说明。
完整前件与应办分支
-/
def check_f49b044c4245_20 : Rule :=
  ⟨"主任会议决定不提请常务委员会审议的", "应当向常务委员会会议报告，或者向提案人作出说明", .duty⟩
theorem rule_f49b044c4245_20 (e : Evidence) :
    applyRule check_f49b044c4245_20 e = result check_f49b044c4245_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f49b044c4245_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f49b044c4245_20.response = .yes :=
  triggered_iff check_f49b044c4245_20 e
example : tests check_f49b044c4245_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十六条（节选）　交付表决的议案，有修正案的，应当先表决修正案。
完整前件与应办分支
-/
def check_f49b044c4245_46 : Rule :=
  ⟨"交付表决的议案，有修正案的", "应当先表决修正案", .duty⟩
theorem rule_f49b044c4245_46 (e : Evidence) :
    applyRule check_f49b044c4245_46 e = result check_f49b044c4245_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f49b044c4245_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f49b044c4245_46.response = .yes :=
  triggered_iff check_f49b044c4245_46 e
example : tests check_f49b044c4245_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十四条（节选）　在博河流域内违反规划从事生产、建设等活动造成水域使用功能降低、地下水超采、地面沉降、水体污染的，应当依法承担治理责任。
完整前件与应办分支
-/
def check_eb6ce32262eb_24 : Rule :=
  ⟨"在博河流域内违反规划从事生产、建设等活动造成水域使用功能降低、地下水超采、地面沉降、水体污染的", "应当依法承担治理责任", .duty⟩
theorem rule_eb6ce32262eb_24 (e : Evidence) :
    applyRule check_eb6ce32262eb_24 e = result check_eb6ce32262eb_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb6ce32262eb_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb6ce32262eb_24.response = .yes :=
  triggered_iff check_eb6ce32262eb_24 e
example : tests check_eb6ce32262eb_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二条（节选）　法律、法规对特殊地域旅游另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_326fc78b2464_2 : Rule :=
  ⟨"法律、法规对特殊地域旅游另有规定的", "从其规定", .referral⟩
theorem rule_326fc78b2464_2 (e : Evidence) :
    applyRule check_326fc78b2464_2 e = result check_326fc78b2464_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_326fc78b2464_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_326fc78b2464_2.response = .yes :=
  triggered_iff check_326fc78b2464_2 e
example : tests check_326fc78b2464_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三条（节选）　法律法规对自然资源保护、利用、管理和文物保护另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3f5eb158991d_3 : Rule :=
  ⟨"法律法规对自然资源保护、利用、管理和文物保护另有规定的", "从其规定", .referral⟩
theorem rule_3f5eb158991d_3 (e : Evidence) :
    applyRule check_3f5eb158991d_3 e = result check_3f5eb158991d_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f5eb158991d_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f5eb158991d_3.response = .yes :=
  triggered_iff check_3f5eb158991d_3 e
example : tests check_3f5eb158991d_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
