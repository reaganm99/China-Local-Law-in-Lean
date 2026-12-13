import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十三条（节选）　业主对公示内容有异议的，物业服务人应当及时解答。
完整前件与应办分支
-/
def check_d2c63f5fc350_63 : Rule :=
  ⟨"业主对公示内容有异议的", "物业服务人应当及时解答", .duty⟩
theorem rule_d2c63f5fc350_63 (e : Evidence) :
    applyRule check_d2c63f5fc350_63 e = result check_d2c63f5fc350_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_63.response = .yes :=
  triggered_iff check_d2c63f5fc350_63 e
example : tests check_d2c63f5fc350_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十五条（节选）　确需将住宅、车位、车库等改变为经营性用房或者经营场所的，应当经有利害关系的业主一致同意，并依法办理相关手续。
完整前件与应办分支
-/
def check_d2c63f5fc350_75 : Rule :=
  ⟨"确需将住宅、车位、车库等改变为经营性用房或者经营场所的", "应当经有利害关系的业主一致同意，并依法办理相关手续", .duty⟩
theorem rule_d2c63f5fc350_75 (e : Evidence) :
    applyRule check_d2c63f5fc350_75 e = result check_d2c63f5fc350_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_75.response = .yes :=
  triggered_iff check_d2c63f5fc350_75 e
example : tests check_d2c63f5fc350_75 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零六条（节选）　业主委员会作出的决定违反法律、法规规定或者业主大会决定，给业主、物业使用人、物业服务人造成损害的，由签字同意该决定的业主委员会委员承担民事责任。
完整前件与指定办理分支
-/
def check_d2c63f5fc350_106 : Rule :=
  ⟨"业主委员会作出的决定违反法律、法规规定或者业主大会决定，给业主、物业使用人、物业服务人造成损害的", "由签字同意该决定的业主委员会委员承担民事责任", .assignment⟩
theorem rule_d2c63f5fc350_106 (e : Evidence) :
    applyRule check_d2c63f5fc350_106 e = result check_d2c63f5fc350_106.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_106.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_106.response = .yes :=
  triggered_iff check_d2c63f5fc350_106 e
example : tests check_d2c63f5fc350_106 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十四条（节选）　不符合排污口和采样平台设置技术规范和标准的，应当在县级以上人民政府生态环境主管部门规定的期限内完成整改。
完整前件与应办分支
-/
def check_bb557d6e4999_44 : Rule :=
  ⟨"不符合排污口和采样平台设置技术规范和标准的", "应当在县级以上人民政府生态环境主管部门规定的期限内完成整改", .duty⟩
theorem rule_bb557d6e4999_44 (e : Evidence) :
    applyRule check_bb557d6e4999_44 e = result check_bb557d6e4999_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb557d6e4999_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb557d6e4999_44.response = .yes :=
  triggered_iff check_bb557d6e4999_44 e
example : tests check_bb557d6e4999_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十五条（节选）　已建成的电信设施不符合协调性要求的，应当逐步进行改造。
完整前件与应办分支
-/
def check_26eca55bd551_15 : Rule :=
  ⟨"已建成的电信设施不符合协调性要求的", "应当逐步进行改造", .duty⟩
theorem rule_26eca55bd551_15 (e : Evidence) :
    applyRule check_26eca55bd551_15 e = result check_26eca55bd551_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_26eca55bd551_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_26eca55bd551_15.response = .yes :=
  triggered_iff check_26eca55bd551_15 e
example : tests check_26eca55bd551_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第十八条（节选）　在国有土地上建设通信机房、基站、管道、杆（塔）等电信设施的，应当依法办理相关用地手续。
完整前件与应办分支
-/
def check_26eca55bd551_18 : Rule :=
  ⟨"在国有土地上建设通信机房、基站、管道、杆（塔）等电信设施的", "应当依法办理相关用地手续", .duty⟩
theorem rule_26eca55bd551_18 (e : Evidence) :
    applyRule check_26eca55bd551_18 e = result check_26eca55bd551_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_26eca55bd551_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_26eca55bd551_18.response = .yes :=
  triggered_iff check_26eca55bd551_18 e
