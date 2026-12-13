import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十七条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的，可以邀请有关方面的代表和专家到会，发表意见。
完整前件与可选分支
-/
def check_04048ecbfdd0_27 : Rule :=
  ⟨"专门委员会审议议案和有关报告，涉及专门性问题的", "可以邀请有关方面的代表和专家到会，发表意见", .option⟩
theorem rule_04048ecbfdd0_27 (e : Evidence) :
    applyRule check_04048ecbfdd0_27 e = result check_04048ecbfdd0_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_04048ecbfdd0_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_04048ecbfdd0_27.response = .yes :=
  triggered_iff check_04048ecbfdd0_27 e
example : tests check_04048ecbfdd0_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十六条（节选）　申请人提交的申请材料齐全，符合法定形式，行政管理部门能够当场作出决定的，应当当场作出书面决定或者颁发证照。
完整前件与应办分支
-/
def check_f9422a839238_26 : Rule :=
  ⟨"申请人提交的申请材料齐全，符合法定形式，行政管理部门能够当场作出决定的", "应当当场作出书面决定或者颁发证照", .duty⟩
theorem rule_f9422a839238_26 (e : Evidence) :
    applyRule check_f9422a839238_26 e = result check_f9422a839238_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9422a839238_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9422a839238_26.response = .yes :=
  triggered_iff check_f9422a839238_26 e
example : tests check_f9422a839238_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十八条（节选）　对收取其他费用的，企业有权拒绝缴纳。
完整前件与行权分支
-/
def check_f9422a839238_38 : Rule :=
  ⟨"对收取其他费用的", "企业有权拒绝缴纳", .right⟩
theorem rule_f9422a839238_38 (e : Evidence) :
    applyRule check_f9422a839238_38 e = result check_f9422a839238_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9422a839238_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9422a839238_38.response = .yes :=
  triggered_iff check_f9422a839238_38 e
example : tests check_f9422a839238_38 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十八条（节选）　地方性法规规定有关机关或者部门对法规具体应用中的问题作出解释的，有关机关或者部门应当将作出的应用解释报市人民代表大会常务委员会备案。
完整前件与应办分支
-/
def check_3147a4f1ca12_58 : Rule :=
  ⟨"地方性法规规定有关机关或者部门对法规具体应用中的问题作出解释的", "有关机关或者部门应当将作出的应用解释报市人民代表大会常务委员会备案", .duty⟩
theorem rule_3147a4f1ca12_58 (e : Evidence) :
    applyRule check_3147a4f1ca12_58 e = result check_3147a4f1ca12_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3147a4f1ca12_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3147a4f1ca12_58.response = .yes :=
  triggered_iff check_3147a4f1ca12_58 e
example : tests check_3147a4f1ca12_58 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十五条（节选）　本市地方性法规规定由市人民政府或者有关机关制定具体规定的，应当在法规生效之日起的3个月内制定并公布，公布后的15日内报市人民代表大会常务委员会备案。
完整前件与应办分支
-/
def check_3147a4f1ca12_65 : Rule :=
  ⟨"本市地方性法规规定由市人民政府或者有关机关制定具体规定的", "应当在法规生效之日起的3个月内制定并公布，公布后的15日内报市人民代表大会常务委员会备案", .duty⟩
theorem rule_3147a4f1ca12_65 (e : Evidence) :
    applyRule check_3147a4f1ca12_65 e = result check_3147a4f1ca12_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3147a4f1ca12_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3147a4f1ca12_65.response = .yes :=
  triggered_iff check_3147a4f1ca12_65 e
example : tests check_3147a4f1ca12_65 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第六十六条（节选）　地方性法规部分条文被修改或者废止的，应当公布新的法规文本。
完整前件与应办分支
-/
def check_3147a4f1ca12_66 : Rule :=
  ⟨"地方性法规部分条文被修改或者废止的", "应当公布新的法规文本", .duty⟩
theorem rule_3147a4f1ca12_66 (e : Evidence) :
    applyRule check_3147a4f1ca12_66 e = result check_3147a4f1ca12_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3147a4f1ca12_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3147a4f1ca12_66.response = .yes :=
  triggered_iff check_3147a4f1ca12_66 e
