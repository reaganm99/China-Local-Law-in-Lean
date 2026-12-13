import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十五条（节选）　委托不具有相应资质等级的单位编制城乡规划的，依法由上级人民政府责令改正，通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_4bcc27febdad_75 : Rule :=
  ⟨"委托不具有相应资质等级的单位编制城乡规划的", "依法由上级人民政府责令改正，通报批评", .assignment⟩
theorem rule_4bcc27febdad_75 (e : Evidence) :
    applyRule check_4bcc27febdad_75 e = result check_4bcc27febdad_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4bcc27febdad_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4bcc27febdad_75.response = .yes :=
  triggered_iff check_4bcc27febdad_75 e
example : tests check_4bcc27febdad_75 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十二条（节选）　依据城市更新专项规划、片区策划需要对城市更新区域的国土空间详细规划进行修改和优化的，按照法定程序和相关要求，采取技术修正、优化调整等方式修改，并纳入国土空间规划“一张图”实施监督管理。
分句明示条件·完整前件与适用依据分支
-/
def check_ece0151f5db6_12 : Rule :=
  ⟨"依据城市更新专项规划、片区策划需要对城市更新区域的国土空间详细规划进行修改和优化的", "按照法定程序和相关要求，采取技术修正、优化调整等方式修改，并纳入国土空间规划“一张图”实施监督管理", .referral⟩
theorem rule_ece0151f5db6_12 (e : Evidence) :
    applyRule check_ece0151f5db6_12 e = result check_ece0151f5db6_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ece0151f5db6_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ece0151f5db6_12.response = .yes :=
  triggered_iff check_ece0151f5db6_12 e
example : tests check_ece0151f5db6_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二十五条（节选）　孕期妇女经县级以上医疗保健机构证明有习惯性流产史、严重的妊娠合并症、妊娠并发症等可能影响其健康或者胎儿正常发育的，本人提出申请，用人单位应当批准其休假。
分句明示条件·完整前件与应办分支
-/
def check_a0e9d924ed5c_25 : Rule :=
  ⟨"孕期妇女经县级以上医疗保健机构证明有习惯性流产史、严重的妊娠合并症、妊娠并发症等可能影响其健康或者胎儿正常发育的", "本人提出申请，用人单位应当批准其休假", .duty⟩
theorem rule_a0e9d924ed5c_25 (e : Evidence) :
    applyRule check_a0e9d924ed5c_25 e = result check_a0e9d924ed5c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0e9d924ed5c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0e9d924ed5c_25.response = .yes :=
  triggered_iff check_a0e9d924ed5c_25 e
example : tests check_a0e9d924ed5c_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第四十三条（节选）　男方不履行协助登记义务的，女方可以凭人民法院的生效法律文书申请人民法院强制执行。
分句明示条件·完整前件与可选分支
-/
def check_a0e9d924ed5c_43 : Rule :=
  ⟨"男方不履行协助登记义务的", "女方可以凭人民法院的生效法律文书申请人民法院强制执行", .option⟩
theorem rule_a0e9d924ed5c_43 (e : Evidence) :
    applyRule check_a0e9d924ed5c_43 e = result check_a0e9d924ed5c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0e9d924ed5c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0e9d924ed5c_43.response = .yes :=
  triggered_iff check_a0e9d924ed5c_43 e
example : tests check_a0e9d924ed5c_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第二十二条（节选）　不具备成立业主大会条件，或者具备成立业主大会条件但未成立业主大会、业主大会成立后未能选举产生业主委员会的住宅小区，经物业项目所在地苏木乡镇人民政府、街道办事处指导后仍不能成立业主大会和选举产生业主委员会的，苏木乡镇人民政府、街道办事处应当组织嘎查村民委员会、居民委员会、业主组建物业管理委员会，依法临时履行业主大会、业主委员会职责，推动符合条件的住宅小区成立业主大会，选举产生业主委员会。
分句明示条件·完整前件与应办分支
-/
def check_e2279b50fbf3_22 : Rule :=
  ⟨"不具备成立业主大会条件，或者具备成立业主大会条件但未成立业主大会、业主大会成立后未能选举产生业主委员会的住宅小区，经物业项目所在地苏木乡镇人民政府、街道办事处指导后仍不能成立业主大会和选举产生业主委员会的", "苏木乡镇人民政府、街道办事处应当组织嘎查村民委员会、居民委员会、业主组建物业管理委员会，依法临时履行业主大会、业主委员会职责，推动符合条件的住宅小区成立业主大会，选举产生业主委员会", .duty⟩
theorem rule_e2279b50fbf3_22 (e : Evidence) :
    applyRule check_e2279b50fbf3_22 e = result check_e2279b50fbf3_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2279b50fbf3_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2279b50fbf3_22.response = .yes :=
  triggered_iff check_e2279b50fbf3_22 e
example : tests check_e2279b50fbf3_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
