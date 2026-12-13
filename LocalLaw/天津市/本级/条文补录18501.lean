import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十六条（节选）　利用存量工业房产发展生产性服务业以及兴办众创空间的，可以在五年内继续按照原用途和土地权利类型使用土地，五年期满或者涉及转让需办理相关用地手续的，可以按照新用途、新权利类型、市场价，以协议方式办理。
按条内指引核对完整前件与可选分支
-/
def check_3a3560ea55e1_16 : Rule :=
  ⟨"利用存量工业房产发展生产性服务业以及兴办众创空间的，可以在五年内继续按照原用途和土地权利类型使用土地，五年期满或者涉及转让需办理相关用地手续的", "可以按照新用途、新权利类型、市场价，以协议方式办理", .option⟩
theorem rule_3a3560ea55e1_16 (e : Evidence) :
    applyRule check_3a3560ea55e1_16 e = result check_3a3560ea55e1_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a3560ea55e1_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a3560ea55e1_16.response = .yes :=
  triggered_iff check_3a3560ea55e1_16 e
example : tests check_3a3560ea55e1_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第八条（节选）　售出的产品发现有不符合有关产品质量标准或者合同表明的质量状况的，销售者应当承担产品包修、包换、包退和赔偿损失的责任，其中属于生产者责任的，销售者可以向生产者追偿损失。
按条内指引核对完整前件与可选分支
-/
def check_c412e2e5f2d1_8 : Rule :=
  ⟨"售出的产品发现有不符合有关产品质量标准或者合同表明的质量状况的，销售者应当承担产品包修、包换、包退和赔偿损失的责任，其中属于生产者责任的", "销售者可以向生产者追偿损失", .option⟩
theorem rule_c412e2e5f2d1_8 (e : Evidence) :
    applyRule check_c412e2e5f2d1_8 e = result check_c412e2e5f2d1_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c412e2e5f2d1_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c412e2e5f2d1_8.response = .yes :=
  triggered_iff check_c412e2e5f2d1_8 e
example : tests check_c412e2e5f2d1_8 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十一条（节选）　国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须进行调整时，市人民政府应当提出关于调整方案的议案，提请市人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_afc2181346ad_41 : Rule :=
  ⟨"国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须进行调整时", "市人民政府应当提出关于调整方案的议案，提请市人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_afc2181346ad_41 (e : Evidence) :
    applyRule check_afc2181346ad_41 e = result check_afc2181346ad_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_afc2181346ad_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_afc2181346ad_41.response = .yes :=
  triggered_iff check_afc2181346ad_41 e
example : tests check_afc2181346ad_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第六十三条（节选）　国家工作人员有前款所列行为的，还应当由监察机关依法给予政务处分或者由所在机关、单位依法给予处分。
按条内指引核对完整前件与应办分支
-/
def check_6c08b68ed8d9_63 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关依法给予政务处分或者由所在机关、单位依法给予处分", .duty⟩
theorem rule_6c08b68ed8d9_63 (e : Evidence) :
    applyRule check_6c08b68ed8d9_63 e = result check_6c08b68ed8d9_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c08b68ed8d9_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c08b68ed8d9_63.response = .yes :=
  triggered_iff check_6c08b68ed8d9_63 e
example : tests check_6c08b68ed8d9_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十六条（节选）　违反本办法规定，有下列行为之一的，依照《中华人民共和国母婴保健法》和《中华人民共和国母婴保健法实施办法》的有关规定予以处罚。
按条内指引核对完整前件与适用依据分支
-/
def check_2f6c88a4c174_36 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的", "依照《中华人民共和国母婴保健法》和《中华人民共和国母婴保健法实施办法》的有关规定予以处罚", .referral⟩
theorem rule_2f6c88a4c174_36 (e : Evidence) :
    applyRule check_2f6c88a4c174_36 e = result check_2f6c88a4c174_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f6c88a4c174_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f6c88a4c174_36.response = .yes :=
  triggered_iff check_2f6c88a4c174_36 e
example : tests check_2f6c88a4c174_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十三条（节选）　应当审定的农作物品种未经审定的，不得发布广告、推广、销售。
按条内指引核对完整前件与禁止分支
-/
def check_cde4d7109e23_23 : Rule :=
  ⟨"应当审定的农作物品种未经审定的", "不得发布广告、推广、销售", .ban⟩