example : tests check_26eca55bd551_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十九条（节选）　使用管理单位发生变更的，新的使用管理单位应当自变更之日起三十日内到原使用登记机关办理变更手续。
完整前件与应办分支
-/
def check_aa9480b84d91_19 : Rule :=
  ⟨"使用管理单位发生变更的", "新的使用管理单位应当自变更之日起三十日内到原使用登记机关办理变更手续", .duty⟩
theorem rule_aa9480b84d91_19 (e : Evidence) :
    applyRule check_aa9480b84d91_19 e = result check_aa9480b84d91_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa9480b84d91_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa9480b84d91_19.response = .yes :=
  triggered_iff check_aa9480b84d91_19 e
example : tests check_aa9480b84d91_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十三条（节选）　探矿权人不具有地质勘查资格的，应当委托具有地质勘查资格的单位进行地质勘查。
完整前件与应办分支
-/
def check_965f39e06827_13 : Rule :=
  ⟨"探矿权人不具有地质勘查资格的", "应当委托具有地质勘查资格的单位进行地质勘查", .duty⟩
theorem rule_965f39e06827_13 (e : Evidence) :
    applyRule check_965f39e06827_13 e = result check_965f39e06827_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_965f39e06827_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_965f39e06827_13.response = .yes :=
  triggered_iff check_965f39e06827_13 e
example : tests check_965f39e06827_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第十四条（节选）　探矿权人在预查、普查、详查、勘探阶段需要延长勘查工作时间的，应当在法定有效期届满的30日前申请延续登记。
完整前件与应办分支
-/
def check_965f39e06827_14 : Rule :=
  ⟨"探矿权人在预查、普查、详查、勘探阶段需要延长勘查工作时间的", "应当在法定有效期届满的30日前申请延续登记", .duty⟩
theorem rule_965f39e06827_14 (e : Evidence) :
    applyRule check_965f39e06827_14 e = result check_965f39e06827_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_965f39e06827_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_965f39e06827_14.response = .yes :=
  triggered_iff check_965f39e06827_14 e
example : tests check_965f39e06827_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十条（节选）　矿区范围跨县级以上行政区域的，由所涉及行政区域的共同上一级地质矿产主管部门审批登记，颁发采矿许可证。
完整前件与指定办理分支
-/
def check_965f39e06827_20 : Rule :=
  ⟨"矿区范围跨县级以上行政区域的", "由所涉及行政区域的共同上一级地质矿产主管部门审批登记，颁发采矿许可证", .assignment⟩
theorem rule_965f39e06827_20 (e : Evidence) :
    applyRule check_965f39e06827_20 e = result check_965f39e06827_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_965f39e06827_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_965f39e06827_20.response = .yes :=
  triggered_iff check_965f39e06827_20 e
example : tests check_965f39e06827_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十二条（节选）　法律规定需要有关主管部门提出审批意见的，采矿权申请人应当提交有关批准文件。
完整前件与应办分支
-/
def check_965f39e06827_22 : Rule :=
  ⟨"法律规定需要有关主管部门提出审批意见的", "采矿权申请人应当提交有关批准文件", .duty⟩
theorem rule_965f39e06827_22 (e : Evidence) :
    applyRule check_965f39e06827_22 e = result check_965f39e06827_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_965f39e06827_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_965f39e06827_22.response = .yes :=
  triggered_iff check_965f39e06827_22 e
example : tests check_965f39e06827_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十三条（节选）　转让地方人民政府财政出资勘查所形成的探矿权、采矿权的，必须进行评估，缴纳经评估的探矿权价款、采矿权价款。
完整前件与应办分支
-/
def check_965f39e06827_33 : Rule :=
  ⟨"转让地方人民政府财政出资勘查所形成的探矿权、采矿权的", "必须进行评估，缴纳经评估的探矿权价款、采矿权价款", .duty⟩
theorem rule_965f39e06827_33 (e : Evidence) :
    applyRule check_965f39e06827_33 e = result check_965f39e06827_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_965f39e06827_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_965f39e06827_33.response = .yes :=
  triggered_iff check_965f39e06827_33 e
example : tests check_965f39e06827_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第九条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_65ff37285e87_9 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_65ff37285e87_9 (e : Evidence) :
    applyRule check_65ff37285e87_9 e = result check_65ff37285e87_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65ff37285e87_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65ff37285e87_9.response = .yes :=
  triggered_iff check_65ff37285e87_9 e
