import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第三十一条（节选）　在风景区及其保护带内违反森林资源保护、野生动植物资源保护、环境保护、文物保护和宗教、旅游、工商、土地、消防、治安等法律、法规规定的，由县级以上人民政府有关行政管理部门依法处罚，或者由其委托管委会依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e398a73395eb_31 : Rule :=
  ⟨"在风景区及其保护带内违反森林资源保护、野生动植物资源保护、环境保护、文物保护和宗教、旅游、工商、土地、消防、治安等法律、法规规定的", "由县级以上人民政府有关行政管理部门依法处罚，或者由其委托管委会依法处罚", .impose⟩
theorem rule_e398a73395eb_31 (e : Evidence) :
    inspectCase check_e398a73395eb_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e398a73395eb_31.situation = .yes ∧ e.responseScope check_e398a73395eb_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e398a73395eb_31.branch e = .yes ∧
    e.record check_e398a73395eb_31.branch check_e398a73395eb_31.response = .yes :=
  documented_iff check_e398a73395eb_31 e
example : tests check_e398a73395eb_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第四十八条（节选）　从事专利代理服务的中介机构及其执业人员违反本条例第四十条第二款规定的，由省人民政府管理专利工作的部门给予警告，或者提请上一级管理专利工作的部门依法吊销《专利代理人资格证书》；
明示条件分句·处罚条件及认定核对
-/
def check_f5980266d9bc_48 : Rule :=
  ⟨"从事专利代理服务的中介机构及其执业人员违反本条例第四十条第二款规定的", "由省人民政府管理专利工作的部门给予警告，或者提请上一级管理专利工作的部门依法吊销《专利代理人资格证书》", .impose⟩
theorem rule_f5980266d9bc_48 (e : Evidence) :
    inspectCase check_f5980266d9bc_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5980266d9bc_48.situation = .yes ∧ e.responseScope check_f5980266d9bc_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5980266d9bc_48.branch e = .yes ∧
    e.record check_f5980266d9bc_48.branch check_f5980266d9bc_48.response = .yes :=
  documented_iff check_f5980266d9bc_48 e
example : tests check_f5980266d9bc_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十二条（节选）　县级以上人民政府中医药主管部门及其他有关部门未履行法定职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_bf5cddcf6d71_62 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门未履行法定职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_bf5cddcf6d71_62 (e : Evidence) :
    inspectCase check_bf5cddcf6d71_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf5cddcf6d71_62.situation = .yes ∧ e.responseScope check_bf5cddcf6d71_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf5cddcf6d71_62.branch e = .yes ∧
    e.record check_bf5cddcf6d71_62.branch check_bf5cddcf6d71_62.response = .yes :=
  documented_iff check_bf5cddcf6d71_62 e
example : tests check_bf5cddcf6d71_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十四条（节选）　违反本条例规定，擅自设置中医医疗机构，擅自从事中医医疗执业活动，或者超出登记范围执业的，由县级以上人民政府中医药主管等部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_bf5cddcf6d71_64 : Rule :=
  ⟨"违反本条例规定，擅自设置中医医疗机构，擅自从事中医医疗执业活动，或者超出登记范围执业的", "由县级以上人民政府中医药主管等部门依法给予处罚", .impose⟩
theorem rule_bf5cddcf6d71_64 (e : Evidence) :
    inspectCase check_bf5cddcf6d71_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf5cddcf6d71_64.situation = .yes ∧ e.responseScope check_bf5cddcf6d71_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf5cddcf6d71_64.branch e = .yes ∧
    e.record check_bf5cddcf6d71_64.branch check_bf5cddcf6d71_64.response = .yes :=
  documented_iff check_bf5cddcf6d71_64 e
example : tests check_bf5cddcf6d71_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十五条（节选）　违反本条例规定，非医疗机构在其机构名称、经营项目以及相关宣传活动中使用“中医医疗”“中医治疗”等字样，或者违反规定提供中医养生保健服务的，由县级以上人民政府市场监督管理、中医药主管等部门责令改正，依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_bf5cddcf6d71_65 : Rule :=
  ⟨"违反本条例规定，非医疗机构在其机构名称、经营项目以及相关宣传活动中使用“中医医疗”“中医治疗”等字样，或者违反规定提供中医养生保健服务的", "由县级以上人民政府市场监督管理、中医药主管等部门责令改正，依法给予处罚", .impose⟩
