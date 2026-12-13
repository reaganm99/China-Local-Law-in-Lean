import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十一条（节选）　城乡规划未经公示、依法征求意见和召开政府相关部门联席会议审查的，不得批准。
完整前件与禁止分支
-/
def check_eb01f3285929_21 : Rule :=
  ⟨"城乡规划未经公示、依法征求意见和召开政府相关部门联席会议审查的", "不得批准", .ban⟩
theorem rule_eb01f3285929_21 (e : Evidence) :
    applyRule check_eb01f3285929_21 e = result check_eb01f3285929_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb01f3285929_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb01f3285929_21.response = .yes :=
  triggered_iff check_eb01f3285929_21 e
example : tests check_eb01f3285929_21 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十八条（节选）　村民在乡、村庄规划区范围内进行住宅建设的，应当办理乡村建设规划许可证。
完整前件与应办分支
-/
def check_eb01f3285929_38 : Rule :=
  ⟨"村民在乡、村庄规划区范围内进行住宅建设的", "应当办理乡村建设规划许可证", .duty⟩
theorem rule_eb01f3285929_38 (e : Evidence) :
    applyRule check_eb01f3285929_38 e = result check_eb01f3285929_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb01f3285929_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb01f3285929_38.response = .yes :=
  triggered_iff check_eb01f3285929_38 e
example : tests check_eb01f3285929_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第四十二条（节选）　在城市、镇、乡规划区内因地质勘察、工程施工等原因需临时占用土地，搭建简易建筑物、构筑物和其他设施的，建设单位或者个人应当向城乡规划主管部门申请临时建设规划许可证。
完整前件与应办分支
-/
def check_eb01f3285929_42 : Rule :=
  ⟨"在城市、镇、乡规划区内因地质勘察、工程施工等原因需临时占用土地，搭建简易建筑物、构筑物和其他设施的", "建设单位或者个人应当向城乡规划主管部门申请临时建设规划许可证", .duty⟩
theorem rule_eb01f3285929_42 (e : Evidence) :
    applyRule check_eb01f3285929_42 e = result check_eb01f3285929_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb01f3285929_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb01f3285929_42.response = .yes :=
  triggered_iff check_eb01f3285929_42 e
example : tests check_eb01f3285929_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第三十一条（节选）　县、自治县、乡、民族乡、镇以及开发区、独立工矿区、林区、垦区等设立居民委员会的，适用本办法。
完整前件与适用依据分支
-/
def check_f322ead241b9_31 : Rule :=
  ⟨"县、自治县、乡、民族乡、镇以及开发区、独立工矿区、林区、垦区等设立居民委员会的", "适用本办法", .referral⟩
theorem rule_f322ead241b9_31 (e : Evidence) :
    applyRule check_f322ead241b9_31 e = result check_f322ead241b9_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f322ead241b9_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f322ead241b9_31.response = .yes :=
  triggered_iff check_f322ead241b9_31 e
example : tests check_f322ead241b9_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十一条（节选）　在城市建设中确需拆迁、改建工会所属的工人文化宫、俱乐部、疗养院、职工学校等职工活动场所的，当地人民政府或有关部门应当征求工会的意见，并在拆迁、改建所需土地和资金方面予以保障。
完整前件与应办分支
-/
def check_2b85398524fc_31 : Rule :=
  ⟨"在城市建设中确需拆迁、改建工会所属的工人文化宫、俱乐部、疗养院、职工学校等职工活动场所的", "当地人民政府或有关部门应当征求工会的意见，并在拆迁、改建所需土地和资金方面予以保障", .duty⟩
theorem rule_2b85398524fc_31 (e : Evidence) :
    applyRule check_2b85398524fc_31 e = result check_2b85398524fc_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b85398524fc_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b85398524fc_31.response = .yes :=
  triggered_iff check_2b85398524fc_31 e
example : tests check_2b85398524fc_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十二条（节选）　国家对行业招标程序另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_a840c81e489b_12 : Rule :=
  ⟨"国家对行业招标程序另有规定的", "从其规定", .referral⟩
theorem rule_a840c81e489b_12 (e : Evidence) :
    applyRule check_a840c81e489b_12 e = result check_a840c81e489b_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a840c81e489b_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a840c81e489b_12.response = .yes :=
  triggered_iff check_a840c81e489b_12 e
example : tests check_a840c81e489b_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十七条（节选）　国家对投标保证金另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_a840c81e489b_17 : Rule :=
  ⟨"国家对投标保证金另有规定的", "从其规定", .referral⟩
theorem rule_a840c81e489b_17 (e : Evidence) :
    applyRule check_a840c81e489b_17 e = result check_a840c81e489b_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a840c81e489b_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a840c81e489b_17.response = .yes :=
  triggered_iff check_a840c81e489b_17 e
example : tests check_a840c81e489b_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第六条（节选）　多个自然村（屯）联合设立村民委员会的，其成员分布应当照顾自然村（屯）状况。
完整前件与应办分支
-/
def check_3eb5c590b56d_6 : Rule :=
  ⟨"多个自然村（屯）联合设立村民委员会的", "其成员分布应当照顾自然村（屯）状况", .duty⟩
theorem rule_3eb5c590b56d_6 (e : Evidence) :
    applyRule check_3eb5c590b56d_6 e = result check_3eb5c590b56d_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3eb5c590b56d_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3eb5c590b56d_6.response = .yes :=
  triggered_iff check_3eb5c590b56d_6 e
example : tests check_3eb5c590b56d_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十八条（节选）　法律对召开村民会议及作出决定另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_3eb5c590b56d_18 : Rule :=
  ⟨"法律对召开村民会议及作出决定另有规定的", "依照其规定", .referral⟩
theorem rule_3eb5c590b56d_18 (e : Evidence) :
    applyRule check_3eb5c590b56d_18 e = result check_3eb5c590b56d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3eb5c590b56d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3eb5c590b56d_18.response = .yes :=
  triggered_iff check_3eb5c590b56d_18 e
example : tests check_3eb5c590b56d_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十四条（节选）　村民委员会或者村民委员会成员作出的决定侵害村民合法权益的，受侵害的村民可以申请人民法院予以撤销，责任人依法承担法律责任。
完整前件与可选分支
-/
def check_3eb5c590b56d_34 : Rule :=
  ⟨"村民委员会或者村民委员会成员作出的决定侵害村民合法权益的", "受侵害的村民可以申请人民法院予以撤销，责任人依法承担法律责任", .option⟩
theorem rule_3eb5c590b56d_34 (e : Evidence) :
    applyRule check_3eb5c590b56d_34 e = result check_3eb5c590b56d_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3eb5c590b56d_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3eb5c590b56d_34.response = .yes :=
  triggered_iff check_3eb5c590b56d_34 e
example : tests check_3eb5c590b56d_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第十九条（节选）　松树采脂或者以挖根、采枝、采叶、剥皮等方式利用油用林木提取芳香油的，不得违反国家和自治区人民政府林业主管部门制定的操作技术规程。
完整前件与禁止分支
-/
def check_62b6d113b4d1_19 : Rule :=
  ⟨"松树采脂或者以挖根、采枝、采叶、剥皮等方式利用油用林木提取芳香油的", "不得违反国家和自治区人民政府林业主管部门制定的操作技术规程", .ban⟩
theorem rule_62b6d113b4d1_19 (e : Evidence) :
    applyRule check_62b6d113b4d1_19 e = result check_62b6d113b4d1_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62b6d113b4d1_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62b6d113b4d1_19.response = .yes :=
  triggered_iff check_62b6d113b4d1_19 e
example : tests check_62b6d113b4d1_19 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十五条（节选）　对无运输证件的，公路、铁路、航运等交通运输部门不得承运。
完整前件与禁止分支
-/
def check_62b6d113b4d1_35 : Rule :=
  ⟨"对无运输证件的", "公路、铁路、航运等交通运输部门不得承运", .ban⟩
theorem rule_62b6d113b4d1_35 (e : Evidence) :
    applyRule check_62b6d113b4d1_35 e = result check_62b6d113b4d1_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62b6d113b4d1_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62b6d113b4d1_35.response = .yes :=
  triggered_iff check_62b6d113b4d1_35 e
example : tests check_62b6d113b4d1_35 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十条（节选）　符合经济适用住房、廉租住房等住房保障条件的残疾人家庭，申请购买或者租赁保障性住房的，应当给予优先，并在楼层选择、租金减免上给予照顾。
完整前件与应办分支
-/
def check_aabcd80cb4c1_30 : Rule :=
  ⟨"符合经济适用住房、廉租住房等住房保障条件的残疾人家庭，申请购买或者租赁保障性住房的", "应当给予优先，并在楼层选择、租金减免上给予照顾", .duty⟩