example : tests check_65ff37285e87_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二条（节选）　法律、行政法规对征信、企业信息公示等另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c7b050c547da_2 : Rule :=
  ⟨"法律、行政法规对征信、企业信息公示等另有规定的", "从其规定", .referral⟩
theorem rule_c7b050c547da_2 (e : Evidence) :
    applyRule check_c7b050c547da_2 e = result check_c7b050c547da_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7b050c547da_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7b050c547da_2.response = .yes :=
  triggered_iff check_c7b050c547da_2 e
example : tests check_c7b050c547da_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十九条（节选）　在执行全国公共信用信息基础目录的同时，地方性法规对公共信用信息纳入范围有补充规定的，自治区、设区的市人民政府发展改革部门会同有关部门可以编制适用于本地的公共信用信息补充目录，并根据全国公共信用信息基础目录更新情况和工作需要适时更新。
完整前件与可选分支
-/
def check_c7b050c547da_19 : Rule :=
  ⟨"在执行全国公共信用信息基础目录的同时，地方性法规对公共信用信息纳入范围有补充规定的", "自治区、设区的市人民政府发展改革部门会同有关部门可以编制适用于本地的公共信用信息补充目录，并根据全国公共信用信息基础目录更新情况和工作需要适时更新", .option⟩
theorem rule_c7b050c547da_19 (e : Evidence) :
    applyRule check_c7b050c547da_19 e = result check_c7b050c547da_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7b050c547da_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7b050c547da_19.response = .yes :=
  triggered_iff check_c7b050c547da_19 e
example : tests check_c7b050c547da_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十三条（节选）　信用主体被认定为失信主体的，其失信信息应当依法记入信用记录。
完整前件与应办分支
-/
def check_c7b050c547da_43 : Rule :=
  ⟨"信用主体被认定为失信主体的", "其失信信息应当依法记入信用记录", .duty⟩
theorem rule_c7b050c547da_43 (e : Evidence) :
    applyRule check_c7b050c547da_43 e = result check_c7b050c547da_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7b050c547da_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7b050c547da_43.response = .yes :=
  triggered_iff check_c7b050c547da_43 e
example : tests check_c7b050c547da_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十七条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c7b050c547da_57 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_c7b050c547da_57 (e : Evidence) :
    applyRule check_c7b050c547da_57 e = result check_c7b050c547da_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7b050c547da_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7b050c547da_57.response = .yes :=
  triggered_iff check_c7b050c547da_57 e
example : tests check_c7b050c547da_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十六条（节选）　因建设需要拆迁的，应当按规定给予补偿和安置。
完整前件与应办分支
-/
def check_7a9b32ae00ee_16 : Rule :=
  ⟨"因建设需要拆迁的", "应当按规定给予补偿和安置", .duty⟩
theorem rule_7a9b32ae00ee_16 (e : Evidence) :
    applyRule check_7a9b32ae00ee_16 e = result check_7a9b32ae00ee_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a9b32ae00ee_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a9b32ae00ee_16.response = .yes :=
  triggered_iff check_7a9b32ae00ee_16 e
example : tests check_7a9b32ae00ee_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十九条（节选）　创新产品尚待研究开发的，政府应当优先采用竞争性方式确定企业、科学技术研究开发机构或者高等院校等进行研究开发，并在产品研发合格后按照约定予以采购。
完整前件与应办分支
-/
def check_54b7a84fb807_79 : Rule :=
  ⟨"创新产品尚待研究开发的", "政府应当优先采用竞争性方式确定企业、科学技术研究开发机构或者高等院校等进行研究开发，并在产品研发合格后按照约定予以采购", .duty⟩
theorem rule_54b7a84fb807_79 (e : Evidence) :
    applyRule check_54b7a84fb807_79 e = result check_54b7a84fb807_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54b7a84fb807_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54b7a84fb807_79.response = .yes :=
  triggered_iff check_54b7a84fb807_79 e