theorem rule_bf5cddcf6d71_65 (e : Evidence) :
    inspectCase check_bf5cddcf6d71_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf5cddcf6d71_65.situation = .yes ∧ e.responseScope check_bf5cddcf6d71_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf5cddcf6d71_65.branch e = .yes ∧
    e.record check_bf5cddcf6d71_65.branch check_bf5cddcf6d71_65.response = .yes :=
  documented_iff check_bf5cddcf6d71_65 e
example : tests check_bf5cddcf6d71_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第四十二条（节选）　经营者有本条例所列价格违法行为，情节严重，拒不改正的，县级以上人民政府市场监督管理部门除依照本条例给予处罚外，可以公告其价格违法行为，直至其改正。
明示条件分句·处罚条件及认定核对
-/
def check_5ab207dc2548_42 : Rule :=
  ⟨"经营者有本条例所列价格违法行为，情节严重，拒不改正的", "县级以上人民政府市场监督管理部门除依照本条例给予处罚外，可以公告其价格违法行为，直至其改正", .impose⟩
theorem rule_5ab207dc2548_42 (e : Evidence) :
    inspectCase check_5ab207dc2548_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5ab207dc2548_42.situation = .yes ∧ e.responseScope check_5ab207dc2548_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5ab207dc2548_42.branch e = .yes ∧
    e.record check_5ab207dc2548_42.branch check_5ab207dc2548_42.response = .yes :=
  documented_iff check_5ab207dc2548_42 e
example : tests check_5ab207dc2548_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第六十条（节选）　违反本条例第五十一条规定，未按要求进行安全保护等级备案的，由公安机关责令限期改正，并给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_37bd207a107a_60 : Rule :=
  ⟨"违反本条例第五十一条规定，未按要求进行安全保护等级备案的", "由公安机关责令限期改正，并给予警告", .impose⟩
theorem rule_37bd207a107a_60 (e : Evidence) :
    inspectCase check_37bd207a107a_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37bd207a107a_60.situation = .yes ∧ e.responseScope check_37bd207a107a_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37bd207a107a_60.branch e = .yes ∧
    e.record check_37bd207a107a_60.branch check_37bd207a107a_60.response = .yes :=
  documented_iff check_37bd207a107a_60 e
example : tests check_37bd207a107a_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三十七条（节选）　辅警违反本条例规定的，由公安机关按照辅警管理相关规定依法处理。
明示条件分句·处理依据转引核对
-/
def check_ef64308d471f_37 : Rule :=
  ⟨"辅警违反本条例规定的", "由公安机关按照辅警管理相关规定依法处理", .refer⟩
theorem rule_ef64308d471f_37 (e : Evidence) :
    inspectCase check_ef64308d471f_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef64308d471f_37.situation = .yes ∧ e.responseScope check_ef64308d471f_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef64308d471f_37.branch e = .yes ∧
    e.record check_ef64308d471f_37.branch check_ef64308d471f_37.response = .yes :=
  documented_iff check_ef64308d471f_37 e
example : tests check_ef64308d471f_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第四十条（节选）　违反本条例第二十九条第一款、第三十条、第三十二条第一款规定，在道路外使用未登记、未悬挂号牌的拖拉机，以及使用未经登记、检验或者检验不合格、未悬挂号牌、未放置检验合格标志的联合收割机的，由县级以上农机监理机构责令停止使用，通知当事人补办手续。
明示条件分句·责令事项及前提核对
-/
def check_ad99656251ee_40 : Rule :=
  ⟨"违反本条例第二十九条第一款、第三十条、第三十二条第一款规定，在道路外使用未登记、未悬挂号牌的拖拉机，以及使用未经登记、检验或者检验不合格、未悬挂号牌、未放置检验合格标志的联合收割机的", "由县级以上农机监理机构责令停止使用，通知当事人补办手续", .rectify⟩
theorem rule_ad99656251ee_40 (e : Evidence) :
    inspectCase check_ad99656251ee_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad99656251ee_40.situation = .yes ∧ e.responseScope check_ad99656251ee_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad99656251ee_40.branch e = .yes ∧
    e.record check_ad99656251ee_40.branch check_ad99656251ee_40.response = .yes :=
  documented_iff check_ad99656251ee_40 e
example : tests check_ad99656251ee_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第四十条（节选）　违反本条例第十三条第二款规定，从事畜禽规模养殖未及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪便、污水的，由县级以上人民政府生态环境部门依照有关法律、行政法规予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a962fe5dc407_40 : Rule :=
  ⟨"违反本条例第十三条第二款规定，从事畜禽规模养殖未及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪便、污水的", "由县级以上人民政府生态环境部门依照有关法律、行政法规予以处罚", .impose⟩