theorem rule_aabcd80cb4c1_30 (e : Evidence) :
    applyRule check_aabcd80cb4c1_30 e = result check_aabcd80cb4c1_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aabcd80cb4c1_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aabcd80cb4c1_30.response = .yes :=
  triggered_iff check_aabcd80cb4c1_30 e
example : tests check_aabcd80cb4c1_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十三条（节选）　残疾人申请法律援助符合条件的，法律援助机构应当优先给予援助。
完整前件与应办分支
-/
def check_aabcd80cb4c1_33 : Rule :=
  ⟨"残疾人申请法律援助符合条件的", "法律援助机构应当优先给予援助", .duty⟩
theorem rule_aabcd80cb4c1_33 (e : Evidence) :
    applyRule check_aabcd80cb4c1_33 e = result check_aabcd80cb4c1_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aabcd80cb4c1_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aabcd80cb4c1_33.response = .yes :=
  triggered_iff check_aabcd80cb4c1_33 e
example : tests check_aabcd80cb4c1_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第七条（节选）　有关基础设施建设、城镇建设、公共服务设施建设、旅游开发、水利水电开发、矿产资源开发、经济开发区（工业园区）建设等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
完整前件与应办分支
-/
def check_02fabbaf05f7_7 : Rule :=
  ⟨"有关基础设施建设、城镇建设、公共服务设施建设、旅游开发、水利水电开发、矿产资源开发、经济开发区（工业园区）建设等方面的规划，在实施过程中可能造成水土流失的", "规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见", .duty⟩
theorem rule_02fabbaf05f7_7 (e : Evidence) :
    applyRule check_02fabbaf05f7_7 e = result check_02fabbaf05f7_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02fabbaf05f7_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02fabbaf05f7_7.response = .yes :=
  triggered_iff check_02fabbaf05f7_7 e
example : tests check_02fabbaf05f7_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十条（节选）　因科学实验需要在禁渔区（期）内试捕的，应当经自治区人民政府渔业行政主管部门批准。
完整前件与应办分支
-/
def check_c58b2087891c_30 : Rule :=
  ⟨"因科学实验需要在禁渔区（期）内试捕的", "应当经自治区人民政府渔业行政主管部门批准", .duty⟩
theorem rule_c58b2087891c_30 (e : Evidence) :
    applyRule check_c58b2087891c_30 e = result check_c58b2087891c_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c58b2087891c_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c58b2087891c_30.response = .yes :=
  triggered_iff check_c58b2087891c_30 e
example : tests check_c58b2087891c_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十三条（节选）　在特定水域使用鱼鹰、灯光诱捕方式捕鱼的，应当经设区的市人民政府渔业行政主管部门批准。
完整前件与应办分支
-/
def check_c58b2087891c_33 : Rule :=
  ⟨"在特定水域使用鱼鹰、灯光诱捕方式捕鱼的", "应当经设区的市人民政府渔业行政主管部门批准", .duty⟩
theorem rule_c58b2087891c_33 (e : Evidence) :
    applyRule check_c58b2087891c_33 e = result check_c58b2087891c_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c58b2087891c_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c58b2087891c_33.response = .yes :=
  triggered_iff check_c58b2087891c_33 e
example : tests check_c58b2087891c_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第十一条（节选）　赡养人因外出务工等原因不能在身边照料的，应当委托有能力的个人、养老机构或者社会组织代为妥善照料老年人的生活。
完整前件与应办分支
-/
def check_d3d3cafba063_11 : Rule :=
  ⟨"赡养人因外出务工等原因不能在身边照料的", "应当委托有能力的个人、养老机构或者社会组织代为妥善照料老年人的生活", .duty⟩
theorem rule_d3d3cafba063_11 (e : Evidence) :
    applyRule check_d3d3cafba063_11 e = result check_d3d3cafba063_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3d3cafba063_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3d3cafba063_11.response = .yes :=
  triggered_iff check_d3d3cafba063_11 e
example : tests check_d3d3cafba063_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第二十条（节选）　老年人无劳动能力、无生活来源且无法定赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的，由县级以上人民政府民政部门给予特困供养。
完整前件与指定办理分支
-/
def check_d3d3cafba063_20 : Rule :=
  ⟨"老年人无劳动能力、无生活来源且无法定赡养人和扶养人，或者其赡养人和扶养人确无赡养能力或者扶养能力的", "由县级以上人民政府民政部门给予特困供养", .assignment⟩
theorem rule_d3d3cafba063_20 (e : Evidence) :
    applyRule check_d3d3cafba063_20 e = result check_d3d3cafba063_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3d3cafba063_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3d3cafba063_20.response = .yes :=
  triggered_iff check_d3d3cafba063_20 e
example : tests check_d3d3cafba063_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第九条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
完整前件与禁止分支
-/
def check_42a2ead5104d_9 : Rule :=
  ⟨"政府投资项目不符合强制性节能标准的", "依法负责项目审批的机关不得批准建设", .ban⟩
theorem rule_42a2ead5104d_9 (e : Evidence) :
    applyRule check_42a2ead5104d_9 e = result check_42a2ead5104d_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42a2ead5104d_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42a2ead5104d_9.response = .yes :=
  triggered_iff check_42a2ead5104d_9 e
example : tests check_42a2ead5104d_9 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十四条（节选）　不符合规划的，不得批准建设。
完整前件与禁止分支
-/
def check_43f787d9297f_54 : Rule :=
  ⟨"不符合规划的", "不得批准建设", .ban⟩
theorem rule_43f787d9297f_54 (e : Evidence) :
    applyRule check_43f787d9297f_54 e = result check_43f787d9297f_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43f787d9297f_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43f787d9297f_54.response = .yes :=
  triggered_iff check_43f787d9297f_54 e
example : tests check_43f787d9297f_54 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第四十条（节选）　对违反本条例的其他违法行为，法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_6dcfe50c32d3_40 : Rule :=
  ⟨"对违反本条例的其他违法行为，法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_6dcfe50c32d3_40 (e : Evidence) :
    applyRule check_6dcfe50c32d3_40 e = result check_6dcfe50c32d3_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6dcfe50c32d3_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6dcfe50c32d3_40.response = .yes :=
  triggered_iff check_6dcfe50c32d3_40 e
example : tests check_6dcfe50c32d3_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十八条（节选）　国家和自治区没有规定收费标准的，由合同双方当事人约定。
完整前件与指定办理分支
-/
def check_992dd5d68951_18 : Rule :=
  ⟨"国家和自治区没有规定收费标准的", "由合同双方当事人约定", .assignment⟩
theorem rule_992dd5d68951_18 (e : Evidence) :
    applyRule check_992dd5d68951_18 e = result check_992dd5d68951_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_992dd5d68951_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_992dd5d68951_18.response = .yes :=
  triggered_iff check_992dd5d68951_18 e
example : tests check_992dd5d68951_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二条（节选）　在自治区行政区域内，从事建设工程的新建、扩建、改建等有关活动及实施对建设工程质量监督管理的，必须遵守本条例。
完整前件与应办分支
-/
def check_e8d6f1c2289c_2 : Rule :=
  ⟨"在自治区行政区域内，从事建设工程的新建、扩建、改建等有关活动及实施对建设工程质量监督管理的", "必须遵守本条例", .duty⟩
theorem rule_e8d6f1c2289c_2 (e : Evidence) :
    applyRule check_e8d6f1c2289c_2 e = result check_e8d6f1c2289c_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8d6f1c2289c_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8d6f1c2289c_2.response = .yes :=
  triggered_iff check_e8d6f1c2289c_2 e
example : tests check_e8d6f1c2289c_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十八条（节选）　属于商品住宅的，业主还应当提交住宅质量保证书和住宅使用说明书。
完整前件与应办分支
-/
def check_e8d6f1c2289c_28 : Rule :=
  ⟨"属于商品住宅的", "业主还应当提交住宅质量保证书和住宅使用说明书", .duty⟩
theorem rule_e8d6f1c2289c_28 (e : Evidence) :
    applyRule check_e8d6f1c2289c_28 e = result check_e8d6f1c2289c_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8d6f1c2289c_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8d6f1c2289c_28.response = .yes :=
  triggered_iff check_e8d6f1c2289c_28 e
example : tests check_e8d6f1c2289c_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三十三条（节选）　因两个以上单位的过错造成质量缺陷的，应当根据责任大小承担维修费用以及其他民事责任。
完整前件与应办分支
-/
def check_e8d6f1c2289c_33 : Rule :=
  ⟨"因两个以上单位的过错造成质量缺陷的", "应当根据责任大小承担维修费用以及其他民事责任", .duty⟩