example : tests check_54b7a84fb807_79 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十九条（节选）　对享受税收优惠的对象，因条件变化已不符合税收优惠规定的，县级以上人民政府有关部门应当及时告知主管税务机关。
完整前件与应办分支
-/
def check_7fee84fa050b_19 : Rule :=
  ⟨"对享受税收优惠的对象，因条件变化已不符合税收优惠规定的", "县级以上人民政府有关部门应当及时告知主管税务机关", .duty⟩
theorem rule_7fee84fa050b_19 (e : Evidence) :
    applyRule check_7fee84fa050b_19 e = result check_7fee84fa050b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fee84fa050b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fee84fa050b_19.response = .yes :=
  triggered_iff check_7fee84fa050b_19 e
example : tests check_7fee84fa050b_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十三条（节选）　个人转让股权的，应当依法办理纳税申报。
完整前件与应办分支
-/
def check_7fee84fa050b_23 : Rule :=
  ⟨"个人转让股权的", "应当依法办理纳税申报", .duty⟩
theorem rule_7fee84fa050b_23 (e : Evidence) :
    applyRule check_7fee84fa050b_23 e = result check_7fee84fa050b_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fee84fa050b_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fee84fa050b_23.response = .yes :=
  triggered_iff check_7fee84fa050b_23 e
example : tests check_7fee84fa050b_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二条（节选）　法律、行政法规对红色资源中涉及的英雄烈士保护、文物保护、历史文化街区和历史建筑保护以及档案管理等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_0e52eec342f2_2 : Rule :=
  ⟨"法律、行政法规对红色资源中涉及的英雄烈士保护、文物保护、历史文化街区和历史建筑保护以及档案管理等有规定的", "从其规定", .referral⟩
theorem rule_0e52eec342f2_2 (e : Evidence) :
    applyRule check_0e52eec342f2_2 e = result check_0e52eec342f2_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e52eec342f2_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e52eec342f2_2.response = .yes :=
  triggered_iff check_0e52eec342f2_2 e
example : tests check_0e52eec342f2_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十二条（节选）　因水资源变化造成滞航、堵航的，自治区人民政府应当及时组织协调有关部门调配水资源，改善通航条件。
完整前件与应办分支
-/
def check_d04208e346a6_32 : Rule :=
  ⟨"因水资源变化造成滞航、堵航的", "自治区人民政府应当及时组织协调有关部门调配水资源，改善通航条件", .duty⟩
theorem rule_d04208e346a6_32 (e : Evidence) :
    applyRule check_d04208e346a6_32 e = result check_d04208e346a6_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d04208e346a6_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d04208e346a6_32.response = .yes :=
  triggered_iff check_d04208e346a6_32 e
example : tests check_d04208e346a6_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第七条（节选）　出版的作品侵犯他人著作权的，合同当事人应当根据自己的过错，承担相应的责任。
完整前件与应办分支
-/
def check_efda952372af_7 : Rule :=
  ⟨"出版的作品侵犯他人著作权的", "合同当事人应当根据自己的过错，承担相应的责任", .duty⟩
theorem rule_efda952372af_7 (e : Evidence) :
    applyRule check_efda952372af_7 e = result check_efda952372af_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efda952372af_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efda952372af_7.response = .yes :=
  triggered_iff check_efda952372af_7 e
example : tests check_efda952372af_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十二条（节选）　著作权归属产生争议的，当事人可以向自治区人民政府著作权行政管理部门申请对作品作出鉴定。
完整前件与可选分支
-/
def check_efda952372af_12 : Rule :=
  ⟨"著作权归属产生争议的", "当事人可以向自治区人民政府著作权行政管理部门申请对作品作出鉴定", .option⟩
theorem rule_efda952372af_12 (e : Evidence) :
    applyRule check_efda952372af_12 e = result check_efda952372af_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efda952372af_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efda952372af_12.response = .yes :=
  triggered_iff check_efda952372af_12 e
example : tests check_efda952372af_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十四条（节选）　证据需要保全的，按国家有关规定执行。
完整前件与适用依据分支
-/
def check_efda952372af_24 : Rule :=
  ⟨"证据需要保全的", "按国家有关规定执行", .referral⟩
theorem rule_efda952372af_24 (e : Evidence) :
    applyRule check_efda952372af_24 e = result check_efda952372af_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efda952372af_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efda952372af_24.response = .yes :=
  triggered_iff check_efda952372af_24 e
