import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十一条（节选）　对于可以通过共享服务满足需要而未获准购置、建设大型科学仪器设施的，项目审批部门在批准申请单位承担本市科研计划项目时，应当保障其项目研究和技术开发中使用其他单位大型科学仪器设施的相关费用。
按条内指引核对完整前件与应办分支
-/
def check_3530722c2e52_11 : Rule :=
  ⟨"对于可以通过共享服务满足需要而未获准购置、建设大型科学仪器设施的，项目审批部门在批准申请单位承担本市科研计划项目时", "应当保障其项目研究和技术开发中使用其他单位大型科学仪器设施的相关费用", .duty⟩
theorem rule_3530722c2e52_11 (e : Evidence) :
    applyRule check_3530722c2e52_11 e = result check_3530722c2e52_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3530722c2e52_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3530722c2e52_11.response = .yes :=
  triggered_iff check_3530722c2e52_11 e
example : tests check_3530722c2e52_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十三条（节选）　采取前款所列紧急措施依法需要报经上一级人民政府决定的，市人民政府应当向国务院报告，并对接到的区人民政府报告即时作出决定。
按条内指引核对完整前件与应办分支
-/
def check_ebc060a6c84f_43 : Rule :=
  ⟨"采取前款所列紧急措施依法需要报经上一级人民政府决定的", "市人民政府应当向国务院报告，并对接到的区人民政府报告即时作出决定", .duty⟩
theorem rule_ebc060a6c84f_43 (e : Evidence) :
    applyRule check_ebc060a6c84f_43 e = result check_ebc060a6c84f_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebc060a6c84f_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebc060a6c84f_43.response = .yes :=
  triggered_iff check_ebc060a6c84f_43 e
example : tests check_ebc060a6c84f_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第四十一条（节选）　无亲属或者其他选民可以委托的，也可以在流动票箱投票。
按条内指引核对完整前件与可选分支
-/
def check_c4eb1675a11e_41 : Rule :=
  ⟨"无亲属或者其他选民可以委托的", "也可以在流动票箱投票", .option⟩
theorem rule_c4eb1675a11e_41 (e : Evidence) :
    applyRule check_c4eb1675a11e_41 e = result check_c4eb1675a11e_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4eb1675a11e_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4eb1675a11e_41.response = .yes :=
  triggered_iff check_c4eb1675a11e_41 e
example : tests check_c4eb1675a11e_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第五十条（节选）　国家工作人员有前款所列行为的，还应当由监察机关依法给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_c4eb1675a11e_50 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关依法给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_c4eb1675a11e_50 (e : Evidence) :
    applyRule check_c4eb1675a11e_50 e = result check_c4eb1675a11e_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4eb1675a11e_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4eb1675a11e_50.response = .yes :=
  triggered_iff check_c4eb1675a11e_50 e
example : tests check_c4eb1675a11e_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五十四条（节选）　规划行政管理部门在查处违反本条例规定的行为时，发现国家机关工作人员依法应当给予处分的，应当向其任免机关或者监察机关提出处分建议。
按条内指引核对完整前件与应办分支
-/
def check_f9563f9fdfd6_54 : Rule :=
  ⟨"规划行政管理部门在查处违反本条例规定的行为时，发现国家机关工作人员依法应当给予处分的", "应当向其任免机关或者监察机关提出处分建议", .duty⟩
theorem rule_f9563f9fdfd6_54 (e : Evidence) :
    applyRule check_f9563f9fdfd6_54 e = result check_f9563f9fdfd6_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9563f9fdfd6_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9563f9fdfd6_54.response = .yes :=
  triggered_iff check_f9563f9fdfd6_54 e
example : tests check_f9563f9fdfd6_54 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第十六条（节选）　邮政车辆在运递邮件途中发生道路交通事故，危及邮件安全的，公安交通行政管理部门应当在邮政企业转移邮件前，协助保护邮件的安全。
按条内指引核对完整前件与应办分支
-/
def check_363926a23f66_16 : Rule :=
  ⟨"邮政车辆在运递邮件途中发生道路交通事故，危及邮件安全的", "公安交通行政管理部门应当在邮政企业转移邮件前，协助保护邮件的安全", .duty⟩
theorem rule_363926a23f66_16 (e : Evidence) :
    applyRule check_363926a23f66_16 e = result check_363926a23f66_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_363926a23f66_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_363926a23f66_16.response = .yes :=
  triggered_iff check_363926a23f66_16 e
example : tests check_363926a23f66_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第三十条（节选）　行政管理部门及其工作人员违反本条例，有下列情形之一的，由上级行政管理部门或者监察机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_0ff6f9b14ffd_30 : Rule :=
  ⟨"行政管理部门及其工作人员违反本条例，有下列情形之一的", "由上级行政管理部门或者监察机关责令改正", .assignment⟩
theorem rule_0ff6f9b14ffd_30 (e : Evidence) :
    applyRule check_0ff6f9b14ffd_30 e = result check_0ff6f9b14ffd_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ff6f9b14ffd_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ff6f9b14ffd_30.response = .yes :=
  triggered_iff check_0ff6f9b14ffd_30 e
example : tests check_0ff6f9b14ffd_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十条（节选）　有关单位提出将相关事项纳入本市公共信用信息目录的，应当说明理由，拟纳入的事项存在较大分歧意见或者可能造成较大社会影响的，该单位还应当会同市社会信用管理部门组织评估，听取相关群体代表、专家等方面的意见。
按条内指引核对完整前件与应办分支
-/
def check_a75a1106ebe2_10 : Rule :=
  ⟨"有关单位提出将相关事项纳入本市公共信用信息目录的，应当说明理由，拟纳入的事项存在较大分歧意见或者可能造成较大社会影响的", "该单位还应当会同市社会信用管理部门组织评估，听取相关群体代表、专家等方面的意见", .duty⟩
theorem rule_a75a1106ebe2_10 (e : Evidence) :
    applyRule check_a75a1106ebe2_10 e = result check_a75a1106ebe2_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a75a1106ebe2_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a75a1106ebe2_10.response = .yes :=
  triggered_iff check_a75a1106ebe2_10 e
example : tests check_a75a1106ebe2_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第五十四条（节选）　违反本条例第二十三条第二款规定，邮政、物流寄递企业未实行寄递实名登记制度，发生涉毒案件的，由相关主管部门责令改正，予以警告，处一万元以上五万元以下的罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_65323869b786_54 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，邮政、物流寄递企业未实行寄递实名登记制度，发生涉毒案件的", "由相关主管部门责令改正，予以警告，处一万元以上五万元以下的罚款", .assignment⟩
theorem rule_65323869b786_54 (e : Evidence) :
    applyRule check_65323869b786_54 e = result check_65323869b786_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65323869b786_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65323869b786_54.response = .yes :=
  triggered_iff check_65323869b786_54 e
example : tests check_65323869b786_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