theorem rule_e8d6f1c2289c_33 (e : Evidence) :
    applyRule check_e8d6f1c2289c_33 e = result check_e8d6f1c2289c_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8d6f1c2289c_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8d6f1c2289c_33.response = .yes :=
  triggered_iff check_e8d6f1c2289c_33 e
example : tests check_e8d6f1c2289c_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三十五条（节选）　协商不成的，当事人可以依据双方达成的书面协议申请仲裁机构仲裁，或者向人民法院提起民事诉讼。
完整前件与可选分支
-/
def check_e8d6f1c2289c_35 : Rule :=
  ⟨"协商不成的", "当事人可以依据双方达成的书面协议申请仲裁机构仲裁，或者向人民法院提起民事诉讼", .option⟩
theorem rule_e8d6f1c2289c_35 (e : Evidence) :
    applyRule check_e8d6f1c2289c_35 e = result check_e8d6f1c2289c_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8d6f1c2289c_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8d6f1c2289c_35.response = .yes :=
  triggered_iff check_e8d6f1c2289c_35 e
example : tests check_e8d6f1c2289c_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二条（节选）　法律、法规对开发区另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_be749c895b3d_2 : Rule :=
  ⟨"法律、法规对开发区另有规定的", "从其规定", .referral⟩
theorem rule_be749c895b3d_2 (e : Evidence) :
    applyRule check_be749c895b3d_2 e = result check_be749c895b3d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be749c895b3d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be749c895b3d_2.response = .yes :=
  triggered_iff check_be749c895b3d_2 e
example : tests check_be749c895b3d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十八条（节选）　技术合同中包含非技术性款项的，应当分别计算。
完整前件与应办分支
-/
def check_c787f8783220_28 : Rule :=
  ⟨"技术合同中包含非技术性款项的", "应当分别计算", .duty⟩
theorem rule_c787f8783220_28 (e : Evidence) :
    applyRule check_c787f8783220_28 e = result check_c787f8783220_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c787f8783220_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c787f8783220_28.response = .yes :=
  triggered_iff check_c787f8783220_28 e
example : tests check_c787f8783220_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十四条（节选）　法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_589507efeda6_34 : Rule :=
  ⟨"法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_589507efeda6_34 (e : Evidence) :
    applyRule check_589507efeda6_34 e = result check_589507efeda6_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_589507efeda6_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_589507efeda6_34.response = .yes :=
  triggered_iff check_589507efeda6_34 e
example : tests check_589507efeda6_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十九条（节选）　发现缺联、缺号的，应当及时送原发放的财政部门依法处理。
完整前件与应办分支
-/
def check_a4b86dedb239_19 : Rule :=
  ⟨"发现缺联、缺号的", "应当及时送原发放的财政部门依法处理", .duty⟩
theorem rule_a4b86dedb239_19 (e : Evidence) :
    applyRule check_a4b86dedb239_19 e = result check_a4b86dedb239_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4b86dedb239_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4b86dedb239_19.response = .yes :=
  triggered_iff check_a4b86dedb239_19 e
example : tests check_a4b86dedb239_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十一条（节选）　使用收据的单位依法合并、分立、撤销和收费项目被明令取消或者变更的，应当自合并、分立、撤销、取消、变更之日起十五日内向原发放的财政部门办理《收据领购证》的变更或者注销手续。
完整前件与应办分支
-/
def check_a4b86dedb239_21 : Rule :=
  ⟨"使用收据的单位依法合并、分立、撤销和收费项目被明令取消或者变更的", "应当自合并、分立、撤销、取消、变更之日起十五日内向原发放的财政部门办理《收据领购证》的变更或者注销手续", .duty⟩
theorem rule_a4b86dedb239_21 (e : Evidence) :
    applyRule check_a4b86dedb239_21 e = result check_a4b86dedb239_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4b86dedb239_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4b86dedb239_21.response = .yes :=
  triggered_iff check_a4b86dedb239_21 e
example : tests check_a4b86dedb239_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十三条（节选）　保存期满需要销毁的，使用收据的单位应当登记造册，报原发放的财政部门核准后销毁。
完整前件与应办分支
-/
def check_a4b86dedb239_23 : Rule :=
  ⟨"保存期满需要销毁的", "使用收据的单位应当登记造册，报原发放的财政部门核准后销毁", .duty⟩
theorem rule_a4b86dedb239_23 (e : Evidence) :
    applyRule check_a4b86dedb239_23 e = result check_a4b86dedb239_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4b86dedb239_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4b86dedb239_23.response = .yes :=
  triggered_iff check_a4b86dedb239_23 e
example : tests check_a4b86dedb239_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十四条（节选）　举报属实的，财政部门应当给予奖励。
完整前件与应办分支
-/
def check_875437753adb_24 : Rule :=
  ⟨"举报属实的", "财政部门应当给予奖励", .duty⟩
theorem rule_875437753adb_24 (e : Evidence) :
    applyRule check_875437753adb_24 e = result check_875437753adb_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_875437753adb_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_875437753adb_24.response = .yes :=
  triggered_iff check_875437753adb_24 e
example : tests check_875437753adb_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十二条（节选）　已获得文明行为促进工作有关表彰奖励称号的城市、村镇、单位、家庭、学校和个人，有弄虚作假等行为或者文明水平明显下降的，由授予表彰奖励称号的单位取消其表彰奖励称号。
完整前件与指定办理分支
-/
def check_641e3d33b94c_62 : Rule :=
  ⟨"已获得文明行为促进工作有关表彰奖励称号的城市、村镇、单位、家庭、学校和个人，有弄虚作假等行为或者文明水平明显下降的", "由授予表彰奖励称号的单位取消其表彰奖励称号", .assignment⟩
theorem rule_641e3d33b94c_62 (e : Evidence) :
    applyRule check_641e3d33b94c_62 e = result check_641e3d33b94c_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_641e3d33b94c_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_641e3d33b94c_62.response = .yes :=
  triggered_iff check_641e3d33b94c_62 e
example : tests check_641e3d33b94c_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十八条（节选）　利用国有不可移动文物进行经营的，经营者应当从经营收入中提取一定比例上缴文物所在地设区的市或者县级人民政府文物行政部门用于文物保护，具体上缴数额由经营者与设区的市或者县级人民政府文物行政部门在签订使用文物安全责任书中约定。
完整前件与应办分支
-/
def check_9a7551d8aa07_38 : Rule :=
  ⟨"利用国有不可移动文物进行经营的", "经营者应当从经营收入中提取一定比例上缴文物所在地设区的市或者县级人民政府文物行政部门用于文物保护，具体上缴数额由经营者与设区的市或者县级人民政府文物行政部门在签订使用文物安全责任书中约定", .duty⟩
theorem rule_9a7551d8aa07_38 (e : Evidence) :
    applyRule check_9a7551d8aa07_38 e = result check_9a7551d8aa07_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a7551d8aa07_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a7551d8aa07_38.response = .yes :=
  triggered_iff check_9a7551d8aa07_38 e
example : tests check_9a7551d8aa07_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十七条（节选）　新型墙体材料无国家或者行业质量标准的，自治区市场监督管理部门应当组织制定地方标准。
完整前件与应办分支
-/
def check_e11178799758_17 : Rule :=
  ⟨"新型墙体材料无国家或者行业质量标准的", "自治区市场监督管理部门应当组织制定地方标准", .duty⟩
theorem rule_e11178799758_17 (e : Evidence) :
    applyRule check_e11178799758_17 e = result check_e11178799758_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e11178799758_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e11178799758_17.response = .yes :=
  triggered_iff check_e11178799758_17 e
example : tests check_e11178799758_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十二条（节选）　违反本条例第九条第一款规定，擅自新建粘土砖生产企业或者生产线的，由县级以上市场监督管理部门或者有关部门依法查处。
完整前件与指定办理分支
-/
def check_e11178799758_22 : Rule :=
  ⟨"违反本条例第九条第一款规定，擅自新建粘土砖生产企业或者生产线的", "由县级以上市场监督管理部门或者有关部门依法查处", .assignment⟩
theorem rule_e11178799758_22 (e : Evidence) :
    applyRule check_e11178799758_22 e = result check_e11178799758_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e11178799758_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e11178799758_22.response = .yes :=
  triggered_iff check_e11178799758_22 e
example : tests check_e11178799758_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十三条（节选）　违反本条例第十条第一款、第三款规定，占用耕地、林地建窑烧砖或者在耕地、林地上取土制砖或者原有粘土砖生产企业擅自扩大粘土采掘用地范围的，由县级以上自然资源行政主管部门依法查处。
完整前件与指定办理分支
-/
def check_e11178799758_23 : Rule :=
  ⟨"违反本条例第十条第一款、第三款规定，占用耕地、林地建窑烧砖或者在耕地、林地上取土制砖或者原有粘土砖生产企业擅自扩大粘土采掘用地范围的", "由县级以上自然资源行政主管部门依法查处", .assignment⟩