example : tests check_efda952372af_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十五条（节选）　对没有公示的收费项目，或者没有按公示的内容进行收费，以及没有使用规定的票据收费的，任何单位和个人均有权拒绝交费。
完整前件与行权分支
-/
def check_78251c3ff5b0_15 : Rule :=
  ⟨"对没有公示的收费项目，或者没有按公示的内容进行收费，以及没有使用规定的票据收费的", "任何单位和个人均有权拒绝交费", .right⟩
theorem rule_78251c3ff5b0_15 (e : Evidence) :
    applyRule check_78251c3ff5b0_15 e = result check_78251c3ff5b0_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78251c3ff5b0_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78251c3ff5b0_15.response = .yes :=
  triggered_iff check_78251c3ff5b0_15 e
example : tests check_78251c3ff5b0_15 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第十三条（节选）　委托方交纳估价费确有困难的，可以酌情减免。
完整前件与可选分支
-/
def check_fb53560c8771_13 : Rule :=
  ⟨"委托方交纳估价费确有困难的", "可以酌情减免", .option⟩
theorem rule_fb53560c8771_13 (e : Evidence) :
    applyRule check_fb53560c8771_13 e = result check_fb53560c8771_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fb53560c8771_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fb53560c8771_13.response = .yes :=
  triggered_iff check_fb53560c8771_13 e
example : tests check_fb53560c8771_13 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十四条（节选）　在临时停车泊位内停车的，不得跨压车位标线。
完整前件与禁止分支
-/
def check_2ae4e0e4396f_34 : Rule :=
  ⟨"在临时停车泊位内停车的", "不得跨压车位标线", .ban⟩
theorem rule_2ae4e0e4396f_34 (e : Evidence) :
    applyRule check_2ae4e0e4396f_34 e = result check_2ae4e0e4396f_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ae4e0e4396f_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ae4e0e4396f_34.response = .yes :=
  triggered_iff check_2ae4e0e4396f_34 e
example : tests check_2ae4e0e4396f_34 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第五条（节选）　从事道路货物运输站场经营、机动车维修经营和机动车驾驶员培训业务的，应当在依法向市场监督管理部门办理有关登记手续后，向所在地县级人民政府交通运输主管部门进行备案。
完整前件与应办分支
-/
def check_80f6237fcd7d_5 : Rule :=
  ⟨"从事道路货物运输站场经营、机动车维修经营和机动车驾驶员培训业务的", "应当在依法向市场监督管理部门办理有关登记手续后，向所在地县级人民政府交通运输主管部门进行备案", .duty⟩
theorem rule_80f6237fcd7d_5 (e : Evidence) :
    applyRule check_80f6237fcd7d_5 e = result check_80f6237fcd7d_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80f6237fcd7d_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80f6237fcd7d_5.response = .yes :=
  triggered_iff check_80f6237fcd7d_5 e
example : tests check_80f6237fcd7d_5 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十七条（节选）　在自治区外注册的货运经营者从事起讫地均在本自治区的货运经营活动的，应当到经营所在地县级以上道路运输管理机构备案，并接受其管理。
完整前件与应办分支
-/
def check_80f6237fcd7d_17 : Rule :=
  ⟨"在自治区外注册的货运经营者从事起讫地均在本自治区的货运经营活动的", "应当到经营所在地县级以上道路运输管理机构备案，并接受其管理", .duty⟩
theorem rule_80f6237fcd7d_17 (e : Evidence) :
    applyRule check_80f6237fcd7d_17 e = result check_80f6237fcd7d_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80f6237fcd7d_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80f6237fcd7d_17.response = .yes :=
  triggered_iff check_80f6237fcd7d_17 e
example : tests check_80f6237fcd7d_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十四条（节选）　因兴建洞穴内游览道路、照明灯光等旅游设施确需采集钟乳石的，采集钟乳石的类型、数量、具体位置应当报自治区自然资源主管部门核准。
完整前件与应办分支
-/
def check_411729dea105_14 : Rule :=
  ⟨"因兴建洞穴内游览道路、照明灯光等旅游设施确需采集钟乳石的", "采集钟乳石的类型、数量、具体位置应当报自治区自然资源主管部门核准", .duty⟩