theorem rule_a962fe5dc407_40 (e : Evidence) :
    inspectCase check_a962fe5dc407_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a962fe5dc407_40.situation = .yes ∧ e.responseScope check_a962fe5dc407_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a962fe5dc407_40.branch e = .yes ∧
    e.record check_a962fe5dc407_40.branch check_a962fe5dc407_40.response = .yes :=
  documented_iff check_a962fe5dc407_40 e
example : tests check_a962fe5dc407_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第三十一条（节选）　违反本条例规定的行为，《种子法》等法律、法规规定给予处罚的，按照其规定给予处罚。
明示条件分句·处理依据转引核对
-/
def check_13d312b14424_31 : Rule :=
  ⟨"违反本条例规定的行为，《种子法》等法律、法规规定给予处罚的", "按照其规定给予处罚", .refer⟩
theorem rule_13d312b14424_31 (e : Evidence) :
    inspectCase check_13d312b14424_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_13d312b14424_31.situation = .yes ∧ e.responseScope check_13d312b14424_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_13d312b14424_31.branch e = .yes ∧
    e.record check_13d312b14424_31.branch check_13d312b14424_31.response = .yes :=
  documented_iff check_13d312b14424_31 e
example : tests check_13d312b14424_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第四十一条（节选）　违反本条例规定的行为，涉及县道、乡道的，由县级农村公路管理机构依据权限，按照《中华人民共和国公路法》和《公路安全保护条例》等法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_77511b143c63_41 : Rule :=
  ⟨"违反本条例规定的行为，涉及县道、乡道的", "由县级农村公路管理机构依据权限，按照《中华人民共和国公路法》和《公路安全保护条例》等法律、法规的规定处理", .refer⟩
theorem rule_77511b143c63_41 (e : Evidence) :
    inspectCase check_77511b143c63_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77511b143c63_41.situation = .yes ∧ e.responseScope check_77511b143c63_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77511b143c63_41.branch e = .yes ∧
    e.record check_77511b143c63_41.branch check_77511b143c63_41.response = .yes :=
  documented_iff check_77511b143c63_41 e
example : tests check_77511b143c63_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第四十条（节选）　仲裁参与人和其他人员违反本条例第三十条、第三十一条规定的，仲裁委员会可以批评教育、责令改正；
明示条件分句·责令事项及前提核对
-/
def check_5546a2343297_40 : Rule :=
  ⟨"仲裁参与人和其他人员违反本条例第三十条、第三十一条规定的", "仲裁委员会可以批评教育、责令改正", .rectify⟩
theorem rule_5546a2343297_40 (e : Evidence) :
    inspectCase check_5546a2343297_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5546a2343297_40.situation = .yes ∧ e.responseScope check_5546a2343297_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5546a2343297_40.branch e = .yes ∧
    e.record check_5546a2343297_40.branch check_5546a2343297_40.response = .yes :=
  documented_iff check_5546a2343297_40 e
example : tests check_5546a2343297_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第三十三条（节选）　经营者违反本条例第十四条规定实施强制交易行为的，由监督检查部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_9dac0ab1fb2e_33 : Rule :=
  ⟨"经营者违反本条例第十四条规定实施强制交易行为的", "由监督检查部门责令改正", .rectify⟩
theorem rule_9dac0ab1fb2e_33 (e : Evidence) :
    inspectCase check_9dac0ab1fb2e_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dac0ab1fb2e_33.situation = .yes ∧ e.responseScope check_9dac0ab1fb2e_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dac0ab1fb2e_33.branch e = .yes ∧
    e.record check_9dac0ab1fb2e_33.branch check_9dac0ab1fb2e_33.response = .yes :=
  documented_iff check_9dac0ab1fb2e_33 e
example : tests check_9dac0ab1fb2e_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第四十一条（节选）　拒绝、阻碍监督检查部门依法监督检查不正当竞争行为，违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_9dac0ab1fb2e_41 : Rule :=
  ⟨"拒绝、阻碍监督检查部门依法监督检查不正当竞争行为，违反治安管理规定的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_9dac0ab1fb2e_41 (e : Evidence) :
    inspectCase check_9dac0ab1fb2e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dac0ab1fb2e_41.situation = .yes ∧ e.responseScope check_9dac0ab1fb2e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dac0ab1fb2e_41.branch e = .yes ∧
    e.record check_9dac0ab1fb2e_41.branch check_9dac0ab1fb2e_41.response = .yes :=
  documented_iff check_9dac0ab1fb2e_41 e
