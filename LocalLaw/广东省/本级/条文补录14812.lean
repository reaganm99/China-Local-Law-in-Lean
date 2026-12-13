import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第十六条（节选）　公民依法申请兼职从事司法鉴定业务的，应当经所在单位书面同意。
完整前件与应办分支
-/
def check_30a0141263f9_16 : Rule :=
  ⟨"公民依法申请兼职从事司法鉴定业务的", "应当经所在单位书面同意", .duty⟩
theorem rule_30a0141263f9_16 (e : Evidence) :
    applyRule check_30a0141263f9_16 e = result check_30a0141263f9_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30a0141263f9_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30a0141263f9_16.response = .yes :=
  triggered_iff check_30a0141263f9_16 e
example : tests check_30a0141263f9_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十三条（节选）　股东姓名或者名称发生变更的，应当办理变更登记。
完整前件与应办分支
-/
def check_9722add26f57_23 : Rule :=
  ⟨"股东姓名或者名称发生变更的", "应当办理变更登记", .duty⟩
theorem rule_9722add26f57_23 (e : Evidence) :
    applyRule check_9722add26f57_23 e = result check_9722add26f57_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_23.response = .yes :=
  triggered_iff check_9722add26f57_23 e
example : tests check_9722add26f57_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十四条（节选）　人民法院和仲裁机构的生效裁判文书涉及股东变更的，公司应当向登记机关申请办理相应的登记手续。
完整前件与应办分支
-/
def check_9722add26f57_24 : Rule :=
  ⟨"人民法院和仲裁机构的生效裁判文书涉及股东变更的", "公司应当向登记机关申请办理相应的登记手续", .duty⟩
theorem rule_9722add26f57_24 (e : Evidence) :
    applyRule check_9722add26f57_24 e = result check_9722add26f57_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_24.response = .yes :=
  triggered_iff check_9722add26f57_24 e
example : tests check_9722add26f57_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十八条（节选）　商事主体备案事项发生变动的，应当自变动之日起三十日内向登记机关申报备案。
完整前件与应办分支
-/
def check_9722add26f57_28 : Rule :=
  ⟨"商事主体备案事项发生变动的", "应当自变动之日起三十日内向登记机关申报备案", .duty⟩
theorem rule_9722add26f57_28 (e : Evidence) :
    applyRule check_9722add26f57_28 e = result check_9722add26f57_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_28.response = .yes :=
  triggered_iff check_9722add26f57_28 e
example : tests check_9722add26f57_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十二条（节选）　申请商事登记，涉及前置许可事项的，申请人应当先取得相关许可部门的批准文件，再向登记机关申请登记。
完整前件与应办分支
-/
def check_9722add26f57_32 : Rule :=
  ⟨"申请商事登记，涉及前置许可事项的", "申请人应当先取得相关许可部门的批准文件，再向登记机关申请登记", .duty⟩
theorem rule_9722add26f57_32 (e : Evidence) :
    applyRule check_9722add26f57_32 e = result check_9722add26f57_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_32.response = .yes :=
  triggered_iff check_9722add26f57_32 e
example : tests check_9722add26f57_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十四条（节选）　设立商事主体涉及前置许可事项或者企业名称核准与企业设立登记不在同一机关的，应当申请办理名称预先核准。
完整前件与应办分支
-/
def check_9722add26f57_34 : Rule :=
  ⟨"设立商事主体涉及前置许可事项或者企业名称核准与企业设立登记不在同一机关的", "应当申请办理名称预先核准", .duty⟩
theorem rule_9722add26f57_34 (e : Evidence) :
    applyRule check_9722add26f57_34 e = result check_9722add26f57_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_34.response = .yes :=
  triggered_iff check_9722add26f57_34 e
example : tests check_9722add26f57_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十七条（节选）　申请人在三个月内未完成商事主体登记手续的，可以在期满前五个工作日内向登记机关提交书面延期申请报告。
完整前件与可选分支
-/
def check_9722add26f57_37 : Rule :=
  ⟨"申请人在三个月内未完成商事主体登记手续的", "可以在期满前五个工作日内向登记机关提交书面延期申请报告", .option⟩
theorem rule_9722add26f57_37 (e : Evidence) :
    applyRule check_9722add26f57_37 e = result check_9722add26f57_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_37.response = .yes :=
  triggered_iff check_9722add26f57_37 e
example : tests check_9722add26f57_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四十一条（节选）　登记机关公开的备案信息与申报备案事项内容不一致，或者登记材料需要补正的，登记机关应当及时更正。
完整前件与应办分支
-/
def check_9722add26f57_41 : Rule :=
  ⟨"登记机关公开的备案信息与申报备案事项内容不一致，或者登记材料需要补正的", "登记机关应当及时更正", .duty⟩
theorem rule_9722add26f57_41 (e : Evidence) :
    applyRule check_9722add26f57_41 e = result check_9722add26f57_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_41.response = .yes :=
  triggered_iff check_9722add26f57_41 e
example : tests check_9722add26f57_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十七条（节选）　对被标记为经营异常状态或者被列入经营异常名录、严重违法企业名单的商事主体，在相关违法情形未改正前申请变更登记或备案的，登记机关不予受理。
完整前件与排除分支
-/
def check_9722add26f57_57 : Rule :=
  ⟨"对被标记为经营异常状态或者被列入经营异常名录、严重违法企业名单的商事主体，在相关违法情形未改正前申请变更登记或备案的", "登记机关不予受理", .exclusion⟩
