import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第六十四条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_6c39065599ce_64 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_6c39065599ce_64 (e : Evidence) :
    applyRule check_6c39065599ce_64 e = result check_6c39065599ce_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c39065599ce_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c39065599ce_64.response = .yes :=
  triggered_iff check_6c39065599ce_64 e
example : tests check_6c39065599ce_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十八条（节选）　对违反本条例的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_e048484a5eee_38 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_e048484a5eee_38 (e : Evidence) :
    applyRule check_e048484a5eee_38 e = result check_e048484a5eee_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e048484a5eee_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e048484a5eee_38.response = .yes :=
  triggered_iff check_e048484a5eee_38 e
example : tests check_e048484a5eee_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第四十七条（节选）　对违反本条例的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_e295a5e49ce0_47 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_e295a5e49ce0_47 (e : Evidence) :
    applyRule check_e295a5e49ce0_47 e = result check_e295a5e49ce0_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e295a5e49ce0_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e295a5e49ce0_47.response = .yes :=
  triggered_iff check_e295a5e49ce0_47 e
example : tests check_e295a5e49ce0_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_09fa367ed826_46 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_09fa367ed826_46 (e : Evidence) :
    applyRule check_09fa367ed826_46 e = result check_09fa367ed826_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09fa367ed826_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09fa367ed826_46.response = .yes :=
  triggered_iff check_09fa367ed826_46 e
example : tests check_09fa367ed826_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第三十四条（节选）　新建、改建、扩建的建筑物对供水压力要求超过农村供水管网正常服务标准的，建筑物所有权人或者管理人应当自行配套建设二次供水设施。
完整前件与应办分支
-/
def check_dc4831d2befc_34 : Rule :=
  ⟨"新建、改建、扩建的建筑物对供水压力要求超过农村供水管网正常服务标准的", "建筑物所有权人或者管理人应当自行配套建设二次供水设施", .duty⟩
theorem rule_dc4831d2befc_34 (e : Evidence) :
    applyRule check_dc4831d2befc_34 e = result check_dc4831d2befc_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc4831d2befc_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc4831d2befc_34.response = .yes :=
  triggered_iff check_dc4831d2befc_34 e
example : tests check_dc4831d2befc_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五十四条（节选）　对违反本条例的行为，有关法律、法规规定了法律责任的，依照其规定执行。
完整前件与适用依据分支
-/
def check_7912c8cb29ce_54 : Rule :=
  ⟨"对违反本条例的行为，有关法律、法规规定了法律责任的", "依照其规定执行", .referral⟩
theorem rule_7912c8cb29ce_54 (e : Evidence) :
    applyRule check_7912c8cb29ce_54 e = result check_7912c8cb29ce_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7912c8cb29ce_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7912c8cb29ce_54.response = .yes :=
  triggered_iff check_7912c8cb29ce_54 e
example : tests check_7912c8cb29ce_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_0e7762a63ea7_45 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_0e7762a63ea7_45 (e : Evidence) :
    applyRule check_0e7762a63ea7_45 e = result check_0e7762a63ea7_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e7762a63ea7_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e7762a63ea7_45.response = .yes :=
  triggered_iff check_0e7762a63ea7_45 e
example : tests check_0e7762a63ea7_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十七条（节选）　对违反本条例的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_056e36bc6b07_47 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_056e36bc6b07_47 (e : Evidence) :
    applyRule check_056e36bc6b07_47 e = result check_056e36bc6b07_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_056e36bc6b07_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_056e36bc6b07_47.response = .yes :=
  triggered_iff check_056e36bc6b07_47 e
example : tests check_056e36bc6b07_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第六十九条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_1aa457435d95_69 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_1aa457435d95_69 (e : Evidence) :
    applyRule check_1aa457435d95_69 e = result check_1aa457435d95_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1aa457435d95_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1aa457435d95_69.response = .yes :=
  triggered_iff check_1aa457435d95_69 e
example : tests check_1aa457435d95_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、行政法规已经规定了法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_a9a199b748f7_53 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定了法律责任的", "适用其规定", .referral⟩
theorem rule_a9a199b748f7_53 (e : Evidence) :
    applyRule check_a9a199b748f7_53 e = result check_a9a199b748f7_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9a199b748f7_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9a199b748f7_53.response = .yes :=
  triggered_iff check_a9a199b748f7_53 e
example : tests check_a9a199b748f7_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第四十八条（节选）　对违反本条例的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_a63d5fe1ef8c_48 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_a63d5fe1ef8c_48 (e : Evidence) :
    applyRule check_a63d5fe1ef8c_48 e = result check_a63d5fe1ef8c_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a63d5fe1ef8c_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a63d5fe1ef8c_48.response = .yes :=
  triggered_iff check_a63d5fe1ef8c_48 e