example : tests check_9dac0ab1fb2e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第二十六条（节选）　地方金融监督管理部门在依法履行职责过程中，发现地方金融组织涉嫌违反国家和省监督管理要求的行为或者存在其他风险隐患的，应当采取责令限期改正、向利益相关人进行风险提示等措施。
明示条件分句·责令事项及前提核对
-/
def check_1397b993d278_26 : Rule :=
  ⟨"地方金融监督管理部门在依法履行职责过程中，发现地方金融组织涉嫌违反国家和省监督管理要求的行为或者存在其他风险隐患的", "应当采取责令限期改正、向利益相关人进行风险提示等措施", .rectify⟩
theorem rule_1397b993d278_26 (e : Evidence) :
    inspectCase check_1397b993d278_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1397b993d278_26.situation = .yes ∧ e.responseScope check_1397b993d278_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1397b993d278_26.branch e = .yes ∧
    e.record check_1397b993d278_26.branch check_1397b993d278_26.response = .yes :=
  documented_iff check_1397b993d278_26 e
example : tests check_1397b993d278_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第五十四条（节选）　违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划主管部门责令停止建设；
明示条件分句·责令事项及前提核对
-/
def check_c6e0413dde15_54 : Rule :=
  ⟨"违反本条例规定，未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "由县级以上人民政府城乡规划主管部门责令停止建设", .rectify⟩
theorem rule_c6e0413dde15_54 (e : Evidence) :
    inspectCase check_c6e0413dde15_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c6e0413dde15_54.situation = .yes ∧ e.responseScope check_c6e0413dde15_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c6e0413dde15_54.branch e = .yes ∧
    e.record check_c6e0413dde15_54.branch check_c6e0413dde15_54.response = .yes :=
  documented_iff check_c6e0413dde15_54 e
example : tests check_c6e0413dde15_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第三十一条（节选）　拒绝、阻碍基本农田保护管理工作人员执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚；
明示条件分句·处罚条件及认定核对
-/
def check_65c0a827f5db_31 : Rule :=
  ⟨"拒绝、阻碍基本农田保护管理工作人员执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚", .impose⟩
theorem rule_65c0a827f5db_31 (e : Evidence) :
    inspectCase check_65c0a827f5db_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65c0a827f5db_31.situation = .yes ∧ e.responseScope check_65c0a827f5db_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65c0a827f5db_31.branch e = .yes ∧
    e.record check_65c0a827f5db_31.branch check_65c0a827f5db_31.response = .yes :=
  documented_iff check_65c0a827f5db_31 e
example : tests check_65c0a827f5db_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十七条（节选）　违反本条例规定，学校未履行安全教育与管理职责，对重大安全隐患未及时采取措施的，由县级以上人民政府教育行政部门、其他学校主管部门或者负有监督管理职责的有关部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_1e50f183f091_47 : Rule :=
  ⟨"违反本条例规定，学校未履行安全教育与管理职责，对重大安全隐患未及时采取措施的", "由县级以上人民政府教育行政部门、其他学校主管部门或者负有监督管理职责的有关部门责令限期改正", .rectify⟩
theorem rule_1e50f183f091_47 (e : Evidence) :
    inspectCase check_1e50f183f091_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e50f183f091_47.situation = .yes ∧ e.responseScope check_1e50f183f091_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e50f183f091_47.branch e = .yes ∧
    e.record check_1e50f183f091_47.branch check_1e50f183f091_47.response = .yes :=
  documented_iff check_1e50f183f091_47 e
example : tests check_1e50f183f091_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第五十一条（节选）　违反本条例第四十五条规定，造成人身伤害或者财产损失的，依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_1e50f183f091_51 : Rule :=
  ⟨"违反本条例第四十五条规定，造成人身伤害或者财产损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_1e50f183f091_51 (e : Evidence) :
    inspectCase check_1e50f183f091_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e50f183f091_51.situation = .yes ∧ e.responseScope check_1e50f183f091_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e50f183f091_51.branch e = .yes ∧
    e.record check_1e50f183f091_51.branch check_1e50f183f091_51.response = .yes :=
  documented_iff check_1e50f183f091_51 e
example : tests check_1e50f183f091_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十七条（节选）　违反本办法第九条第一款，第十一条第一款规定，不具备自行招标条件而自行招标，或者未按照要求发布招标公告，或者未发布招标公告而招标的，招标结果无效，由有关行政主管部门责令重新招标，对全部或者部分使用国有资金的项目，项目审批部门可以暂停项目执行或者暂停资金拨付；
明示条件分句·责令事项及前提核对
-/
def check_a387c888d0f2_27 : Rule :=
  ⟨"违反本办法第九条第一款，第十一条第一款规定，不具备自行招标条件而自行招标，或者未按照要求发布招标公告，或者未发布招标公告而招标的", "招标结果无效，由有关行政主管部门责令重新招标，对全部或者部分使用国有资金的项目，项目审批部门可以暂停项目执行或者暂停资金拨付", .rectify⟩