theorem rule_411729dea105_14 (e : Evidence) :
    applyRule check_411729dea105_14 e = result check_411729dea105_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411729dea105_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411729dea105_14.response = .yes :=
  triggered_iff check_411729dea105_14 e
example : tests check_411729dea105_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十六条（节选）　已发现的钟乳石洞穴，尚未开发进行旅游活动或者未经批准采集钟乳石的，由当地县级以上自然资源主管部门负责封闭洞口，设立地面保护标志。
完整前件与指定办理分支
-/
def check_411729dea105_16 : Rule :=
  ⟨"已发现的钟乳石洞穴，尚未开发进行旅游活动或者未经批准采集钟乳石的", "由当地县级以上自然资源主管部门负责封闭洞口，设立地面保护标志", .assignment⟩
theorem rule_411729dea105_16 (e : Evidence) :
    applyRule check_411729dea105_16 e = result check_411729dea105_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411729dea105_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411729dea105_16.response = .yes :=
  triggered_iff check_411729dea105_16 e
example : tests check_411729dea105_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十八条（节选）　情况紧急危及铁路安全的，铁路运输企业可以先行处置，并及时向林业主管部门报告。
完整前件与可选分支
-/
def check_2defe9659d0d_38 : Rule :=
  ⟨"情况紧急危及铁路安全的", "铁路运输企业可以先行处置，并及时向林业主管部门报告", .option⟩
theorem rule_2defe9659d0d_38 (e : Evidence) :
    applyRule check_2defe9659d0d_38 e = result check_2defe9659d0d_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2defe9659d0d_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2defe9659d0d_38.response = .yes :=
  triggered_iff check_2defe9659d0d_38 e
example : tests check_2defe9659d0d_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十二条（节选）　未经协商擅自施工造成损坏的，后建单位应当依法承担责任。
完整前件与应办分支
-/
def check_2defe9659d0d_42 : Rule :=
  ⟨"未经协商擅自施工造成损坏的", "后建单位应当依法承担责任", .duty⟩
theorem rule_2defe9659d0d_42 (e : Evidence) :
    applyRule check_2defe9659d0d_42 e = result check_2defe9659d0d_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2defe9659d0d_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2defe9659d0d_42.response = .yes :=
  triggered_iff check_2defe9659d0d_42 e
example : tests check_2defe9659d0d_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三条（节选）　非物质文化遗产组成部分的实物和场所属于文物的，适用《中华人民共和国文物保护法》和《广西壮族自治区文物保护条例》的有关规定。
完整前件与适用依据分支
-/
def check_f7666d3403b1_3 : Rule :=
  ⟨"非物质文化遗产组成部分的实物和场所属于文物的", "适用《中华人民共和国文物保护法》和《广西壮族自治区文物保护条例》的有关规定", .referral⟩
theorem rule_f7666d3403b1_3 (e : Evidence) :
    applyRule check_f7666d3403b1_3 e = result check_f7666d3403b1_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7666d3403b1_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7666d3403b1_3.response = .yes :=
  triggered_iff check_f7666d3403b1_3 e
example : tests check_f7666d3403b1_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第二十五条（节选）　非物质文化遗产代表性项目的代表性传承人无正当理由不履行义务的，县级以上人民政府文化主管部门可以取消其代表性传承人资格，重新认定该项目代表性传承人。
完整前件与可选分支
-/
def check_f7666d3403b1_25 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人无正当理由不履行义务的", "县级以上人民政府文化主管部门可以取消其代表性传承人资格，重新认定该项目代表性传承人", .option⟩
theorem rule_f7666d3403b1_25 (e : Evidence) :
    applyRule check_f7666d3403b1_25 e = result check_f7666d3403b1_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7666d3403b1_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7666d3403b1_25.response = .yes :=
  triggered_iff check_f7666d3403b1_25 e
example : tests check_f7666d3403b1_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十条（节选）　文化生态保护区因保护不力，致使非物质文化遗产和相关的自然生态环境遭到破坏，不再符合规定条件的，由批准设立文化生态保护区的人民政府予以撤销。
完整前件与指定办理分支
-/
def check_f7666d3403b1_40 : Rule :=
  ⟨"文化生态保护区因保护不力，致使非物质文化遗产和相关的自然生态环境遭到破坏，不再符合规定条件的", "由批准设立文化生态保护区的人民政府予以撤销", .assignment⟩