example : tests check_3147a4f1ca12_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十八条（节选）　未取得《线路经营权证书》的，不得从事公共汽车电车客运经营活动。
完整前件与禁止分支
-/
def check_abe2e8cb0423_18 : Rule :=
  ⟨"未取得《线路经营权证书》的", "不得从事公共汽车电车客运经营活动", .ban⟩
theorem rule_abe2e8cb0423_18 (e : Evidence) :
    applyRule check_abe2e8cb0423_18 e = result check_abe2e8cb0423_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abe2e8cb0423_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abe2e8cb0423_18.response = .yes :=
  triggered_iff check_abe2e8cb0423_18 e
example : tests check_abe2e8cb0423_18 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十条（节选）　公共汽车电车客运经营者需要停业的，应当提前90日向市交通运输主管部门提出书面申请。
完整前件与应办分支
-/
def check_abe2e8cb0423_20 : Rule :=
  ⟨"公共汽车电车客运经营者需要停业的", "应当提前90日向市交通运输主管部门提出书面申请", .duty⟩
theorem rule_abe2e8cb0423_20 (e : Evidence) :
    applyRule check_abe2e8cb0423_20 e = result check_abe2e8cb0423_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abe2e8cb0423_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abe2e8cb0423_20.response = .yes :=
  triggered_iff check_abe2e8cb0423_20 e
example : tests check_abe2e8cb0423_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十一条（节选）　公共汽车电车客运线路经营权期满或者经批准停业的，市人民政府应当按照本条例规定重新确定经营者。
完整前件与应办分支
-/
def check_abe2e8cb0423_21 : Rule :=
  ⟨"公共汽车电车客运线路经营权期满或者经批准停业的", "市人民政府应当按照本条例规定重新确定经营者", .duty⟩
theorem rule_abe2e8cb0423_21 (e : Evidence) :
    applyRule check_abe2e8cb0423_21 e = result check_abe2e8cb0423_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abe2e8cb0423_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abe2e8cb0423_21.response = .yes :=
  triggered_iff check_abe2e8cb0423_21 e
example : tests check_abe2e8cb0423_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十四条（节选）　经营者转让出租汽车经营权的，必须按照规定向客运管理机构办理有关手续。
完整前件与应办分支
-/
def check_0f9b0e745a36_14 : Rule :=
  ⟨"经营者转让出租汽车经营权的", "必须按照规定向客运管理机构办理有关手续", .duty⟩
theorem rule_0f9b0e745a36_14 (e : Evidence) :
    applyRule check_0f9b0e745a36_14 e = result check_0f9b0e745a36_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f9b0e745a36_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f9b0e745a36_14.response = .yes :=
  triggered_iff check_0f9b0e745a36_14 e
example : tests check_0f9b0e745a36_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十三条（节选）　乘客和出租汽车驾驶员对供车、收费有争议的，可以到客运管理机构接受调处。
完整前件与可选分支
-/
def check_0f9b0e745a36_33 : Rule :=
  ⟨"乘客和出租汽车驾驶员对供车、收费有争议的", "可以到客运管理机构接受调处", .option⟩
theorem rule_0f9b0e745a36_33 (e : Evidence) :
    applyRule check_0f9b0e745a36_33 e = result check_0f9b0e745a36_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f9b0e745a36_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f9b0e745a36_33.response = .yes :=
  triggered_iff check_0f9b0e745a36_33 e
example : tests check_0f9b0e745a36_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十八条（节选）　违反本条例规定，将固体废弃物倒入江河、湖塘、水库或者专门存放地以外的沟渠的，由有关行政主管部门依法处理。
完整前件与指定办理分支
-/
def check_57e9a59c4355_28 : Rule :=
  ⟨"违反本条例规定，将固体废弃物倒入江河、湖塘、水库或者专门存放地以外的沟渠的", "由有关行政主管部门依法处理", .assignment⟩
theorem rule_57e9a59c4355_28 (e : Evidence) :
    applyRule check_57e9a59c4355_28 e = result check_57e9a59c4355_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57e9a59c4355_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57e9a59c4355_28.response = .yes :=
  triggered_iff check_57e9a59c4355_28 e