theorem rule_a387c888d0f2_27 (e : Evidence) :
    inspectCase check_a387c888d0f2_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a387c888d0f2_27.situation = .yes ∧ e.responseScope check_a387c888d0f2_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a387c888d0f2_27.branch e = .yes ∧
    e.record check_a387c888d0f2_27.branch check_a387c888d0f2_27.response = .yes :=
  documented_iff check_a387c888d0f2_27 e
example : tests check_a387c888d0f2_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第三十二条（节选）　违反本办法第十八条第四项规定的，由烟草专卖行政主管部门没收违法所得和其非法收购的卷烟、雪茄烟。
明示条件分句·处罚条件及认定核对
-/
def check_88171c16cdfe_32 : Rule :=
  ⟨"违反本办法第十八条第四项规定的", "由烟草专卖行政主管部门没收违法所得和其非法收购的卷烟、雪茄烟", .impose⟩
theorem rule_88171c16cdfe_32 (e : Evidence) :
    inspectCase check_88171c16cdfe_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88171c16cdfe_32.situation = .yes ∧ e.responseScope check_88171c16cdfe_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88171c16cdfe_32.branch e = .yes ∧
    e.record check_88171c16cdfe_32.branch check_88171c16cdfe_32.response = .yes :=
  documented_iff check_88171c16cdfe_32 e
example : tests check_88171c16cdfe_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十条（节选）　矿山企业违反本办法规定，发生死亡事故的，由县级以上劳动行政主管部门处以4000元至20000元的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_f641ea2e23fc_50 : Rule :=
  ⟨"矿山企业违反本办法规定，发生死亡事故的", "由县级以上劳动行政主管部门处以4000元至20000元的罚款", .impose⟩
theorem rule_f641ea2e23fc_50 (e : Evidence) :
    inspectCase check_f641ea2e23fc_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f641ea2e23fc_50.situation = .yes ∧ e.responseScope check_f641ea2e23fc_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f641ea2e23fc_50.branch e = .yes ∧
    e.record check_f641ea2e23fc_50.branch check_f641ea2e23fc_50.response = .yes :=
  documented_iff check_f641ea2e23fc_50 e
example : tests check_f641ea2e23fc_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十三条（节选）　对未按规定期限缴纳罚款的，自接到罚款通知书之日起，每日加收滞纳罚款３‰的滞纳金。
明示条件分句·处罚条件及认定核对
-/
def check_f641ea2e23fc_53 : Rule :=
  ⟨"对未按规定期限缴纳罚款的", "自接到罚款通知书之日起，每日加收滞纳罚款３‰的滞纳金", .impose⟩
theorem rule_f641ea2e23fc_53 (e : Evidence) :
    inspectCase check_f641ea2e23fc_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f641ea2e23fc_53.situation = .yes ∧ e.responseScope check_f641ea2e23fc_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f641ea2e23fc_53.branch e = .yes ∧
    e.record check_f641ea2e23fc_53.branch check_f641ea2e23fc_53.response = .yes :=
  documented_iff check_f641ea2e23fc_53 e
example : tests check_f641ea2e23fc_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十一条（节选）　驾驶非机动车违反交通管制的规定强行通行，不听劝阻的，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_aef7a980b8d3_61 : Rule :=
  ⟨"驾驶非机动车违反交通管制的规定强行通行，不听劝阻的", "处二百元罚款", .impose⟩
theorem rule_aef7a980b8d3_61 (e : Evidence) :
    inspectCase check_aef7a980b8d3_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aef7a980b8d3_61.situation = .yes ∧ e.responseScope check_aef7a980b8d3_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aef7a980b8d3_61.branch e = .yes ∧
    e.record check_aef7a980b8d3_61.branch check_aef7a980b8d3_61.response = .yes :=
  documented_iff check_aef7a980b8d3_61 e
example : tests check_aef7a980b8d3_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十五条（节选）　机动车驾驶人在高速公路上有违反道路交通安全法律、法规关于道路通行规定其他行为的，处警告或者一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_aef7a980b8d3_65 : Rule :=
  ⟨"机动车驾驶人在高速公路上有违反道路交通安全法律、法规关于道路通行规定其他行为的", "处警告或者一百元罚款", .impose⟩