theorem rule_e11178799758_23 (e : Evidence) :
    applyRule check_e11178799758_23 e = result check_e11178799758_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e11178799758_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e11178799758_23.response = .yes :=
  triggered_iff check_e11178799758_23 e
example : tests check_e11178799758_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十四条（节选）　公益性旅游公共服务基础设施建设用地，符合国家划拨用地规定的，可以以划拨方式取得。
完整前件与可选分支
-/
def check_568236a136d9_14 : Rule :=
  ⟨"公益性旅游公共服务基础设施建设用地，符合国家划拨用地规定的", "可以以划拨方式取得", .option⟩
theorem rule_568236a136d9_14 (e : Evidence) :
    applyRule check_568236a136d9_14 e = result check_568236a136d9_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_14.response = .yes :=
  triggered_iff check_568236a136d9_14 e
example : tests check_568236a136d9_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十七条（节选）　国有旅游资源经营权依法出让的，应当遵循公开、公平和公正的原则，通过拍卖、招标等方式进行。
完整前件与应办分支
-/
def check_568236a136d9_27 : Rule :=
  ⟨"国有旅游资源经营权依法出让的", "应当遵循公开、公平和公正的原则，通过拍卖、招标等方式进行", .duty⟩
theorem rule_568236a136d9_27 (e : Evidence) :
    applyRule check_568236a136d9_27 e = result check_568236a136d9_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_27.response = .yes :=
  triggered_iff check_568236a136d9_27 e
example : tests check_568236a136d9_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十九条（节选）　利用民族文化资源开展旅游经营的，应当保持、传承其民族特色和传统。
完整前件与应办分支
-/
def check_568236a136d9_29 : Rule :=
  ⟨"利用民族文化资源开展旅游经营的", "应当保持、传承其民族特色和传统", .duty⟩
theorem rule_568236a136d9_29 (e : Evidence) :
    applyRule check_568236a136d9_29 e = result check_568236a136d9_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_29.response = .yes :=
  triggered_iff check_568236a136d9_29 e
example : tests check_568236a136d9_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十九条（节选）　未取得质量标准等级的，不得使用或者变相使用相关质量标准等级的称谓和标识从事经营活动。
完整前件与禁止分支
-/
def check_568236a136d9_39 : Rule :=
  ⟨"未取得质量标准等级的", "不得使用或者变相使用相关质量标准等级的称谓和标识从事经营活动", .ban⟩
theorem rule_568236a136d9_39 (e : Evidence) :
    applyRule check_568236a136d9_39 e = result check_568236a136d9_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_39.response = .yes :=
  triggered_iff check_568236a136d9_39 e
example : tests check_568236a136d9_39 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十条（节选）　以俱乐部、车友会、协会以及其他形式召集旅游者的单位和个人，未取得旅行社业务经营许可的，不得经营旅行社业务。
完整前件与禁止分支
-/
def check_568236a136d9_40 : Rule :=
  ⟨"以俱乐部、车友会、协会以及其他形式召集旅游者的单位和个人，未取得旅行社业务经营许可的", "不得经营旅行社业务", .ban⟩
theorem rule_568236a136d9_40 (e : Evidence) :
    applyRule check_568236a136d9_40 e = result check_568236a136d9_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_40.response = .yes :=
  triggered_iff check_568236a136d9_40 e
example : tests check_568236a136d9_40 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十七条（节选）　免费开放确有困难的，应当实行价格优惠或者设立免费开放日，逐步实行免费开放。
完整前件与应办分支
-/
def check_568236a136d9_47 : Rule :=
  ⟨"免费开放确有困难的", "应当实行价格优惠或者设立免费开放日，逐步实行免费开放", .duty⟩
theorem rule_568236a136d9_47 (e : Evidence) :
    applyRule check_568236a136d9_47 e = result check_568236a136d9_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_47.response = .yes :=
  triggered_iff check_568236a136d9_47 e
example : tests check_568236a136d9_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十八条（节选）　景区因出现停业、歇业、举办重大活动、场地出租、施工等影响旅游者正常旅游活动的，应当提前向当地人民政府旅游主管部门报告，并向社会公告。
完整前件与应办分支
-/
def check_568236a136d9_48 : Rule :=
  ⟨"景区因出现停业、歇业、举办重大活动、场地出租、施工等影响旅游者正常旅游活动的", "应当提前向当地人民政府旅游主管部门报告，并向社会公告", .duty⟩
theorem rule_568236a136d9_48 (e : Evidence) :
    applyRule check_568236a136d9_48 e = result check_568236a136d9_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_48.response = .yes :=
  triggered_iff check_568236a136d9_48 e
example : tests check_568236a136d9_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十一条（节选）　涉及由其他经营者提供服务的，还应当向旅游者提供该经营者的名称、许可证信息、经营地址、联系方式等信息。
完整前件与应办分支
-/
def check_568236a136d9_51 : Rule :=
  ⟨"涉及由其他经营者提供服务的", "还应当向旅游者提供该经营者的名称、许可证信息、经营地址、联系方式等信息", .duty⟩
theorem rule_568236a136d9_51 (e : Evidence) :
    applyRule check_568236a136d9_51 e = result check_568236a136d9_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_51.response = .yes :=
  triggered_iff check_568236a136d9_51 e
example : tests check_568236a136d9_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十四条（节选）　法律、行政法规对高风险旅游项目安全监管另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_568236a136d9_54 : Rule :=
  ⟨"法律、行政法规对高风险旅游项目安全监管另有规定的", "从其规定", .referral⟩
theorem rule_568236a136d9_54 (e : Evidence) :
    applyRule check_568236a136d9_54 e = result check_568236a136d9_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_568236a136d9_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_568236a136d9_54.response = .yes :=
  triggered_iff check_568236a136d9_54 e
example : tests check_568236a136d9_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十五条（节选）　通过申请批准或者招标、拍卖、挂牌方式取得无居民海岛使用权的，海岛使用申请人应当开展无居民海岛使用项目论证。
完整前件与应办分支
-/
def check_33235bf33820_15 : Rule :=
  ⟨"通过申请批准或者招标、拍卖、挂牌方式取得无居民海岛使用权的", "海岛使用申请人应当开展无居民海岛使用项目论证", .duty⟩
theorem rule_33235bf33820_15 (e : Evidence) :
    applyRule check_33235bf33820_15 e = result check_33235bf33820_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33235bf33820_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33235bf33820_15.response = .yes :=
  triggered_iff check_33235bf33820_15 e
example : tests check_33235bf33820_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十七条（节选）　无居民海岛及其周边海域生态环境已经受损的或者施工过程中可能受损的，具体方案还应当包括生态修复的主要措施。
完整前件与应办分支
-/
def check_33235bf33820_17 : Rule :=
  ⟨"无居民海岛及其周边海域生态环境已经受损的或者施工过程中可能受损的", "具体方案还应当包括生态修复的主要措施", .duty⟩
theorem rule_33235bf33820_17 (e : Evidence) :
    applyRule check_33235bf33820_17 e = result check_33235bf33820_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33235bf33820_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33235bf33820_17.response = .yes :=
  triggered_iff check_33235bf33820_17 e
example : tests check_33235bf33820_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十八条（节选）　单位和个人在公示期内对无居民海岛使用权申请有异议的，受理无居民海岛使用权申请的沿海设区的市、县级人民政府海洋主管部门应当在七个工作日内予以复核，并将复核结果以及对复核结果不服享有要求听证的权利书面告知异议人和无居民海岛使用权申请人。
完整前件与应办分支
-/
def check_33235bf33820_18 : Rule :=
  ⟨"单位和个人在公示期内对无居民海岛使用权申请有异议的", "受理无居民海岛使用权申请的沿海设区的市、县级人民政府海洋主管部门应当在七个工作日内予以复核，并将复核结果以及对复核结果不服享有要求听证的权利书面告知异议人和无居民海岛使用权申请人", .duty⟩
theorem rule_33235bf33820_18 (e : Evidence) :
    applyRule check_33235bf33820_18 e = result check_33235bf33820_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33235bf33820_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33235bf33820_18.response = .yes :=
  triggered_iff check_33235bf33820_18 e
