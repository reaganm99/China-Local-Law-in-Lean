import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十五条（节选）　企业有劳务派遣用工形式的，职工方协商代表应当听取被派遣劳动者的意见。
完整前件与应办分支
-/
def check_89b834292f78_15 : Rule :=
  ⟨"企业有劳务派遣用工形式的", "职工方协商代表应当听取被派遣劳动者的意见", .duty⟩
theorem rule_89b834292f78_15 (e : Evidence) :
    applyRule check_89b834292f78_15 e = result check_89b834292f78_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89b834292f78_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89b834292f78_15.response = .yes :=
  triggered_iff check_89b834292f78_15 e
example : tests check_89b834292f78_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十三条（节选）　企业尚未建立工会的，职工方可以在上一级工会的组织、指导下提出工资集体协商要约。
完整前件与可选分支
-/
def check_89b834292f78_23 : Rule :=
  ⟨"企业尚未建立工会的", "职工方可以在上一级工会的组织、指导下提出工资集体协商要约", .option⟩
theorem rule_89b834292f78_23 (e : Evidence) :
    applyRule check_89b834292f78_23 e = result check_89b834292f78_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89b834292f78_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89b834292f78_23.response = .yes :=
  triggered_iff check_89b834292f78_23 e
example : tests check_89b834292f78_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十七条（节选）　人民检察院、人民法院在办理未成年人案件中，发现有关单位不履行、怠于履行或者违法履行家庭教育指导、服务和促进等职责的，可以就有关问题提出司法建议。
完整前件与可选分支
-/
def check_1a7c0d9fe3ff_27 : Rule :=
  ⟨"人民检察院、人民法院在办理未成年人案件中，发现有关单位不履行、怠于履行或者违法履行家庭教育指导、服务和促进等职责的", "可以就有关问题提出司法建议", .option⟩
theorem rule_1a7c0d9fe3ff_27 (e : Evidence) :
    applyRule check_1a7c0d9fe3ff_27 e = result check_1a7c0d9fe3ff_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a7c0d9fe3ff_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a7c0d9fe3ff_27.response = .yes :=
  triggered_iff check_1a7c0d9fe3ff_27 e
example : tests check_1a7c0d9fe3ff_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十八条（节选）　负责受理、审查、批准法律援助申请的工作人员是法律援助事项的申请人、申请人的近亲属或者与所申请法律援助事项有直接利害关系的，应当回避。
完整前件与应办分支
-/
def check_750fb3fb3356_18 : Rule :=
  ⟨"负责受理、审查、批准法律援助申请的工作人员是法律援助事项的申请人、申请人的近亲属或者与所申请法律援助事项有直接利害关系的", "应当回避", .duty⟩
theorem rule_750fb3fb3356_18 (e : Evidence) :
    applyRule check_750fb3fb3356_18 e = result check_750fb3fb3356_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_750fb3fb3356_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_750fb3fb3356_18.response = .yes :=
  triggered_iff check_750fb3fb3356_18 e
example : tests check_750fb3fb3356_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