example : tests check_57e9a59c4355_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十五条（节选）　逾期不绿化的，由城市绿化主管部门组织绿化专业单位代为绿化，所需费用由逾期不绿化者支付。
完整前件与指定办理分支
-/
def check_a6ecceefda9d_15 : Rule :=
  ⟨"逾期不绿化的", "由城市绿化主管部门组织绿化专业单位代为绿化，所需费用由逾期不绿化者支付", .assignment⟩
theorem rule_a6ecceefda9d_15 (e : Evidence) :
    applyRule check_a6ecceefda9d_15 e = result check_a6ecceefda9d_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a6ecceefda9d_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a6ecceefda9d_15.response = .yes :=
  triggered_iff check_a6ecceefda9d_15 e
example : tests check_a6ecceefda9d_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十九条（节选）　确需临时占用城市道路的，应当向市政行政管理部门提出申请。
完整前件与应办分支
-/
def check_626236e74fa5_19 : Rule :=
  ⟨"确需临时占用城市道路的", "应当向市政行政管理部门提出申请", .duty⟩
theorem rule_626236e74fa5_19 (e : Evidence) :
    applyRule check_626236e74fa5_19 e = result check_626236e74fa5_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626236e74fa5_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626236e74fa5_19.response = .yes :=
  triggered_iff check_626236e74fa5_19 e
example : tests check_626236e74fa5_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十一条（节选）　确需挖掘的，应当报经市人民政府批准。
完整前件与应办分支
-/
def check_626236e74fa5_21 : Rule :=
  ⟨"确需挖掘的", "应当报经市人民政府批准", .duty⟩
theorem rule_626236e74fa5_21 (e : Evidence) :
    applyRule check_626236e74fa5_21 e = result check_626236e74fa5_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626236e74fa5_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626236e74fa5_21.response = .yes :=
  triggered_iff check_626236e74fa5_21 e
example : tests check_626236e74fa5_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十二条（节选）　确需挖掘城市道路的，应当持城市规划行政管理部门的批准文件，向市政行政管理部门提出申请。
完整前件与应办分支
-/
def check_626236e74fa5_22 : Rule :=
  ⟨"确需挖掘城市道路的", "应当持城市规划行政管理部门的批准文件，向市政行政管理部门提出申请", .duty⟩
theorem rule_626236e74fa5_22 (e : Evidence) :
    applyRule check_626236e74fa5_22 e = result check_626236e74fa5_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626236e74fa5_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626236e74fa5_22.response = .yes :=
  triggered_iff check_626236e74fa5_22 e
example : tests check_626236e74fa5_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第四十二条（节选）　违反本条例规定，造成市政工程设施损坏的，应当依法承担民事责任。
完整前件与应办分支
-/
def check_626236e74fa5_42 : Rule :=
  ⟨"违反本条例规定，造成市政工程设施损坏的", "应当依法承担民事责任", .duty⟩
theorem rule_626236e74fa5_42 (e : Evidence) :
    applyRule check_626236e74fa5_42 e = result check_626236e74fa5_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626236e74fa5_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626236e74fa5_42.response = .yes :=
  triggered_iff check_626236e74fa5_42 e
example : tests check_626236e74fa5_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第九条（节选）　非本市户籍人员在本市实行火葬地区死亡，因特殊原因需将遗体运出本市的，应当由接收地殡葬管理机构出具火葬证明，并经死亡地殡葬管理机构批准。
完整前件与应办分支
-/
def check_0929beb286f5_9 : Rule :=
  ⟨"非本市户籍人员在本市实行火葬地区死亡，因特殊原因需将遗体运出本市的", "应当由接收地殡葬管理机构出具火葬证明，并经死亡地殡葬管理机构批准", .duty⟩
theorem rule_0929beb286f5_9 (e : Evidence) :
    applyRule check_0929beb286f5_9 e = result check_0929beb286f5_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0929beb286f5_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0929beb286f5_9.response = .yes :=
  triggered_iff check_0929beb286f5_9 e
example : tests check_0929beb286f5_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十九条（节选）　办丧事需要举行宗教仪式的，应当遵守国家有关宗教事务管理的规定。
完整前件与应办分支
-/
def check_0929beb286f5_19 : Rule :=
  ⟨"办丧事需要举行宗教仪式的", "应当遵守国家有关宗教事务管理的规定", .duty⟩