example : tests check_33235bf33820_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十条（节选）　通过招标、拍卖、挂牌方式出让无居民海岛使用权的项目用岛，按照国家有关投资管理规定需要办理审批、核准手续的，沿海设区的市、县级人民政府海洋主管部门应当会同同级人民政府投资主管部门将有关投资管理要求纳入无居民海岛使用权出让方案。
完整前件与应办分支
-/
def check_33235bf33820_20 : Rule :=
  ⟨"通过招标、拍卖、挂牌方式出让无居民海岛使用权的项目用岛，按照国家有关投资管理规定需要办理审批、核准手续的", "沿海设区的市、县级人民政府海洋主管部门应当会同同级人民政府投资主管部门将有关投资管理要求纳入无居民海岛使用权出让方案", .duty⟩
theorem rule_33235bf33820_20 (e : Evidence) :
    applyRule check_33235bf33820_20 e = result check_33235bf33820_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33235bf33820_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33235bf33820_20.response = .yes :=
  triggered_iff check_33235bf33820_20 e
example : tests check_33235bf33820_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十八条（节选）　逾期未修复的，由沿海县级以上人民政府海洋主管部门代履行或者委托没有利害关系的第三人代履行，代履行的费用由当事人承担。
完整前件与指定办理分支
-/
def check_33235bf33820_38 : Rule :=
  ⟨"逾期未修复的", "由沿海县级以上人民政府海洋主管部门代履行或者委托没有利害关系的第三人代履行，代履行的费用由当事人承担", .assignment⟩
theorem rule_33235bf33820_38 (e : Evidence) :
    applyRule check_33235bf33820_38 e = result check_33235bf33820_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33235bf33820_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33235bf33820_38.response = .yes :=
  triggered_iff check_33235bf33820_38 e
example : tests check_33235bf33820_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十条（节选）　产生有害干扰的，应当立即停止使用。
完整前件与应办分支
-/
def check_1b91ffc9bf2c_20 : Rule :=
  ⟨"产生有害干扰的", "应当立即停止使用", .duty⟩
theorem rule_1b91ffc9bf2c_20 (e : Evidence) :
    applyRule check_1b91ffc9bf2c_20 e = result check_1b91ffc9bf2c_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b91ffc9bf2c_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b91ffc9bf2c_20.response = .yes :=
  triggered_iff check_1b91ffc9bf2c_20 e
example : tests check_1b91ffc9bf2c_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十条（节选）　选举期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票并向村民选举委员会提出申请。
完整前件与可选分支
-/
def check_94fa0fd9c1e6_20 : Rule :=
  ⟨"选举期间外出不能参加投票的", "可以书面委托本村有选举权的近亲属或者其他村民代为投票并向村民选举委员会提出申请", .option⟩
theorem rule_94fa0fd9c1e6_20 (e : Evidence) :
    applyRule check_94fa0fd9c1e6_20 e = result check_94fa0fd9c1e6_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94fa0fd9c1e6_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94fa0fd9c1e6_20.response = .yes :=
  triggered_iff check_94fa0fd9c1e6_20 e
example : tests check_94fa0fd9c1e6_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十五条（节选）　得票数相同而不能确定当选人的，应当在三日内就得票数相同的候选人再次投票，以得票多者当选。
完整前件与应办分支
-/
def check_94fa0fd9c1e6_25 : Rule :=
  ⟨"得票数相同而不能确定当选人的", "应当在三日内就得票数相同的候选人再次投票，以得票多者当选", .duty⟩
theorem rule_94fa0fd9c1e6_25 (e : Evidence) :
    applyRule check_94fa0fd9c1e6_25 e = result check_94fa0fd9c1e6_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94fa0fd9c1e6_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94fa0fd9c1e6_25.response = .yes :=
  triggered_iff check_94fa0fd9c1e6_25 e
example : tests check_94fa0fd9c1e6_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十六条（节选）　当选人数不足三人不能组成新一届村民委员会的，应当在十日之内召开村民会议就不足的名额另行选举。
完整前件与应办分支
-/
def check_94fa0fd9c1e6_26 : Rule :=
  ⟨"当选人数不足三人不能组成新一届村民委员会的", "应当在十日之内召开村民会议就不足的名额另行选举", .duty⟩
theorem rule_94fa0fd9c1e6_26 (e : Evidence) :
    applyRule check_94fa0fd9c1e6_26 e = result check_94fa0fd9c1e6_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94fa0fd9c1e6_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94fa0fd9c1e6_26.response = .yes :=
  triggered_iff check_94fa0fd9c1e6_26 e
example : tests check_94fa0fd9c1e6_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十八条（节选）　因各种原因造成村民委员会选举结果无效或者需要重新选举的，应当在宣布选举结果无效之日起九十日内进行。
完整前件与应办分支
-/
def check_94fa0fd9c1e6_28 : Rule :=
  ⟨"因各种原因造成村民委员会选举结果无效或者需要重新选举的", "应当在宣布选举结果无效之日起九十日内进行", .duty⟩
theorem rule_94fa0fd9c1e6_28 (e : Evidence) :
    applyRule check_94fa0fd9c1e6_28 e = result check_94fa0fd9c1e6_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94fa0fd9c1e6_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94fa0fd9c1e6_28.response = .yes :=
  triggered_iff check_94fa0fd9c1e6_28 e
example : tests check_94fa0fd9c1e6_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十五条（节选）　在林区成片造林或者工程造林的，应当同时配套建设森林防火设施。
完整前件与应办分支
-/
def check_5b45c14116b7_15 : Rule :=
  ⟨"在林区成片造林或者工程造林的", "应当同时配套建设森林防火设施", .duty⟩
theorem rule_5b45c14116b7_15 (e : Evidence) :
    applyRule check_5b45c14116b7_15 e = result check_5b45c14116b7_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b45c14116b7_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b45c14116b7_15.response = .yes :=
  triggered_iff check_5b45c14116b7_15 e
example : tests check_5b45c14116b7_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十八条（节选）　经批准野外用火的，用火所在地的乡镇人民政府、街道办事处应当加强监管。
完整前件与应办分支
-/
def check_5b45c14116b7_28 : Rule :=
  ⟨"经批准野外用火的", "用火所在地的乡镇人民政府、街道办事处应当加强监管", .duty⟩
theorem rule_5b45c14116b7_28 (e : Evidence) :
    applyRule check_5b45c14116b7_28 e = result check_5b45c14116b7_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b45c14116b7_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b45c14116b7_28.response = .yes :=
  triggered_iff check_5b45c14116b7_28 e
example : tests check_5b45c14116b7_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十四条（节选）　利用水利工程管理范围内的水土资源发展多种经营的，应当确保水利工程安全，保持水利工程原有功能、生态环境和水质符合国家标准。
完整前件与应办分支
-/
def check_2a70b631d5a6_24 : Rule :=
  ⟨"利用水利工程管理范围内的水土资源发展多种经营的", "应当确保水利工程安全，保持水利工程原有功能、生态环境和水质符合国家标准", .duty⟩
theorem rule_2a70b631d5a6_24 (e : Evidence) :
    applyRule check_2a70b631d5a6_24 e = result check_2a70b631d5a6_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a70b631d5a6_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a70b631d5a6_24.response = .yes :=
  triggered_iff check_2a70b631d5a6_24 e
example : tests check_2a70b631d5a6_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074ce81438fd
原文节选
第十四条（节选）　决定批准的，应当同时签发设立专用水文测站申请批准文件。
完整前件与应办分支
-/
def check_11b53b821def_14 : Rule :=
  ⟨"决定批准的", "应当同时签发设立专用水文测站申请批准文件", .duty⟩
theorem rule_11b53b821def_14 (e : Evidence) :
    applyRule check_11b53b821def_14 e = result check_11b53b821def_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11b53b821def_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11b53b821def_14.response = .yes :=
  triggered_iff check_11b53b821def_14 e
example : tests check_11b53b821def_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十一条（节选）　负责水路运输管理的部门在日常监督检查中，发现经营者未备案的，应当主动采集经营者的相关信息，告知其办理备案的规定。
完整前件与应办分支
-/
def check_df6a4cf76645_11 : Rule :=
  ⟨"负责水路运输管理的部门在日常监督检查中，发现经营者未备案的", "应当主动采集经营者的相关信息，告知其办理备案的规定", .duty⟩
theorem rule_df6a4cf76645_11 (e : Evidence) :
    applyRule check_df6a4cf76645_11 e = result check_df6a4cf76645_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df6a4cf76645_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df6a4cf76645_11.response = .yes :=
  triggered_iff check_df6a4cf76645_11 e
example : tests check_df6a4cf76645_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十六条（节选）　从事载客十二人以下的客运船舶运输、乡镇客运渡船运输的经营者终止经营的，应当自终止经营之日起十日内告知原备案部门。
完整前件与应办分支
-/
def check_df6a4cf76645_16 : Rule :=
  ⟨"从事载客十二人以下的客运船舶运输、乡镇客运渡船运输的经营者终止经营的", "应当自终止经营之日起十日内告知原备案部门", .duty⟩
