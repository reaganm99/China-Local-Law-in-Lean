import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十一条（节选）　县级以上人民政府有关部门需要对淘汰企业、关停企业或者环境违法企业实施停电的，应当书面通知供电企业，明确停电、复电时间并附相关法律文书。
完整前件与应办分支
-/
def check_ceb74e470c72_31 : Rule :=
  ⟨"县级以上人民政府有关部门需要对淘汰企业、关停企业或者环境违法企业实施停电的", "应当书面通知供电企业，明确停电、复电时间并附相关法律文书", .duty⟩
theorem rule_ceb74e470c72_31 (e : Evidence) :
    applyRule check_ceb74e470c72_31 e = result check_ceb74e470c72_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ceb74e470c72_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ceb74e470c72_31.response = .yes :=
  triggered_iff check_ceb74e470c72_31 e
example : tests check_ceb74e470c72_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第三十三条（节选）　养老机构暂停或者终止养老服务的，应当于暂停或者终止服务六十日前向所在地民政部门提交收住老年人的安置方案。
完整前件与应办分支
-/
def check_cc23b9ca1c1b_33 : Rule :=
  ⟨"养老机构暂停或者终止养老服务的", "应当于暂停或者终止服务六十日前向所在地民政部门提交收住老年人的安置方案", .duty⟩
theorem rule_cc23b9ca1c1b_33 (e : Evidence) :
    applyRule check_cc23b9ca1c1b_33 e = result check_cc23b9ca1c1b_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc23b9ca1c1b_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc23b9ca1c1b_33.response = .yes :=
  triggered_iff check_cc23b9ca1c1b_33 e
example : tests check_cc23b9ca1c1b_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十八条（节选）　广播电台、电视台播放虚假广告造成严重后果的，应当依法承担连带责任。
完整前件与应办分支
-/
def check_f2d1f22e0c42_38 : Rule :=
  ⟨"广播电台、电视台播放虚假广告造成严重后果的", "应当依法承担连带责任", .duty⟩
theorem rule_f2d1f22e0c42_38 (e : Evidence) :
    applyRule check_f2d1f22e0c42_38 e = result check_f2d1f22e0c42_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f2d1f22e0c42_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f2d1f22e0c42_38.response = .yes :=
  triggered_iff check_f2d1f22e0c42_38 e
example : tests check_f2d1f22e0c42_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