theorem rule_cde4d7109e23_23 (e : Evidence) :
    applyRule check_cde4d7109e23_23 e = result check_cde4d7109e23_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cde4d7109e23_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cde4d7109e23_23.response = .yes :=
  triggered_iff check_cde4d7109e23_23 e
example : tests check_cde4d7109e23_23 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十条（节选）　有下列情形之一的，市和区总工会可以根据同级工会劳动法律监督委员会或者产业（行业）工会、基层工会提请，向同级人社、卫生健康、应急等有关部门发出《工会劳动法律监督建议书》，并移交相关材料。
按条内指引核对完整前件与可选分支
-/
def check_6583d99f1c45_20 : Rule :=
  ⟨"有下列情形之一的", "市和区总工会可以根据同级工会劳动法律监督委员会或者产业（行业）工会、基层工会提请，向同级人社、卫生健康、应急等有关部门发出《工会劳动法律监督建议书》，并移交相关材料", .option⟩
theorem rule_6583d99f1c45_20 (e : Evidence) :
    applyRule check_6583d99f1c45_20 e = result check_6583d99f1c45_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6583d99f1c45_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6583d99f1c45_20.response = .yes :=
  triggered_iff check_6583d99f1c45_20 e
example : tests check_6583d99f1c45_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第三十二条（节选）　本规定第二十九条、第三十条、第三十一条规定的处罚，由市或者区人民政府兵役机关会同有关部门查明事实，经同级人民政府作出处罚决定后，由市或者区人民政府兵役机关、发展改革、公安、卫生健康、教育、人力资源和社会保障等部门按照职责分工具体执行。
按条内指引核对完整前件与指定办理分支
-/
def check_944667664713_32 : Rule :=
  ⟨"本规定第二十九条、第三十条、第三十一条规定的处罚，由市或者区人民政府兵役机关会同有关部门查明事实，经同级人民政府作出处罚决定后", "由市或者区人民政府兵役机关、发展改革、公安、卫生健康、教育、人力资源和社会保障等部门按照职责分工具体执行", .assignment⟩
theorem rule_944667664713_32 (e : Evidence) :
    applyRule check_944667664713_32 e = result check_944667664713_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_944667664713_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_944667664713_32.response = .yes :=
  triggered_iff check_944667664713_32 e
example : tests check_944667664713_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十二条（节选）　依法必须招标的项目，按照国家和本市规定需要履行相关审批或者核准、备案手续的，招标人应当按照项目审批或者核准、备案部门批准或者核准、备案的内容组织招标。
按条内指引核对完整前件与应办分支
-/
def check_ace1addfd1ec_22 : Rule :=
  ⟨"依法必须招标的项目，按照国家和本市规定需要履行相关审批或者核准、备案手续的", "招标人应当按照项目审批或者核准、备案部门批准或者核准、备案的内容组织招标", .duty⟩
theorem rule_ace1addfd1ec_22 (e : Evidence) :
    applyRule check_ace1addfd1ec_22 e = result check_ace1addfd1ec_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ace1addfd1ec_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ace1addfd1ec_22.response = .yes :=
  triggered_iff check_ace1addfd1ec_22 e
example : tests check_ace1addfd1ec_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第四十一条（节选）　违反本条例规定，歌舞厅、游戏厅、旅馆、公共浴室、酒吧、互联网上网服务营业场所的经营者，未在经营场所进行禁毒警示宣传的，由公安机关责令改正，予以警告；
按条内指引核对完整前件与指定办理分支
-/
def check_059695ed251c_41 : Rule :=
  ⟨"违反本条例规定，歌舞厅、游戏厅、旅馆、公共浴室、酒吧、互联网上网服务营业场所的经营者，未在经营场所进行禁毒警示宣传的", "由公安机关责令改正，予以警告", .assignment⟩
theorem rule_059695ed251c_41 (e : Evidence) :
    applyRule check_059695ed251c_41 e = result check_059695ed251c_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_059695ed251c_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_059695ed251c_41.response = .yes :=
  triggered_iff check_059695ed251c_41 e
example : tests check_059695ed251c_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