theorem rule_df6a4cf76645_16 (e : Evidence) :
    applyRule check_df6a4cf76645_16 e = result check_df6a4cf76645_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df6a4cf76645_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df6a4cf76645_16.response = .yes :=
  triggered_iff check_df6a4cf76645_16 e
example : tests check_df6a4cf76645_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十七条（节选）　申请的法律援助事项属于本自治区审理或者处理的，申请人也可以就近选择法律援助机构提出申请。
完整前件与可选分支
-/
def check_0418f6275e43_17 : Rule :=
  ⟨"申请的法律援助事项属于本自治区审理或者处理的", "申请人也可以就近选择法律援助机构提出申请", .option⟩
theorem rule_0418f6275e43_17 (e : Evidence) :
    applyRule check_0418f6275e43_17 e = result check_0418f6275e43_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0418f6275e43_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0418f6275e43_17.response = .yes :=
  triggered_iff check_0418f6275e43_17 e
example : tests check_0418f6275e43_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十九条（节选）　填写法律援助申请表、经济困难状况说明表确有困难的，可以由法律援助机构工作人员代为填写，申请人确认无误后签名或者按指印。
完整前件与可选分支
-/
def check_0418f6275e43_19 : Rule :=
  ⟨"填写法律援助申请表、经济困难状况说明表确有困难的", "可以由法律援助机构工作人员代为填写，申请人确认无误后签名或者按指印", .option⟩
theorem rule_0418f6275e43_19 (e : Evidence) :
    applyRule check_0418f6275e43_19 e = result check_0418f6275e43_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0418f6275e43_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0418f6275e43_19.response = .yes :=
  triggered_iff check_0418f6275e43_19 e
example : tests check_0418f6275e43_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十二条（节选）　受援人凭法律援助机构提供的有效文件申请办理公证、司法鉴定的，公证机构、司法鉴定机构受理后应当减收或者免收公证费用、司法鉴定费用。
完整前件与应办分支
-/
def check_0418f6275e43_32 : Rule :=
  ⟨"受援人凭法律援助机构提供的有效文件申请办理公证、司法鉴定的", "公证机构、司法鉴定机构受理后应当减收或者免收公证费用、司法鉴定费用", .duty⟩
theorem rule_0418f6275e43_32 (e : Evidence) :
    applyRule check_0418f6275e43_32 e = result check_0418f6275e43_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0418f6275e43_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0418f6275e43_32.response = .yes :=
  triggered_iff check_0418f6275e43_32 e
example : tests check_0418f6275e43_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十八条（节选）　县级以上人民政府司法行政部门在法治宣传教育工作监督检查中，发现有关单位未按照本条例规定履行法治宣传教育工作职责的，应当发出普法提示函或者建议书，及时通报其主管单位。
完整前件与应办分支
-/
def check_577d70d66d58_48 : Rule :=
  ⟨"县级以上人民政府司法行政部门在法治宣传教育工作监督检查中，发现有关单位未按照本条例规定履行法治宣传教育工作职责的", "应当发出普法提示函或者建议书，及时通报其主管单位", .duty⟩
theorem rule_577d70d66d58_48 (e : Evidence) :
    applyRule check_577d70d66d58_48 e = result check_577d70d66d58_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_577d70d66d58_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_577d70d66d58_48.response = .yes :=
  triggered_iff check_577d70d66d58_48 e
example : tests check_577d70d66d58_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十七条（节选）　接到海上搜寻救助任务指令的单位，有正当理由不能立即执行的，应当及时向下达海上搜寻救助指令的单位报告。
完整前件与应办分支
-/
def check_2042e8c3318b_17 : Rule :=
  ⟨"接到海上搜寻救助任务指令的单位，有正当理由不能立即执行的", "应当及时向下达海上搜寻救助指令的单位报告", .duty⟩
theorem rule_2042e8c3318b_17 (e : Evidence) :
    applyRule check_2042e8c3318b_17 e = result check_2042e8c3318b_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2042e8c3318b_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2042e8c3318b_17.response = .yes :=
  triggered_iff check_2042e8c3318b_17 e
example : tests check_2042e8c3318b_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十九条（节选）　确需退出的，必须报经负责指挥的海上搜寻救助机构批准。
完整前件与应办分支
-/
def check_2042e8c3318b_19 : Rule :=
  ⟨"确需退出的", "必须报经负责指挥的海上搜寻救助机构批准", .duty⟩
theorem rule_2042e8c3318b_19 (e : Evidence) :
    applyRule check_2042e8c3318b_19 e = result check_2042e8c3318b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2042e8c3318b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2042e8c3318b_19.response = .yes :=
  triggered_iff check_2042e8c3318b_19 e
example : tests check_2042e8c3318b_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第二十三条（节选）　救助方对遇险船舶、设施、民用航空器和其他财产进行救助的，按照《中华人民共和国海商法》等有关法律法规的规定获得报酬或者补偿。
完整前件与适用依据分支
-/
def check_2042e8c3318b_23 : Rule :=
  ⟨"救助方对遇险船舶、设施、民用航空器和其他财产进行救助的", "按照《中华人民共和国海商法》等有关法律法规的规定获得报酬或者补偿", .referral⟩
theorem rule_2042e8c3318b_23 (e : Evidence) :
    applyRule check_2042e8c3318b_23 e = result check_2042e8c3318b_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2042e8c3318b_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2042e8c3318b_23.response = .yes :=
  triggered_iff check_2042e8c3318b_23 e
example : tests check_2042e8c3318b_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第九条（节选）　海洋功能区划依照国家有关规定定期修改的，应当按照原编制审核批准程序进行。
完整前件与应办分支
-/
def check_ed6d36e39005_9 : Rule :=
  ⟨"海洋功能区划依照国家有关规定定期修改的", "应当按照原编制审核批准程序进行", .duty⟩
theorem rule_ed6d36e39005_9 (e : Evidence) :
    applyRule check_ed6d36e39005_9 e = result check_ed6d36e39005_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_9.response = .yes :=
  triggered_iff check_ed6d36e39005_9 e
example : tests check_ed6d36e39005_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十三条（节选）　用海项目按照国家有关投资管理规定需要办理审批、核准手续的，用海申请人应当在项目审批、核准前向海洋行政主管部门提出海域使用申请，取得用海预审意见。
完整前件与应办分支
-/
def check_ed6d36e39005_13 : Rule :=
  ⟨"用海项目按照国家有关投资管理规定需要办理审批、核准手续的", "用海申请人应当在项目审批、核准前向海洋行政主管部门提出海域使用申请，取得用海预审意见", .duty⟩
theorem rule_ed6d36e39005_13 (e : Evidence) :
    applyRule check_ed6d36e39005_13 e = result check_ed6d36e39005_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_13.response = .yes :=
  triggered_iff check_ed6d36e39005_13 e
example : tests check_ed6d36e39005_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十四条（节选）　单位和个人需要使用海域的，应当向海域所在地的县级以上人民政府海洋行政主管部门提出海域使用申请，并提交申请书、海域使用论证材料、资信证明等法律、法规规定的书面材料。
完整前件与应办分支
-/
def check_ed6d36e39005_14 : Rule :=
  ⟨"单位和个人需要使用海域的", "应当向海域所在地的县级以上人民政府海洋行政主管部门提出海域使用申请，并提交申请书、海域使用论证材料、资信证明等法律、法规规定的书面材料", .duty⟩
theorem rule_ed6d36e39005_14 (e : Evidence) :
    applyRule check_ed6d36e39005_14 e = result check_ed6d36e39005_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_14.response = .yes :=
  triggered_iff check_ed6d36e39005_14 e
example : tests check_ed6d36e39005_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十五条（节选）　单位和个人在公示期限内对海域使用申请有异议的，沿海县级以上人民政府海洋行政主管部门应当在七日内予以复核，并将复核结果书面告知异议人。
完整前件与应办分支
-/
def check_ed6d36e39005_15 : Rule :=
  ⟨"单位和个人在公示期限内对海域使用申请有异议的", "沿海县级以上人民政府海洋行政主管部门应当在七日内予以复核，并将复核结果书面告知异议人", .duty⟩
theorem rule_ed6d36e39005_15 (e : Evidence) :
    applyRule check_ed6d36e39005_15 e = result check_ed6d36e39005_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_15.response = .yes :=
  triggered_iff check_ed6d36e39005_15 e