theorem rule_9722add26f57_57 (e : Evidence) :
    applyRule check_9722add26f57_57 e = result check_9722add26f57_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_57.response = .yes :=
  triggered_iff check_9722add26f57_57 e
example : tests check_9722add26f57_57 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十八条（节选）　商事主体认为登记机关将其列入经营异常名录、严重违法企业名单或者标记为经营异常状态侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_9722add26f57_58 : Rule :=
  ⟨"商事主体认为登记机关将其列入经营异常名录、严重违法企业名单或者标记为经营异常状态侵犯其合法权益的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_9722add26f57_58 (e : Evidence) :
    applyRule check_9722add26f57_58 e = result check_9722add26f57_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9722add26f57_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9722add26f57_58.response = .yes :=
  triggered_iff check_9722add26f57_58 e
example : tests check_9722add26f57_58 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第十八条（节选）　没有行人过街设施的，应当施划人行横道线，设置提示标志。
完整前件与应办分支
-/
def check_1f6be3fb7d81_18 : Rule :=
  ⟨"没有行人过街设施的", "应当施划人行横道线，设置提示标志", .duty⟩
theorem rule_1f6be3fb7d81_18 (e : Evidence) :
    applyRule check_1f6be3fb7d81_18 e = result check_1f6be3fb7d81_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f6be3fb7d81_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f6be3fb7d81_18.response = .yes :=
  triggered_iff check_1f6be3fb7d81_18 e
example : tests check_1f6be3fb7d81_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第五十五条（节选）　对从事辅助性或者庇护性就业的残疾人，未达到当地最低工资水平的，有条件的地方应当给予适当补贴。
完整前件与应办分支
-/
def check_effc2d126e0f_55 : Rule :=
  ⟨"对从事辅助性或者庇护性就业的残疾人，未达到当地最低工资水平的", "有条件的地方应当给予适当补贴", .duty⟩
theorem rule_effc2d126e0f_55 (e : Evidence) :
    applyRule check_effc2d126e0f_55 e = result check_effc2d126e0f_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_effc2d126e0f_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_effc2d126e0f_55.response = .yes :=
  triggered_iff check_effc2d126e0f_55 e
example : tests check_effc2d126e0f_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十四条（节选）　发现公共信用信息错误、失效或者发生变更的，公共信用信息提供单位应当在三个工作日内进行修改，并向公共信用信息平台提供修改后的信息。
完整前件与应办分支
-/
def check_f33edbcd2fa9_44 : Rule :=
  ⟨"发现公共信用信息错误、失效或者发生变更的", "公共信用信息提供单位应当在三个工作日内进行修改，并向公共信用信息平台提供修改后的信息", .duty⟩
theorem rule_f33edbcd2fa9_44 (e : Evidence) :
    applyRule check_f33edbcd2fa9_44 e = result check_f33edbcd2fa9_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f33edbcd2fa9_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f33edbcd2fa9_44.response = .yes :=
  triggered_iff check_f33edbcd2fa9_44 e
example : tests check_f33edbcd2fa9_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十五条（节选）　信用主体认为自身社会信用信息的归集、采集、公开、共享、查询和应用，存在错误、遗漏的，有权提出异议。
完整前件与行权分支
-/
def check_f33edbcd2fa9_45 : Rule :=
  ⟨"信用主体认为自身社会信用信息的归集、采集、公开、共享、查询和应用，存在错误、遗漏的", "有权提出异议", .right⟩
theorem rule_f33edbcd2fa9_45 (e : Evidence) :
    applyRule check_f33edbcd2fa9_45 e = result check_f33edbcd2fa9_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f33edbcd2fa9_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f33edbcd2fa9_45.response = .yes :=
  triggered_iff check_f33edbcd2fa9_45 e
example : tests check_f33edbcd2fa9_45 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十四条（节选）　信息公示涉及未成年人的，应当做好对未成年人的保护工作。
完整前件与应办分支
-/
def check_8df9b92c80c1_84 : Rule :=
  ⟨"信息公示涉及未成年人的", "应当做好对未成年人的保护工作", .duty⟩
theorem rule_8df9b92c80c1_84 (e : Evidence) :
    applyRule check_8df9b92c80c1_84 e = result check_8df9b92c80c1_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8df9b92c80c1_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8df9b92c80c1_84.response = .yes :=
  triggered_iff check_8df9b92c80c1_84 e
example : tests check_8df9b92c80c1_84 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第十一条（节选）　在一定区域内限制电动自行车和其他安装有动力装置的非机动车上道路行驶的，由所在地的地级以上市人民政府经公开征求意见后报省人民政府批准。
完整前件与指定办理分支
-/
def check_9798e26ad56c_11 : Rule :=
  ⟨"在一定区域内限制电动自行车和其他安装有动力装置的非机动车上道路行驶的", "由所在地的地级以上市人民政府经公开征求意见后报省人民政府批准", .assignment⟩
theorem rule_9798e26ad56c_11 (e : Evidence) :
    applyRule check_9798e26ad56c_11 e = result check_9798e26ad56c_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9798e26ad56c_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9798e26ad56c_11.response = .yes :=
  triggered_iff check_9798e26ad56c_11 e
example : tests check_9798e26ad56c_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