theorem rule_aef7a980b8d3_65 (e : Evidence) :
    inspectCase check_aef7a980b8d3_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aef7a980b8d3_65.situation = .yes ∧ e.responseScope check_aef7a980b8d3_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aef7a980b8d3_65.branch e = .yes ∧
    e.record check_aef7a980b8d3_65.branch check_aef7a980b8d3_65.response = .yes :=
  documented_iff check_aef7a980b8d3_65 e
example : tests check_aef7a980b8d3_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十六条（节选）　将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的，处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_aef7a980b8d3_66 : Rule :=
  ⟨"将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的", "处五百元罚款", .impose⟩
theorem rule_aef7a980b8d3_66 (e : Evidence) :
    inspectCase check_aef7a980b8d3_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aef7a980b8d3_66.situation = .yes ∧ e.responseScope check_aef7a980b8d3_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aef7a980b8d3_66.branch e = .yes ∧
    e.record check_aef7a980b8d3_66.branch check_aef7a980b8d3_66.response = .yes :=
  documented_iff check_aef7a980b8d3_66 e
example : tests check_aef7a980b8d3_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第七十九条（节选）　机动车所有人、管理人未按照国家规定投保机动车第三者责任强制保险的，由公安机关交通管理部门扣留车辆至依照规定投保后，并处依照规定投保最低责任限额应缴纳的保险费的二倍罚款。
明示条件分句·处罚条件及认定核对
-/
def check_aef7a980b8d3_79 : Rule :=
  ⟨"机动车所有人、管理人未按照国家规定投保机动车第三者责任强制保险的", "由公安机关交通管理部门扣留车辆至依照规定投保后，并处依照规定投保最低责任限额应缴纳的保险费的二倍罚款", .impose⟩
theorem rule_aef7a980b8d3_79 (e : Evidence) :
    inspectCase check_aef7a980b8d3_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aef7a980b8d3_79.situation = .yes ∧ e.responseScope check_aef7a980b8d3_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aef7a980b8d3_79.branch e = .yes ∧
    e.record check_aef7a980b8d3_79.branch check_aef7a980b8d3_79.response = .yes :=
  documented_iff check_aef7a980b8d3_79 e
example : tests check_aef7a980b8d3_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第四十四条（节选）　被审计单位有违反国家规定的财政收支、财务收支行为的，由审计机关依照《中华人民共和国审计法》《中华人民共和国审计法实施条例》《财政违法行为处罚处分条例》等法律、法规规定实施处理、处罚。
明示条件分句·处罚条件及认定核对
-/
def check_21f3867fc71d_44 : Rule :=
  ⟨"被审计单位有违反国家规定的财政收支、财务收支行为的", "由审计机关依照《中华人民共和国审计法》《中华人民共和国审计法实施条例》《财政违法行为处罚处分条例》等法律、法规规定实施处理、处罚", .impose⟩
theorem rule_21f3867fc71d_44 (e : Evidence) :
    inspectCase check_21f3867fc71d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21f3867fc71d_44.situation = .yes ∧ e.responseScope check_21f3867fc71d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21f3867fc71d_44.branch e = .yes ∧
    e.record check_21f3867fc71d_44.branch check_21f3867fc71d_44.response = .yes :=
  documented_iff check_21f3867fc71d_44 e
example : tests check_21f3867fc71d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十三条（节选）　建设工程在规定的保修期内出现质量问题，责任方应当承担保修责任，造成损失的，依法予以赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_7e4076edc1b0_43 : Rule :=
  ⟨"建设工程在规定的保修期内出现质量问题，责任方应当承担保修责任，造成损失的", "依法予以赔偿", .compensate⟩
theorem rule_7e4076edc1b0_43 (e : Evidence) :
    inspectCase check_7e4076edc1b0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7e4076edc1b0_43.situation = .yes ∧ e.responseScope check_7e4076edc1b0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7e4076edc1b0_43.branch e = .yes ∧
    e.record check_7e4076edc1b0_43.branch check_7e4076edc1b0_43.response = .yes :=
  documented_iff check_7e4076edc1b0_43 e
example : tests check_7e4076edc1b0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十三条（节选）　部队在规定期限内对不符合要求的新兵作退回处理的，省、设区的市人民政府征兵办公室应当按照规定办理新兵退回相关工作。
明示条件分句·处理依据转引核对
-/
def check_57076d6f3e8a_33 : Rule :=
  ⟨"部队在规定期限内对不符合要求的新兵作退回处理的", "省、设区的市人民政府征兵办公室应当按照规定办理新兵退回相关工作", .refer⟩