theorem rule_f7666d3403b1_40 (e : Evidence) :
    applyRule check_f7666d3403b1_40 e = result check_f7666d3403b1_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7666d3403b1_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7666d3403b1_40.response = .yes :=
  triggered_iff check_f7666d3403b1_40 e
example : tests check_f7666d3403b1_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十一条（节选）　在本级预算执行中，根据《中华人民共和国预算法》的规定需要调整的，县级以上人民政府应当编制预算调整方案，提请本级人民代表大会常务委员会审查和批准。
完整前件与应办分支
-/
def check_716111822760_31 : Rule :=
  ⟨"在本级预算执行中，根据《中华人民共和国预算法》的规定需要调整的", "县级以上人民政府应当编制预算调整方案，提请本级人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_716111822760_31 (e : Evidence) :
    applyRule check_716111822760_31 e = result check_716111822760_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_716111822760_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_716111822760_31.response = .yes :=
  triggered_iff check_716111822760_31 e
example : tests check_716111822760_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十四条（节选）　县级以上人民代表大会常务委员会在预算备案审查中发现报备的文件超越法定权限，与有关法律、法规相抵触，与上级或者本级人民代表大会及其常务委员会作出的决议、决定相抵触的，应当通知本级人民政府责成下一级人民政府、有关部门进行修正，或者依法予以撤销。
完整前件与应办分支
-/
def check_716111822760_54 : Rule :=
  ⟨"县级以上人民代表大会常务委员会在预算备案审查中发现报备的文件超越法定权限，与有关法律、法规相抵触，与上级或者本级人民代表大会及其常务委员会作出的决议、决定相抵触的", "应当通知本级人民政府责成下一级人民政府、有关部门进行修正，或者依法予以撤销", .duty⟩
theorem rule_716111822760_54 (e : Evidence) :
    applyRule check_716111822760_54 e = result check_716111822760_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_716111822760_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_716111822760_54.response = .yes :=
  triggered_iff check_716111822760_54 e
example : tests check_716111822760_54 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十四条（节选）　用户对供电企业以制止窃电为由中止供电有异议的，可以自被中止供电之日起十五日内，向供电企业所在地或者上一级电力管理部门投诉。
完整前件与可选分支
-/
def check_e38e2c5daf31_14 : Rule :=
  ⟨"用户对供电企业以制止窃电为由中止供电有异议的", "可以自被中止供电之日起十五日内，向供电企业所在地或者上一级电力管理部门投诉", .option⟩
theorem rule_e38e2c5daf31_14 (e : Evidence) :
    applyRule check_e38e2c5daf31_14 e = result check_e38e2c5daf31_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e38e2c5daf31_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e38e2c5daf31_14.response = .yes :=
  triggered_iff check_e38e2c5daf31_14 e
example : tests check_e38e2c5daf31_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十五条（节选）　发现未成年学生可能患有精神障碍的，应当立即告知其父母或者其他监护人送专门机构诊治。
完整前件与应办分支
-/
def check_7fb4ee274020_15 : Rule :=
  ⟨"发现未成年学生可能患有精神障碍的", "应当立即告知其父母或者其他监护人送专门机构诊治", .duty⟩
theorem rule_7fb4ee274020_15 (e : Evidence) :
    applyRule check_7fb4ee274020_15 e = result check_7fb4ee274020_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fb4ee274020_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fb4ee274020_15.response = .yes :=
  triggered_iff check_7fb4ee274020_15 e
example : tests check_7fb4ee274020_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十三条（节选）　风景名胜区内的风景名胜资源或者其配套设施发生重大变化，不再具备原定等级风景名胜区条件的，由审定公布该风景名胜区的人民政府降低或者撤销该风景名胜区的等级。
完整前件与指定办理分支
-/
def check_ad85c9b891b0_13 : Rule :=
  ⟨"风景名胜区内的风景名胜资源或者其配套设施发生重大变化，不再具备原定等级风景名胜区条件的", "由审定公布该风景名胜区的人民政府降低或者撤销该风景名胜区的等级", .assignment⟩