example : tests check_a63d5fe1ef8c_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十六条（节选）　信教公民有进行经常性集体宗教活动需要，尚不具备条件申请设立宗教活动场所的，按照有关规定向县（市、区）宗教事务部门申请指定宗教临时活动地点。
完整前件与适用依据分支
-/
def check_7c497a7af6eb_26 : Rule :=
  ⟨"信教公民有进行经常性集体宗教活动需要，尚不具备条件申请设立宗教活动场所的", "按照有关规定向县（市、区）宗教事务部门申请指定宗教临时活动地点", .referral⟩
theorem rule_7c497a7af6eb_26 (e : Evidence) :
    applyRule check_7c497a7af6eb_26 e = result check_7c497a7af6eb_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c497a7af6eb_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c497a7af6eb_26.response = .yes :=
  triggered_iff check_7c497a7af6eb_26 e
example : tests check_7c497a7af6eb_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_7c497a7af6eb_51 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_7c497a7af6eb_51 (e : Evidence) :
    applyRule check_7c497a7af6eb_51 e = result check_7c497a7af6eb_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c497a7af6eb_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c497a7af6eb_51.response = .yes :=
  triggered_iff check_7c497a7af6eb_51 e
example : tests check_7c497a7af6eb_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十七条（节选）　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_b99f33e7e036_27 : Rule :=
  ⟨"企业、事业单位、社会组织处分职工，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_b99f33e7e036_27 (e : Evidence) :
    applyRule check_b99f33e7e036_27 e = result check_b99f33e7e036_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b99f33e7e036_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b99f33e7e036_27.response = .yes :=
  triggered_iff check_b99f33e7e036_27 e
example : tests check_b99f33e7e036_27 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第六十四条（节选）　对违反本办法的其他行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_e6aa27b1e2a6_64 : Rule :=
  ⟨"对违反本办法的其他行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_e6aa27b1e2a6_64 (e : Evidence) :
    applyRule check_e6aa27b1e2a6_64 e = result check_e6aa27b1e2a6_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6aa27b1e2a6_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6aa27b1e2a6_64.response = .yes :=
  triggered_iff check_e6aa27b1e2a6_64 e
example : tests check_e6aa27b1e2a6_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十三条（节选）　对违反本条例的行为，有关法律、法规、规章规定了法律责任的，依照其规定执行。
完整前件与适用依据分支
-/
def check_b44000a27e24_63 : Rule :=
  ⟨"对违反本条例的行为，有关法律、法规、规章规定了法律责任的", "依照其规定执行", .referral⟩
theorem rule_b44000a27e24_63 (e : Evidence) :
    applyRule check_b44000a27e24_63 e = result check_b44000a27e24_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b44000a27e24_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b44000a27e24_63.response = .yes :=
  triggered_iff check_b44000a27e24_63 e
example : tests check_b44000a27e24_63 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十九条（节选）　建设工程因改变使用功能需要提高抗震设防类别，或者因装修改造涉及抗震结构、承重构件的，其所有权人或者管理单位应当依法委托原设计单位或者具有相应资质等级的设计单位进行抗震加固设计，并报承担施工图审查的机构审查。
完整前件与应办分支
-/
def check_6d8e39b17234_39 : Rule :=
  ⟨"建设工程因改变使用功能需要提高抗震设防类别，或者因装修改造涉及抗震结构、承重构件的", "其所有权人或者管理单位应当依法委托原设计单位或者具有相应资质等级的设计单位进行抗震加固设计，并报承担施工图审查的机构审查", .duty⟩
theorem rule_6d8e39b17234_39 (e : Evidence) :
    applyRule check_6d8e39b17234_39 e = result check_6d8e39b17234_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d8e39b17234_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d8e39b17234_39.response = .yes :=
  triggered_iff check_6d8e39b17234_39 e
example : tests check_6d8e39b17234_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第四十四条（节选）　各级人民政府和有关部门组织志愿者、志愿服务组织到省外、境外开展志愿服务活动，符合本条例规定的奖励、优待情形的，依照本条例执行。
完整前件与适用依据分支
-/
def check_bc1e5508ad48_44 : Rule :=
  ⟨"各级人民政府和有关部门组织志愿者、志愿服务组织到省外、境外开展志愿服务活动，符合本条例规定的奖励、优待情形的", "依照本条例执行", .referral⟩