theorem rule_57076d6f3e8a_33 (e : Evidence) :
    inspectCase check_57076d6f3e8a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57076d6f3e8a_33.situation = .yes ∧ e.responseScope check_57076d6f3e8a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57076d6f3e8a_33.branch e = .yes ∧
    e.record check_57076d6f3e8a_33.branch check_57076d6f3e8a_33.response = .yes :=
  documented_iff check_57076d6f3e8a_33 e
example : tests check_57076d6f3e8a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第二十七条（节选）　违反本条例第十二条规定，未经批准驾驶超限超载货运车辆的，由公路管理机构或者公安机关交通管理部门责令改正，并依照有关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_63873c4e4175_27 : Rule :=
  ⟨"违反本条例第十二条规定，未经批准驾驶超限超载货运车辆的", "由公路管理机构或者公安机关交通管理部门责令改正，并依照有关法律、法规的规定处罚", .impose⟩
theorem rule_63873c4e4175_27 (e : Evidence) :
    inspectCase check_63873c4e4175_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63873c4e4175_27.situation = .yes ∧ e.responseScope check_63873c4e4175_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63873c4e4175_27.branch e = .yes ∧
    e.record check_63873c4e4175_27.branch check_63873c4e4175_27.response = .yes :=
  documented_iff check_63873c4e4175_27 e
example : tests check_63873c4e4175_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第七十五条（节选）　违反本条例第四十三条规定，未落实二十四小时值班制度或者值班人员无证上岗的，由消防救援机构责令改正，对直接负责的主管人员和其他直接责任人员处以警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_797aea3f5e44_75 : Rule :=
  ⟨"违反本条例第四十三条规定，未落实二十四小时值班制度或者值班人员无证上岗的", "由消防救援机构责令改正，对直接负责的主管人员和其他直接责任人员处以警告或者五百元以下罚款", .impose⟩
theorem rule_797aea3f5e44_75 (e : Evidence) :
    inspectCase check_797aea3f5e44_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_797aea3f5e44_75.situation = .yes ∧ e.responseScope check_797aea3f5e44_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_797aea3f5e44_75.branch e = .yes ∧
    e.record check_797aea3f5e44_75.branch check_797aea3f5e44_75.response = .yes :=
  documented_iff check_797aea3f5e44_75 e
example : tests check_797aea3f5e44_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第五十九条（节选）　排污单位或者个人违反环境法律、法规规定，除依法承担相应的行政责任外，造成环境损害或者生态破坏的，还应当依法承担相应的生态环境损害赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_9818ce7a0287_59 : Rule :=
  ⟨"排污单位或者个人违反环境法律、法规规定，除依法承担相应的行政责任外，造成环境损害或者生态破坏的", "还应当依法承担相应的生态环境损害赔偿责任", .compensate⟩
theorem rule_9818ce7a0287_59 (e : Evidence) :
    inspectCase check_9818ce7a0287_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9818ce7a0287_59.situation = .yes ∧ e.responseScope check_9818ce7a0287_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9818ce7a0287_59.branch e = .yes ∧
    e.record check_9818ce7a0287_59.branch check_9818ce7a0287_59.response = .yes :=
  documented_iff check_9818ce7a0287_59 e
example : tests check_9818ce7a0287_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第三十八条（节选）　违反本条例第十三条规定，驾驶未经登记的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_8b0b2a698710_38 : Rule :=
  ⟨"违反本条例第十三条规定，驾驶未经登记的电动自行车上道路行驶的", "由公安机关交通管理部门责令改正，处警告或者五十元罚款", .impose⟩
theorem rule_8b0b2a698710_38 (e : Evidence) :
    inspectCase check_8b0b2a698710_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b0b2a698710_38.situation = .yes ∧ e.responseScope check_8b0b2a698710_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b0b2a698710_38.branch e = .yes ∧
    e.record check_8b0b2a698710_38.branch check_8b0b2a698710_38.response = .yes :=
  documented_iff check_8b0b2a698710_38 e
example : tests check_8b0b2a698710_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第四十二条（节选）　违反本条例第二十四条规定，驾驶电动自行车载人影响通行安全的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_8b0b2a698710_42 : Rule :=
  ⟨"违反本条例第二十四条规定，驾驶电动自行车载人影响通行安全的", "由公安机关交通管理部门责令改正，处警告或者五十元罚款", .impose⟩
theorem rule_8b0b2a698710_42 (e : Evidence) :
    inspectCase check_8b0b2a698710_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b0b2a698710_42.situation = .yes ∧ e.responseScope check_8b0b2a698710_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b0b2a698710_42.branch e = .yes ∧
    e.record check_8b0b2a698710_42.branch check_8b0b2a698710_42.response = .yes :=
  documented_iff check_8b0b2a698710_42 e