theorem rule_0929beb286f5_19 (e : Evidence) :
    applyRule check_0929beb286f5_19 e = result check_0929beb286f5_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0929beb286f5_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0929beb286f5_19.response = .yes :=
  triggered_iff check_0929beb286f5_19 e
example : tests check_0929beb286f5_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十六条（节选）　对按照少数民族丧葬习俗不实行火葬的，应当单独设置公墓或者墓区。
完整前件与应办分支
-/
def check_0929beb286f5_26 : Rule :=
  ⟨"对按照少数民族丧葬习俗不实行火葬的", "应当单独设置公墓或者墓区", .duty⟩
theorem rule_0929beb286f5_26 (e : Evidence) :
    applyRule check_0929beb286f5_26 e = result check_0929beb286f5_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0929beb286f5_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0929beb286f5_26.response = .yes :=
  triggered_iff check_0929beb286f5_26 e
example : tests check_0929beb286f5_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十八条（节选）　见义勇为人员及其配偶、直系亲属的合法权益因见义勇为行为受到侵害需要法律援助的，法律援助机构应当依法提供法律援助。
完整前件与应办分支
-/
def check_9d688e19a9fb_28 : Rule :=
  ⟨"见义勇为人员及其配偶、直系亲属的合法权益因见义勇为行为受到侵害需要法律援助的", "法律援助机构应当依法提供法律援助", .duty⟩
theorem rule_9d688e19a9fb_28 (e : Evidence) :
    applyRule check_9d688e19a9fb_28 e = result check_9d688e19a9fb_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d688e19a9fb_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d688e19a9fb_28.response = .yes :=
  triggered_iff check_9d688e19a9fb_28 e
example : tests check_9d688e19a9fb_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第三十五条（节选）　为履行法定职责或者义务实施了本条例第三条规定的行为的，按照其他有关规定予以奖励和保护。
完整前件与适用依据分支
-/
def check_9d688e19a9fb_35 : Rule :=
  ⟨"为履行法定职责或者义务实施了本条例第三条规定的行为的", "按照其他有关规定予以奖励和保护", .referral⟩
theorem rule_9d688e19a9fb_35 (e : Evidence) :
    applyRule check_9d688e19a9fb_35 e = result check_9d688e19a9fb_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d688e19a9fb_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d688e19a9fb_35.response = .yes :=
  triggered_iff check_9d688e19a9fb_35 e
example : tests check_9d688e19a9fb_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第二十三条（节选）　对收取其他费用的，企业有权拒绝缴纳。
完整前件与行权分支
-/
def check_7a9ee90f8115_23 : Rule :=
  ⟨"对收取其他费用的", "企业有权拒绝缴纳", .right⟩
theorem rule_7a9ee90f8115_23 (e : Evidence) :
    applyRule check_7a9ee90f8115_23 e = result check_7a9ee90f8115_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a9ee90f8115_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a9ee90f8115_23.response = .yes :=
  triggered_iff check_7a9ee90f8115_23 e
example : tests check_7a9ee90f8115_23 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十六条（节选）　设立的高新技术企业为有限责任公司的，其注册资本经工商行政管理部门同意可以分期出资。
完整前件与可选分支
-/
def check_047e107cf487_16 : Rule :=
  ⟨"设立的高新技术企业为有限责任公司的", "其注册资本经工商行政管理部门同意可以分期出资", .option⟩
theorem rule_047e107cf487_16 (e : Evidence) :
    applyRule check_047e107cf487_16 e = result check_047e107cf487_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_047e107cf487_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_047e107cf487_16.response = .yes :=
  triggered_iff check_047e107cf487_16 e
example : tests check_047e107cf487_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十六条（节选）　回国留学人员在国外取得专业执业资格，其专业执业资格授予国与中华人民共和国有互认协议的，可以在本市办理相应的专业执业资格证书。
完整前件与可选分支
-/
def check_047e107cf487_26 : Rule :=
  ⟨"回国留学人员在国外取得专业执业资格，其专业执业资格授予国与中华人民共和国有互认协议的", "可以在本市办理相应的专业执业资格证书", .option⟩
theorem rule_047e107cf487_26 (e : Evidence) :
    applyRule check_047e107cf487_26 e = result check_047e107cf487_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_047e107cf487_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_047e107cf487_26.response = .yes :=
  triggered_iff check_047e107cf487_26 e
example : tests check_047e107cf487_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