example : tests check_ed6d36e39005_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第十九条（节选）　通过招标、拍卖、挂牌方式出让海域使用权的项目用海，按照国家有关投资管理规定需要办理审批、核准手续的，沿海设区的市、县级人民政府海洋行政主管部门应当会同同级人民政府投资主管部门将有关投资管理要求纳入海域使用权出让方案。
完整前件与应办分支
-/
def check_ed6d36e39005_19 : Rule :=
  ⟨"通过招标、拍卖、挂牌方式出让海域使用权的项目用海，按照国家有关投资管理规定需要办理审批、核准手续的", "沿海设区的市、县级人民政府海洋行政主管部门应当会同同级人民政府投资主管部门将有关投资管理要求纳入海域使用权出让方案", .duty⟩
theorem rule_ed6d36e39005_19 (e : Evidence) :
    applyRule check_ed6d36e39005_19 e = result check_ed6d36e39005_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_19.response = .yes :=
  triggered_iff check_ed6d36e39005_19 e
example : tests check_ed6d36e39005_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十条（节选）　海域使用权通过招标、拍卖、挂牌方式出让的，应当委托具有相应资质的评估机构对拟出让的海域使用权进行价值评估，并确定出让底价。
完整前件与应办分支
-/
def check_ed6d36e39005_20 : Rule :=
  ⟨"海域使用权通过招标、拍卖、挂牌方式出让的", "应当委托具有相应资质的评估机构对拟出让的海域使用权进行价值评估，并确定出让底价", .duty⟩
theorem rule_ed6d36e39005_20 (e : Evidence) :
    applyRule check_ed6d36e39005_20 e = result check_ed6d36e39005_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_20.response = .yes :=
  triggered_iff check_ed6d36e39005_20 e
example : tests check_ed6d36e39005_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二十九条（节选）　海域使用权人用海需要办理建设工程规划许可、施工许可等手续的，可以凭海域使用权证书申请办理。
完整前件与可选分支
-/
def check_ed6d36e39005_29 : Rule :=
  ⟨"海域使用权人用海需要办理建设工程规划许可、施工许可等手续的", "可以凭海域使用权证书申请办理", .option⟩
theorem rule_ed6d36e39005_29 (e : Evidence) :
    applyRule check_ed6d36e39005_29 e = result check_ed6d36e39005_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_29.response = .yes :=
  triggered_iff check_ed6d36e39005_29 e
example : tests check_ed6d36e39005_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十二条（节选）　因公共利益或者国家安全的需要，原批准用海的人民政府依法提前收回海域使用权的，应当依法给予海域使用权人相应的补偿。
完整前件与应办分支
-/
def check_ed6d36e39005_32 : Rule :=
  ⟨"因公共利益或者国家安全的需要，原批准用海的人民政府依法提前收回海域使用权的", "应当依法给予海域使用权人相应的补偿", .duty⟩
theorem rule_ed6d36e39005_32 (e : Evidence) :
    applyRule check_ed6d36e39005_32 e = result check_ed6d36e39005_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_32.response = .yes :=
  triggered_iff check_ed6d36e39005_32 e
example : tests check_ed6d36e39005_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十三条（节选）　办理协议出让土地手续的，应当补缴土地使用权出让金。
完整前件与应办分支
-/
def check_ed6d36e39005_33 : Rule :=
  ⟨"办理协议出让土地手续的", "应当补缴土地使用权出让金", .duty⟩
theorem rule_ed6d36e39005_33 (e : Evidence) :
    applyRule check_ed6d36e39005_33 e = result check_ed6d36e39005_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6d36e39005_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6d36e39005_33.response = .yes :=
  triggered_iff check_ed6d36e39005_33 e
example : tests check_ed6d36e39005_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第七条（节选）　没有相关标准的，应当符合商品或者服务明示的标准和社会普遍公认的质量、安全、卫生要求。
完整前件与应办分支
-/
def check_806d2f66e240_7 : Rule :=
  ⟨"没有相关标准的", "应当符合商品或者服务明示的标准和社会普遍公认的质量、安全、卫生要求", .duty⟩
theorem rule_806d2f66e240_7 (e : Evidence) :
    applyRule check_806d2f66e240_7 e = result check_806d2f66e240_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_806d2f66e240_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_806d2f66e240_7.response = .yes :=
  triggered_iff check_806d2f66e240_7 e
example : tests check_806d2f66e240_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十二条（节选）　因经营场地、设施、设备不完善或者经营者疏于防范，致使消费者本人或者他人的人身、财产受到损害的，经营者应当依法承担民事责任。
完整前件与应办分支
-/
def check_806d2f66e240_12 : Rule :=
  ⟨"因经营场地、设施、设备不完善或者经营者疏于防范，致使消费者本人或者他人的人身、财产受到损害的", "经营者应当依法承担民事责任", .duty⟩
theorem rule_806d2f66e240_12 (e : Evidence) :
    applyRule check_806d2f66e240_12 e = result check_806d2f66e240_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_806d2f66e240_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_806d2f66e240_12.response = .yes :=
  triggered_iff check_806d2f66e240_12 e
example : tests check_806d2f66e240_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第十三条（节选）　采取商品召回措施的，经营者应当承担消费者因商品被召回支出的必要费用。
完整前件与应办分支
-/
def check_806d2f66e240_13 : Rule :=
  ⟨"采取商品召回措施的", "经营者应当承担消费者因商品被召回支出的必要费用", .duty⟩
theorem rule_806d2f66e240_13 (e : Evidence) :
    applyRule check_806d2f66e240_13 e = result check_806d2f66e240_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_806d2f66e240_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_806d2f66e240_13.response = .yes :=
  triggered_iff check_806d2f66e240_13 e
example : tests check_806d2f66e240_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十九条（节选）　中介服务经营者以虚假信息误导消费者或者其他欺骗手段损害消费者权益的，应当退还消费者所付全部费用，并依法承担民事责任。
完整前件与应办分支
-/
def check_806d2f66e240_39 : Rule :=
  ⟨"中介服务经营者以虚假信息误导消费者或者其他欺骗手段损害消费者权益的", "应当退还消费者所付全部费用，并依法承担民事责任", .duty⟩
theorem rule_806d2f66e240_39 (e : Evidence) :
    applyRule check_806d2f66e240_39 e = result check_806d2f66e240_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_806d2f66e240_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_806d2f66e240_39.response = .yes :=
  triggered_iff check_806d2f66e240_39 e
example : tests check_806d2f66e240_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第七条（节选）　因建设需要占用渔港水域、岸线、渔港后勤用地或者设施、围垦渔港水域浅海滩涂的，应当经自治区人民政府渔业行政主管部门审核同意后，报渔港原认定机关批准。
完整前件与应办分支
-/
def check_ea0fab5e7bb2_7 : Rule :=
  ⟨"因建设需要占用渔港水域、岸线、渔港后勤用地或者设施、围垦渔港水域浅海滩涂的", "应当经自治区人民政府渔业行政主管部门审核同意后，报渔港原认定机关批准", .duty⟩
theorem rule_ea0fab5e7bb2_7 (e : Evidence) :
    applyRule check_ea0fab5e7bb2_7 e = result check_ea0fab5e7bb2_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea0fab5e7bb2_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea0fab5e7bb2_7.response = .yes :=
  triggered_iff check_ea0fab5e7bb2_7 e
example : tests check_ea0fab5e7bb2_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十二条（节选）　从事渔业船舶设计、建造、修理的，应当具备相应的设施和技术条件。
完整前件与应办分支
-/
def check_ea0fab5e7bb2_22 : Rule :=
  ⟨"从事渔业船舶设计、建造、修理的", "应当具备相应的设施和技术条件", .duty⟩
theorem rule_ea0fab5e7bb2_22 (e : Evidence) :
    applyRule check_ea0fab5e7bb2_22 e = result check_ea0fab5e7bb2_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea0fab5e7bb2_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea0fab5e7bb2_22.response = .yes :=
  triggered_iff check_ea0fab5e7bb2_22 e
example : tests check_ea0fab5e7bb2_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第十八条（节选）　临时使用港口岸线的，应当经港口所在地的港口行政管理部门同意。
完整前件与应办分支
-/
def check_e68db408a5d3_18 : Rule :=
  ⟨"临时使用港口岸线的", "应当经港口所在地的港口行政管理部门同意", .duty⟩
theorem rule_e68db408a5d3_18 (e : Evidence) :
    applyRule check_e68db408a5d3_18 e = result check_e68db408a5d3_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e68db408a5d3_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e68db408a5d3_18.response = .yes :=
  triggered_iff check_e68db408a5d3_18 e