theorem rule_bc1e5508ad48_44 (e : Evidence) :
    applyRule check_bc1e5508ad48_44 e = result check_bc1e5508ad48_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc1e5508ad48_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc1e5508ad48_44.response = .yes :=
  triggered_iff check_bc1e5508ad48_44 e
example : tests check_bc1e5508ad48_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十六条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_9a2c971c9263_36 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_9a2c971c9263_36 (e : Evidence) :
    applyRule check_9a2c971c9263_36 e = result check_9a2c971c9263_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a2c971c9263_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a2c971c9263_36.response = .yes :=
  triggered_iff check_9a2c971c9263_36 e
example : tests check_9a2c971c9263_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_a9a5c0a9a0a5_41 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_a9a5c0a9a0a5_41 (e : Evidence) :
    applyRule check_a9a5c0a9a0a5_41 e = result check_a9a5c0a9a0a5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9a5c0a9a0a5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9a5c0a9a0a5_41.response = .yes :=
  triggered_iff check_a9a5c0a9a0a5_41 e
example : tests check_a9a5c0a9a0a5_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_c01ec17fe3ce_51 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_c01ec17fe3ce_51 (e : Evidence) :
    applyRule check_c01ec17fe3ce_51 e = result check_c01ec17fe3ce_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c01ec17fe3ce_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c01ec17fe3ce_51.response = .yes :=
  triggered_iff check_c01ec17fe3ce_51 e
example : tests check_c01ec17fe3ce_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第五十条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_b778c354ebb3_50 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_b778c354ebb3_50 (e : Evidence) :
    applyRule check_b778c354ebb3_50 e = result check_b778c354ebb3_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b778c354ebb3_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b778c354ebb3_50.response = .yes :=
  triggered_iff check_b778c354ebb3_50 e
example : tests check_b778c354ebb3_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二十条（节选）　经批准饲养的，按照有关规定严格管理。
完整前件与适用依据分支
-/
def check_ed99be269c28_20 : Rule :=
  ⟨"经批准饲养的", "按照有关规定严格管理", .referral⟩
theorem rule_ed99be269c28_20 (e : Evidence) :
    applyRule check_ed99be269c28_20 e = result check_ed99be269c28_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed99be269c28_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed99be269c28_20.response = .yes :=
  triggered_iff check_ed99be269c28_20 e
example : tests check_ed99be269c28_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第二十五条（节选）　业主大会对业主投票权的计算有约定的，从其约定。
完整前件与适用依据分支
-/
def check_4a45af942e52_25 : Rule :=
  ⟨"业主大会对业主投票权的计算有约定的", "从其约定", .referral⟩
theorem rule_4a45af942e52_25 (e : Evidence) :
    applyRule check_4a45af942e52_25 e = result check_4a45af942e52_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a45af942e52_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a45af942e52_25.response = .yes :=
  triggered_iff check_4a45af942e52_25 e
example : tests check_4a45af942e52_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_8055cd1bac91_55 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_8055cd1bac91_55 (e : Evidence) :
    applyRule check_8055cd1bac91_55 e = result check_8055cd1bac91_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8055cd1bac91_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8055cd1bac91_55.response = .yes :=
  triggered_iff check_8055cd1bac91_55 e
example : tests check_8055cd1bac91_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第十条（节选）　对持二孩生育证明的怀孕妇女违法私自终止妊娠的，不再批准其生育申请。
完整前件与排除分支
-/
def check_5dbd15b1fc65_10 : Rule :=
  ⟨"对持二孩生育证明的怀孕妇女违法私自终止妊娠的", "不再批准其生育申请", .exclusion⟩
theorem rule_5dbd15b1fc65_10 (e : Evidence) :
    applyRule check_5dbd15b1fc65_10 e = result check_5dbd15b1fc65_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5dbd15b1fc65_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5dbd15b1fc65_10.response = .yes :=
  triggered_iff check_5dbd15b1fc65_10 e
example : tests check_5dbd15b1fc65_10 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第五十四条（节选）　对违反本条例的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_6858842852fa_54 : Rule :=
  ⟨"对违反本条例的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_6858842852fa_54 (e : Evidence) :
    applyRule check_6858842852fa_54 e = result check_6858842852fa_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6858842852fa_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6858842852fa_54.response = .yes :=
  triggered_iff check_6858842852fa_54 e
example : tests check_6858842852fa_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十八条（节选）　对违反本条例规定的行为，法律、行政法规已经规定了法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_2ea357cf28ea_58 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定了法律责任的", "适用其规定", .referral⟩
theorem rule_2ea357cf28ea_58 (e : Evidence) :
    applyRule check_2ea357cf28ea_58 e = result check_2ea357cf28ea_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ea357cf28ea_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ea357cf28ea_58.response = .yes :=
  triggered_iff check_2ea357cf28ea_58 e