theorem rule_ad85c9b891b0_13 (e : Evidence) :
    applyRule check_ad85c9b891b0_13 e = result check_ad85c9b891b0_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad85c9b891b0_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad85c9b891b0_13.response = .yes :=
  triggered_iff check_ad85c9b891b0_13 e
example : tests check_ad85c9b891b0_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十二条（节选）　风景名胜区设立前已有的建筑物或者设施，凡不符合规划，破坏景观、景物，妨碍游览活动的，应当在规定的期限内拆除或者迁移，所需费用按国家有关规定给予补偿。
完整前件与应办分支
-/
def check_ad85c9b891b0_22 : Rule :=
  ⟨"风景名胜区设立前已有的建筑物或者设施，凡不符合规划，破坏景观、景物，妨碍游览活动的", "应当在规定的期限内拆除或者迁移，所需费用按国家有关规定给予补偿", .duty⟩
theorem rule_ad85c9b891b0_22 (e : Evidence) :
    applyRule check_ad85c9b891b0_22 e = result check_ad85c9b891b0_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad85c9b891b0_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad85c9b891b0_22.response = .yes :=
  triggered_iff check_ad85c9b891b0_22 e
example : tests check_ad85c9b891b0_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十二条（节选）　食品小作坊登记证有效期为三年，有效期届满需要继续经营的，应当在有效期届满三十日前向原发证部门提出申请。
完整前件与应办分支
-/
def check_a5651f64cedf_12 : Rule :=
  ⟨"食品小作坊登记证有效期为三年，有效期届满需要继续经营的", "应当在有效期届满三十日前向原发证部门提出申请", .duty⟩
theorem rule_a5651f64cedf_12 (e : Evidence) :
    applyRule check_a5651f64cedf_12 e = result check_a5651f64cedf_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5651f64cedf_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5651f64cedf_12.response = .yes :=
  triggered_iff check_a5651f64cedf_12 e
example : tests check_a5651f64cedf_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十条（节选）　有效期届满需要继续经营的，应当在有效期届满三十日前向原发证部门提出申请。
完整前件与应办分支
-/
def check_a5651f64cedf_20 : Rule :=
  ⟨"有效期届满需要继续经营的", "应当在有效期届满三十日前向原发证部门提出申请", .duty⟩
theorem rule_a5651f64cedf_20 (e : Evidence) :
    applyRule check_a5651f64cedf_20 e = result check_a5651f64cedf_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5651f64cedf_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5651f64cedf_20.response = .yes :=
  triggered_iff check_a5651f64cedf_20 e
example : tests check_a5651f64cedf_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十三条（节选）　跨乡镇、街道流动经营的，应当分别向经营所在地乡镇、街道市场监督管理机构申请备案，领取食品摊贩备案卡。
完整前件与应办分支
-/
def check_a5651f64cedf_23 : Rule :=
  ⟨"跨乡镇、街道流动经营的", "应当分别向经营所在地乡镇、街道市场监督管理机构申请备案，领取食品摊贩备案卡", .duty⟩
theorem rule_a5651f64cedf_23 (e : Evidence) :
    applyRule check_a5651f64cedf_23 e = result check_a5651f64cedf_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5651f64cedf_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5651f64cedf_23.response = .yes :=
  triggered_iff check_a5651f64cedf_23 e
example : tests check_a5651f64cedf_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十五条（节选）　根据道路交通安全状况以及当地发展需要，改建、扩建高速公路或者改建、扩建、增建连接线、收费站、服务区、停车区、互通立交的，应当依法进行立项报批和建设管理。
完整前件与应办分支
-/
def check_a940fc36abe8_15 : Rule :=
  ⟨"根据道路交通安全状况以及当地发展需要，改建、扩建高速公路或者改建、扩建、增建连接线、收费站、服务区、停车区、互通立交的", "应当依法进行立项报批和建设管理", .duty⟩
theorem rule_a940fc36abe8_15 (e : Evidence) :
    applyRule check_a940fc36abe8_15 e = result check_a940fc36abe8_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a940fc36abe8_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a940fc36abe8_15.response = .yes :=
  triggered_iff check_a940fc36abe8_15 e
example : tests check_a940fc36abe8_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