example : tests check_8b0b2a698710_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十五条（节选）　对向学校乱收费、乱摊派、乱搭售的行为，学校不抵制、不举报的，由教育行政部门对学校直接负责的主管人员给予警告或者记过处分。
明示条件分句·处罚条件及认定核对
-/
def check_6a0d08999792_15 : Rule :=
  ⟨"对向学校乱收费、乱摊派、乱搭售的行为，学校不抵制、不举报的", "由教育行政部门对学校直接负责的主管人员给予警告或者记过处分", .impose⟩
theorem rule_6a0d08999792_15 (e : Evidence) :
    inspectCase check_6a0d08999792_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a0d08999792_15.situation = .yes ∧ e.responseScope check_6a0d08999792_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a0d08999792_15.branch e = .yes ∧
    e.record check_6a0d08999792_15.branch check_6a0d08999792_15.response = .yes :=
  documented_iff check_6a0d08999792_15 e
example : tests check_6a0d08999792_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十七条（节选）　义务教育阶段乱收费情况严重且整治不力的，由上级监察机关或者人民政府对当地人民政府和教育行政部门的责任人员，依法给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_6a0d08999792_17 : Rule :=
  ⟨"义务教育阶段乱收费情况严重且整治不力的", "由上级监察机关或者人民政府对当地人民政府和教育行政部门的责任人员，依法给予行政处分", .discipline⟩
theorem rule_6a0d08999792_17 (e : Evidence) :
    inspectCase check_6a0d08999792_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a0d08999792_17.situation = .yes ∧ e.responseScope check_6a0d08999792_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a0d08999792_17.branch e = .yes ∧
    e.record check_6a0d08999792_17.branch check_6a0d08999792_17.response = .yes :=
  documented_iff check_6a0d08999792_17 e
example : tests check_6a0d08999792_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第三十四条（节选）　损坏或者擅自移动警示标志的，由乡（镇）人民政府、街道办事处或者堤防管理部门责令其修复或者赔偿损失。
明示条件分句·赔偿和致损归属核对
-/
def check_8719fa7cbd7e_34 : Rule :=
  ⟨"损坏或者擅自移动警示标志的", "由乡（镇）人民政府、街道办事处或者堤防管理部门责令其修复或者赔偿损失", .compensate⟩
theorem rule_8719fa7cbd7e_34 (e : Evidence) :
    inspectCase check_8719fa7cbd7e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8719fa7cbd7e_34.situation = .yes ∧ e.responseScope check_8719fa7cbd7e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8719fa7cbd7e_34.branch e = .yes ∧
    e.record check_8719fa7cbd7e_34.branch check_8719fa7cbd7e_34.response = .yes :=
  documented_iff check_8719fa7cbd7e_34 e
example : tests check_8719fa7cbd7e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三十九条（节选）　违反本条例第十三条第三款规定，制造、散布和传播地震谣言，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ef08af2fbc0a_39 : Rule :=
  ⟨"违反本条例第十三条第三款规定，制造、散布和传播地震谣言，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_ef08af2fbc0a_39 (e : Evidence) :
    inspectCase check_ef08af2fbc0a_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef08af2fbc0a_39.situation = .yes ∧ e.responseScope check_ef08af2fbc0a_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef08af2fbc0a_39.branch e = .yes ∧
    e.record check_ef08af2fbc0a_39.branch check_ef08af2fbc0a_39.response = .yes :=
  documented_iff check_ef08af2fbc0a_39 e
example : tests check_ef08af2fbc0a_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十三条（节选）　食品生产经营者生产不符合食品安全标准的食品或者经营明知是不符合食品安全标准的食品，对消费者造成损害的，消费者除要求赔偿损失外，还可以依法向生产者或者经营者要求支付赔偿金。
明示条件分句·赔偿和致损归属核对
-/
def check_fc44524b33ec_93 : Rule :=
  ⟨"食品生产经营者生产不符合食品安全标准的食品或者经营明知是不符合食品安全标准的食品，对消费者造成损害的", "消费者除要求赔偿损失外，还可以依法向生产者或者经营者要求支付赔偿金", .compensate⟩
theorem rule_fc44524b33ec_93 (e : Evidence) :
    inspectCase check_fc44524b33ec_93 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fc44524b33ec_93.situation = .yes ∧ e.responseScope check_fc44524b33ec_93.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fc44524b33ec_93.branch e = .yes ∧
    e.record check_fc44524b33ec_93.branch check_fc44524b33ec_93.response = .yes :=
  documented_iff check_fc44524b33ec_93 e
example : tests check_fc44524b33ec_93 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