example : tests check_2ea357cf28ea_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第四十七条（节选）　违反本条例规定，自然人、法人或者其他组织侵犯红十字会合法权益的，该红十字会有权依法提请同级人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_4a2b9f1a077d_47 : Rule :=
  ⟨"违反本条例规定，自然人、法人或者其他组织侵犯红十字会合法权益的", "该红十字会有权依法提请同级人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_4a2b9f1a077d_47 (e : Evidence) :
    applyRule check_4a2b9f1a077d_47 e = result check_4a2b9f1a077d_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a2b9f1a077d_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a2b9f1a077d_47.response = .yes :=
  triggered_iff check_4a2b9f1a077d_47 e
example : tests check_4a2b9f1a077d_47 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第四十条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_da4d6a09815e_40 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_da4d6a09815e_40 (e : Evidence) :
    applyRule check_da4d6a09815e_40 e = result check_da4d6a09815e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da4d6a09815e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da4d6a09815e_40.response = .yes :=
  triggered_iff check_da4d6a09815e_40 e
example : tests check_da4d6a09815e_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十九条（节选）　违反本条例规定，篡改统计资料、编造虚假数据，骗取荣誉称号、物质奖励或者晋升职务的，由做出有关决定的机关或者其上级机关、监察机关取消其荣誉称号、追缴物质奖励和撤销晋升的职务。
完整前件与指定办理分支
-/
def check_4a8782d81a4a_19 : Rule :=
  ⟨"违反本条例规定，篡改统计资料、编造虚假数据，骗取荣誉称号、物质奖励或者晋升职务的", "由做出有关决定的机关或者其上级机关、监察机关取消其荣誉称号、追缴物质奖励和撤销晋升的职务", .assignment⟩
theorem rule_4a8782d81a4a_19 (e : Evidence) :
    applyRule check_4a8782d81a4a_19 e = result check_4a8782d81a4a_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a8782d81a4a_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a8782d81a4a_19.response = .yes :=
  triggered_iff check_4a8782d81a4a_19 e
example : tests check_4a8782d81a4a_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第四十一条（节选）　用人单位违反国家和省有关职业病防治规定，给劳动者造成损害的，应当承担民事责任。
完整前件与应办分支
-/
def check_35c975c35eb8_41 : Rule :=
  ⟨"用人单位违反国家和省有关职业病防治规定，给劳动者造成损害的", "应当承担民事责任", .duty⟩
theorem rule_35c975c35eb8_41 (e : Evidence) :
    applyRule check_35c975c35eb8_41 e = result check_35c975c35eb8_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35c975c35eb8_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35c975c35eb8_41.response = .yes :=
  triggered_iff check_35c975c35eb8_41 e
example : tests check_35c975c35eb8_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_e5fa8420741b_34 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_e5fa8420741b_34 (e : Evidence) :
    applyRule check_e5fa8420741b_34 e = result check_e5fa8420741b_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5fa8420741b_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5fa8420741b_34.response = .yes :=
  triggered_iff check_e5fa8420741b_34 e
example : tests check_e5fa8420741b_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第三十九条（节选）　违反本条例其他规定，国家法律、法规有规定的，由县级以上市场监督管理部门或者其他有关行政管理部门依照其规定执行。
完整前件与指定办理分支
-/
def check_aa7b921a7565_39 : Rule :=
  ⟨"违反本条例其他规定，国家法律、法规有规定的", "由县级以上市场监督管理部门或者其他有关行政管理部门依照其规定执行", .assignment⟩
theorem rule_aa7b921a7565_39 (e : Evidence) :
    applyRule check_aa7b921a7565_39 e = result check_aa7b921a7565_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa7b921a7565_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa7b921a7565_39.response = .yes :=
  triggered_iff check_aa7b921a7565_39 e
example : tests check_aa7b921a7565_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_4df7a8190f50_42 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_4df7a8190f50_42 (e : Evidence) :
    applyRule check_4df7a8190f50_42 e = result check_4df7a8190f50_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4df7a8190f50_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4df7a8190f50_42.response = .yes :=
  triggered_iff check_4df7a8190f50_42 e
example : tests check_4df7a8190f50_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_14f0b1457cd0_46 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_14f0b1457cd0_46 (e : Evidence) :
    applyRule check_14f0b1457cd0_46 e = result check_14f0b1457cd0_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14f0b1457cd0_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14f0b1457cd0_46.response = .yes :=
  triggered_iff check_14f0b1457cd0_46 e
example : tests check_14f0b1457cd0_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
