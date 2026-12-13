import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第七十五条（节选）　情节严重的，由宗教事务部门建议有关宗教团体、宗教院校或者宗教活动场所暂停其主持教务活动或者取消其宗教教职人员资格，并追究有关宗教团体、宗教院校或者宗教活动场所负责人的责任；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_72b689561d53_75 : Rule :=
  ⟨"情节严重的", "由宗教事务部门建议有关宗教团体、宗教院校或者宗教活动场所暂停其主持教务活动或者取消其宗教教职人员资格，并追究有关宗教团体、宗教院校或者宗教活动场所负责人的责任", .assignment⟩
theorem rule_72b689561d53_75 (e : Evidence) :
    applyRule check_72b689561d53_75 e = result check_72b689561d53_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_72b689561d53_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_72b689561d53_75.response = .yes :=
  triggered_iff check_72b689561d53_75 e
example : tests check_72b689561d53_75 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二十五条（节选）　申请设立畜禽屠宰厂（场）、点的，应当符合自治区畜禽屠宰行业发展规划，并具备国家和自治区规定的条件。
条件或办理时点对应的完整前件与应办分支
-/
def check_ba9b2324490a_25 : Rule :=
  ⟨"申请设立畜禽屠宰厂（场）、点的", "应当符合自治区畜禽屠宰行业发展规划，并具备国家和自治区规定的条件", .duty⟩
theorem rule_ba9b2324490a_25 (e : Evidence) :
    applyRule check_ba9b2324490a_25 e = result check_ba9b2324490a_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba9b2324490a_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba9b2324490a_25.response = .yes :=
  triggered_iff check_ba9b2324490a_25 e
example : tests check_ba9b2324490a_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第五十八条（节选）　拒不停止生产的，由劳动行政主管部门提请县级以上人民政府决定由地质矿产部门、工商行政管理部门吊销《采矿许可证》和《营业执照》。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6dd67b2d6b66_58 : Rule :=
  ⟨"拒不停止生产的", "由劳动行政主管部门提请县级以上人民政府决定由地质矿产部门、工商行政管理部门吊销《采矿许可证》和《营业执照》", .assignment⟩
theorem rule_6dd67b2d6b66_58 (e : Evidence) :
    applyRule check_6dd67b2d6b66_58 e = result check_6dd67b2d6b66_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6dd67b2d6b66_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6dd67b2d6b66_58.response = .yes :=
  triggered_iff check_6dd67b2d6b66_58 e
example : tests check_6dd67b2d6b66_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第七十八条（节选）　在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门责令行为人排除妨碍；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cd73cbb174f5_78 : Rule :=
  ⟨"在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的", "由公安机关交通管理部门责令行为人排除妨碍", .assignment⟩
theorem rule_cd73cbb174f5_78 (e : Evidence) :
    applyRule check_cd73cbb174f5_78 e = result check_cd73cbb174f5_78.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd73cbb174f5_78.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd73cbb174f5_78.response = .yes :=
  triggered_iff check_cd73cbb174f5_78 e
example : tests check_cd73cbb174f5_78 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十三条（节选）　构成犯罪的，由司法机关追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c351da1cef2c_63 : Rule :=
  ⟨"构成犯罪的", "由司法机关追究刑事责任", .assignment⟩
theorem rule_c351da1cef2c_63 (e : Evidence) :
    applyRule check_c351da1cef2c_63 e = result check_c351da1cef2c_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c351da1cef2c_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c351da1cef2c_63.response = .yes :=
  triggered_iff check_c351da1cef2c_63 e
example : tests check_c351da1cef2c_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