example : tests check_e68db408a5d3_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第八条（节选）　对生活确有困难的，应当帮助解决就业或者提供基本的生活保障。
完整前件与应办分支
-/
def check_7f50d9566151_8 : Rule :=
  ⟨"对生活确有困难的", "应当帮助解决就业或者提供基本的生活保障", .duty⟩
theorem rule_7f50d9566151_8 (e : Evidence) :
    applyRule check_7f50d9566151_8 e = result check_7f50d9566151_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f50d9566151_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f50d9566151_8.response = .yes :=
  triggered_iff check_7f50d9566151_8 e
example : tests check_7f50d9566151_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十二条（节选）　逾期不采取补救措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
完整前件与可选分支
-/
def check_7f50d9566151_72 : Rule :=
  ⟨"逾期不采取补救措施的", "环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担", .option⟩
theorem rule_7f50d9566151_72 (e : Evidence) :
    applyRule check_7f50d9566151_72 e = result check_7f50d9566151_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f50d9566151_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f50d9566151_72.response = .yes :=
  triggered_iff check_7f50d9566151_72 e
example : tests check_7f50d9566151_72 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十一条（节选）　以营利为目的储存烟草制品的，应当持有当地进货的有效证明。
完整前件与应办分支
-/
def check_4d61dcf6cbba_21 : Rule :=
  ⟨"以营利为目的储存烟草制品的", "应当持有当地进货的有效证明", .duty⟩
theorem rule_4d61dcf6cbba_21 (e : Evidence) :
    applyRule check_4d61dcf6cbba_21 e = result check_4d61dcf6cbba_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d61dcf6cbba_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d61dcf6cbba_21.response = .yes :=
  triggered_iff check_4d61dcf6cbba_21 e
example : tests check_4d61dcf6cbba_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二十二条（节选）　在本自治区行政区域内运输烟叶的，必须凭自治区烟草专卖行政主管部门核发的烟叶准运证通行。
完整前件与应办分支
-/
def check_4d61dcf6cbba_22 : Rule :=
  ⟨"在本自治区行政区域内运输烟叶的", "必须凭自治区烟草专卖行政主管部门核发的烟叶准运证通行", .duty⟩
theorem rule_4d61dcf6cbba_22 (e : Evidence) :
    applyRule check_4d61dcf6cbba_22 e = result check_4d61dcf6cbba_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d61dcf6cbba_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d61dcf6cbba_22.response = .yes :=
  triggered_iff check_4d61dcf6cbba_22 e
example : tests check_4d61dcf6cbba_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十八条（节选）　（四）烟叶种植者不按烟叶种植收购合同约定出售自产烟叶的，应当依法承担民事责任。
完整前件与应办分支
-/
def check_4d61dcf6cbba_38 : Rule :=
  ⟨"（四）烟叶种植者不按烟叶种植收购合同约定出售自产烟叶的", "应当依法承担民事责任", .duty⟩
theorem rule_4d61dcf6cbba_38 (e : Evidence) :
    applyRule check_4d61dcf6cbba_38 e = result check_4d61dcf6cbba_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d61dcf6cbba_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d61dcf6cbba_38.response = .yes :=
  triggered_iff check_4d61dcf6cbba_38 e
example : tests check_4d61dcf6cbba_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十五条（节选）　法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_4d61dcf6cbba_55 : Rule :=
  ⟨"法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_4d61dcf6cbba_55 (e : Evidence) :
    applyRule check_4d61dcf6cbba_55 e = result check_4d61dcf6cbba_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d61dcf6cbba_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d61dcf6cbba_55.response = .yes :=
  triggered_iff check_4d61dcf6cbba_55 e
example : tests check_4d61dcf6cbba_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第十四条（节选）　在本自治区行政区域内从事燃气经营活动的，应当依法取得燃气经营许可，并依照经营许可的区域、类别、期限和规模等从事燃气经营活动。
完整前件与应办分支
-/
def check_b298f7706940_14 : Rule :=
  ⟨"在本自治区行政区域内从事燃气经营活动的", "应当依法取得燃气经营许可，并依照经营许可的区域、类别、期限和规模等从事燃气经营活动", .duty⟩
theorem rule_b298f7706940_14 (e : Evidence) :
    applyRule check_b298f7706940_14 e = result check_b298f7706940_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b298f7706940_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b298f7706940_14.response = .yes :=
  triggered_iff check_b298f7706940_14 e
example : tests check_b298f7706940_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十八条（节选）　未送交的，燃气经营者应当通知燃气用户。
完整前件与应办分支
-/
def check_b298f7706940_28 : Rule :=
  ⟨"未送交的", "燃气经营者应当通知燃气用户", .duty⟩
theorem rule_b298f7706940_28 (e : Evidence) :
    applyRule check_b298f7706940_28 e = result check_b298f7706940_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b298f7706940_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b298f7706940_28.response = .yes :=
  triggered_iff check_b298f7706940_28 e
example : tests check_b298f7706940_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第三十一条（节选）　管道燃气经营者因燃气工程施工、设施设备检修等原因，确需降压、调整供气量或者暂停供气的，应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户。
完整前件与应办分支
-/
def check_b298f7706940_31 : Rule :=
  ⟨"管道燃气经营者因燃气工程施工、设施设备检修等原因，确需降压、调整供气量或者暂停供气的", "应当将作业时间和影响区域提前四十八小时予以公告或者书面通知燃气用户", .duty⟩
theorem rule_b298f7706940_31 (e : Evidence) :
    applyRule check_b298f7706940_31 e = result check_b298f7706940_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b298f7706940_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b298f7706940_31.response = .yes :=
  triggered_iff check_b298f7706940_31 e
example : tests check_b298f7706940_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第十九条（节选）　业主对公示内容提出异议的，首次业主大会会议筹备组应当予以复核并将复核结果告知提出异议的业主。
完整前件与应办分支
-/
def check_d2c63f5fc350_19 : Rule :=
  ⟨"业主对公示内容提出异议的", "首次业主大会会议筹备组应当予以复核并将复核结果告知提出异议的业主", .duty⟩
theorem rule_d2c63f5fc350_19 (e : Evidence) :
    applyRule check_d2c63f5fc350_19 e = result check_d2c63f5fc350_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_19.response = .yes :=
  triggered_iff check_d2c63f5fc350_19 e
example : tests check_d2c63f5fc350_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十六条（节选）　业主大会会议筹备组、业主委员会提交的业主大会议事规则草案内容与示范文本内容不一致的，应当在提请业主大会会议表决前以醒目方式将不一致的内容进行公示和说明。
完整前件与应办分支
-/
def check_d2c63f5fc350_26 : Rule :=
  ⟨"业主大会会议筹备组、业主委员会提交的业主大会议事规则草案内容与示范文本内容不一致的", "应当在提请业主大会会议表决前以醒目方式将不一致的内容进行公示和说明", .duty⟩
theorem rule_d2c63f5fc350_26 (e : Evidence) :
    applyRule check_d2c63f5fc350_26 e = result check_d2c63f5fc350_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_26.response = .yes :=
  triggered_iff check_d2c63f5fc350_26 e
example : tests check_d2c63f5fc350_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第二十七条（节选）　业主大会会议筹备组、业主委员会提交的管理规约草案内容与示范文本内容不一致的，应当在提请业主大会会议表决前以醒目方式将不一致的内容进行公示和说明。
完整前件与应办分支
-/
def check_d2c63f5fc350_27 : Rule :=
  ⟨"业主大会会议筹备组、业主委员会提交的管理规约草案内容与示范文本内容不一致的", "应当在提请业主大会会议表决前以醒目方式将不一致的内容进行公示和说明", .duty⟩
theorem rule_d2c63f5fc350_27 (e : Evidence) :
    applyRule check_d2c63f5fc350_27 e = result check_d2c63f5fc350_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_27.response = .yes :=
  triggered_iff check_d2c63f5fc350_27 e
example : tests check_d2c63f5fc350_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十一条（节选）　分期建设的物业，前期未配置足额物业服务用房的，建设单位应当在前期物业服务合同备案时按照本条例第五十条第二款规定划出相应面积的房屋，临时替代物业服务用房。
完整前件与应办分支
-/
def check_d2c63f5fc350_51 : Rule :=
  ⟨"分期建设的物业，前期未配置足额物业服务用房的", "建设单位应当在前期物业服务合同备案时按照本条例第五十条第二款规定划出相应面积的房屋，临时替代物业服务用房", .duty⟩
theorem rule_d2c63f5fc350_51 (e : Evidence) :
    applyRule check_d2c63f5fc350_51 e = result check_d2c63f5fc350_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c63f5fc350_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c63f5fc350_51.response = .yes :=
  triggered_iff check_d2c63f5fc350_51 e
example : tests check_d2c63f5fc350_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
