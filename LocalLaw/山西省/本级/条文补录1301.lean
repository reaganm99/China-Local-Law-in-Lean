import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十六条（节选）　主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_adb3eff7335a_36 : Rule := ⟨.direct, "主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_adb3eff7335a_36 (e : Evidence) :
    review check_adb3eff7335a_36 e = .conflict ↔ conflictFacts check_adb3eff7335a_36 e :=
  conflict_iff check_adb3eff7335a_36 e
example : tests check_adb3eff7335a_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十二条（节选）　禁止在五台山文化景观保护范围内从事危害五台山文化景观安全或者影响环境风貌的建设活动。
直接禁止行为
-/
def check_92055c2e7f47_12 : Rule := ⟨.direct, "", "", "在五台山文化景观保护范围内从事危害五台山文化景观安全或者影响环境风貌的建设活动"⟩
theorem rule_92055c2e7f47_12 (e : Evidence) :
    review check_92055c2e7f47_12 e = .conflict ↔ conflictFacts check_92055c2e7f47_12 e :=
  conflict_iff check_92055c2e7f47_12 e
example : tests check_92055c2e7f47_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十二条（节选）　非法定理由，企业不得单方解除劳动合同。
直接禁止行为
-/
def check_fa111cf5f5b2_12 : Rule := ⟨.direct, "非法定理由，企业", "", "单方解除劳动合同"⟩
theorem rule_fa111cf5f5b2_12 (e : Evidence) :
    review check_fa111cf5f5b2_12 e = .conflict ↔ conflictFacts check_fa111cf5f5b2_12 e :=
  conflict_iff check_fa111cf5f5b2_12 e
example : tests check_fa111cf5f5b2_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第五条（节选）　依法签订的集体合同对企业和企业全体职工具有约束力，企业制定的规章制度不得与集体合同相抵触。
直接禁止行为
-/
def check_ba35a0ef2261_5 : Rule := ⟨.direct, "依法签订的集体合同对企业和企业全体职工具有约束力，企业制定的规章制度", "", "与集体合同相抵触"⟩
theorem rule_ba35a0ef2261_5 (e : Evidence) :
    review check_ba35a0ef2261_5 e = .conflict ↔ conflictFacts check_ba35a0ef2261_5 e :=
  conflict_iff check_ba35a0ef2261_5 e
example : tests check_ba35a0ef2261_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第七条（节选）　省人民政府有关部门，设区的市、县（市、区）人民政府原许可部门不得要求再加盖本部门行政公章或者行政审批专用章。
直接禁止行为
-/
def check_1d01b2bea735_7 : Rule := ⟨.direct, "省人民政府有关部门，设区的市、县（市、区）人民政府原许可部门", "", "要求再加盖本部门行政公章或者行政审批专用章"⟩
theorem rule_1d01b2bea735_7 (e : Evidence) :
    review check_1d01b2bea735_7 e = .conflict ↔ conflictFacts check_1d01b2bea735_7 e :=
  conflict_iff check_1d01b2bea735_7 e
example : tests check_1d01b2bea735_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十七条（节选）　在采暖供热期内，不得进行年度供热设施检修。
直接禁止行为
-/
def check_e238e6cd1021_37 : Rule := ⟨.direct, "在采暖供热期内，", "", "进行年度供热设施检修"⟩
theorem rule_e238e6cd1021_37 (e : Evidence) :
    review check_e238e6cd1021_37 e = .conflict ↔ conflictFacts check_e238e6cd1021_37 e :=
  conflict_iff check_e238e6cd1021_37 e
example : tests check_e238e6cd1021_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十九条（节选）　禁止在雁门关农牧交错带内经营、使用剧毒、高毒农药。
直接禁止行为
-/
def check_a060a236c9e1_19 : Rule := ⟨.direct, "", "", "在雁门关农牧交错带内经营、使用剧毒、高毒农药"⟩
theorem rule_a060a236c9e1_19 (e : Evidence) :
    review check_a060a236c9e1_19 e = .conflict ↔ conflictFacts check_a060a236c9e1_19 e :=
  conflict_iff check_a060a236c9e1_19 e
example : tests check_a060a236c9e1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十三条（节选）　雁门关农牧交错带发展专项资金不得挪作他用。
直接禁止行为
-/
def check_a060a236c9e1_33 : Rule := ⟨.direct, "雁门关农牧交错带发展专项资金", "", "挪作他用"⟩
theorem rule_a060a236c9e1_33 (e : Evidence) :
    review check_a060a236c9e1_33 e = .conflict ↔ conflictFacts check_a060a236c9e1_33 e :=
  conflict_iff check_a060a236c9e1_33 e
example : tests check_a060a236c9e1_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第十二条（节选）　建设单位不得将信息化工程发包给不具备相应资质的单位；
直接禁止行为
-/
def check_5116096802ad_12 : Rule := ⟨.direct, "建设单位", "", "将信息化工程发包给不具备相应资质的单位"⟩
theorem rule_5116096802ad_12 (e : Evidence) :
    review check_5116096802ad_12 e = .conflict ↔ conflictFacts check_5116096802ad_12 e :=
  conflict_iff check_5116096802ad_12 e
example : tests check_5116096802ad_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第十条（节选）　不得开展与公共文化设施功能、用途不符的服务活动。
直接禁止行为
-/
def check_e37694a748cb_10 : Rule := ⟨.direct, "", "", "开展与公共文化设施功能、用途不符的服务活动"⟩
theorem rule_e37694a748cb_10 (e : Evidence) :
    review check_e37694a748cb_10 e = .conflict ↔ conflictFacts check_e37694a748cb_10 e :=
  conflict_iff check_e37694a748cb_10 e
example : tests check_e37694a748cb_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十六条（节选）　禁止在公路建筑控制区内设立为车辆补充燃料的场所、设施等建筑物和构筑物。
直接禁止行为
-/
def check_42190a381f1e_26 : Rule := ⟨.direct, "", "", "在公路建筑控制区内设立为车辆补充燃料的场所、设施等建筑物和构筑物"⟩
theorem rule_42190a381f1e_26 (e : Evidence) :
    review check_42190a381f1e_26 e = .conflict ↔ conflictFacts check_42190a381f1e_26 e :=
  conflict_iff check_42190a381f1e_26 e
example : tests check_42190a381f1e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第二十七条（节选）　农机户和农业机械服务组织的合法权益受法律保护，任何组织和个人不得侵占、强制使用或者无偿调拨其资产。
直接禁止行为
-/
def check_b56e1dea9421_27 : Rule := ⟨.direct, "农机户和农业机械服务组织的合法权益受法律保护，任何组织和个人", "", "侵占、强制使用或者无偿调拨其资产"⟩
theorem rule_b56e1dea9421_27 (e : Evidence) :
    review check_b56e1dea9421_27 e = .conflict ↔ conflictFacts check_b56e1dea9421_27 e :=
  conflict_iff check_b56e1dea9421_27 e
example : tests check_b56e1dea9421_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十八条（节选）　禁止将农产品与有毒有害物质一同储存、运输。
直接禁止行为
-/
def check_9d0126ff3feb_28 : Rule := ⟨.direct, "", "", "将农产品与有毒有害物质一同储存、运输"⟩
theorem rule_9d0126ff3feb_28 (e : Evidence) :
    review check_9d0126ff3feb_28 e = .conflict ↔ conflictFacts check_9d0126ff3feb_28 e :=
  conflict_iff check_9d0126ff3feb_28 e
example : tests check_9d0126ff3feb_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第三十条（节选）　禁止生产经营假、劣农作物种子。
直接禁止行为
-/
def check_9b896986ddf7_30 : Rule := ⟨.direct, "", "", "生产经营假、劣农作物种子"⟩
theorem rule_9b896986ddf7_30 (e : Evidence) :
    review check_9b896986ddf7_30 e = .conflict ↔ conflictFacts check_9b896986ddf7_30 e :=
  conflict_iff check_9b896986ddf7_30 e
example : tests check_9b896986ddf7_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第二十七条（节选）　禁止侮辱、体罚、殴打、非法搜查和非法拘禁农民工。
直接禁止行为
-/
def check_18d161dd8ce5_27 : Rule := ⟨.direct, "", "", "侮辱、体罚、殴打、非法搜查和非法拘禁农民工"⟩
theorem rule_18d161dd8ce5_27 (e : Evidence) :
    review check_18d161dd8ce5_27 e = .conflict ↔ conflictFacts check_18d161dd8ce5_27 e :=
  conflict_iff check_18d161dd8ce5_27 e
example : tests check_18d161dd8ce5_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十六条（节选）　劳动合同文本由用人单位和劳动者各执1份，用人单位不得代劳动者保管。
直接禁止行为
-/
def check_7eb5d47f2ead_16 : Rule := ⟨.direct, "劳动合同文本由用人单位和劳动者各执1份，用人单位", "", "代劳动者保管"⟩
theorem rule_7eb5d47f2ead_16 (e : Evidence) :
    review check_7eb5d47f2ead_16 e = .conflict ↔ conflictFacts check_7eb5d47f2ead_16 e :=
  conflict_iff check_7eb5d47f2ead_16 e
example : tests check_7eb5d47f2ead_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十一条（节选）　在一次选举中落选的代表候选人，不得再提名推荐为其他选区或者选举单位的代表候选人。
直接禁止行为
-/
def check_4d4f4eb0ccae_41 : Rule := ⟨.direct, "在一次选举中落选的代表候选人，", "", "再提名推荐为其他选区或者选举单位的代表候选人"⟩
theorem rule_4d4f4eb0ccae_41 (e : Evidence) :
    review check_4d4f4eb0ccae_41 e = .conflict ↔ conflictFacts check_4d4f4eb0ccae_41 e :=
  conflict_iff check_4d4f4eb0ccae_41 e
example : tests check_4d4f4eb0ccae_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十五条（节选）　选举人在填写选票时，任何人不得干预、诱导或者暗示。
直接禁止行为
-/
def check_4d4f4eb0ccae_45 : Rule := ⟨.direct, "选举人在填写选票时，任何人", "", "干预、诱导或者暗示"⟩
theorem rule_4d4f4eb0ccae_45 (e : Evidence) :
    review check_4d4f4eb0ccae_45 e = .conflict ↔ conflictFacts check_4d4f4eb0ccae_45 e :=
  conflict_iff check_4d4f4eb0ccae_45 e
example : tests check_4d4f4eb0ccae_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十九条（节选）　不得采取虚假宣传、恶意压低收费等不正当手段承揽房屋征收评估业务；
直接禁止行为
-/
def check_26b4a3b2de48_39 : Rule := ⟨.direct, "", "", "采取虚假宣传、恶意压低收费等不正当手段承揽房屋征收评估业务"⟩
theorem rule_26b4a3b2de48_39 (e : Evidence) :
    review check_26b4a3b2de48_39 e = .conflict ↔ conflictFacts check_26b4a3b2de48_39 e :=
  conflict_iff check_26b4a3b2de48_39 e
example : tests check_26b4a3b2de48_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第二十四条（节选）　不得以土地整治的名义开采矿产资源。
直接禁止行为
-/
def check_eda67111f45a_24 : Rule := ⟨.direct, "", "", "以土地整治的名义开采矿产资源"⟩
theorem rule_eda67111f45a_24 (e : Evidence) :
    review check_eda67111f45a_24 e = .conflict ↔ conflictFacts check_eda67111f45a_24 e :=
  conflict_iff check_eda67111f45a_24 e
example : tests check_eda67111f45a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十二条（节选）　禁止将已经分类投放的生活垃圾混合收集、运输。
直接禁止行为
-/
def check_87fdbc05e6f0_22 : Rule := ⟨.direct, "", "", "将已经分类投放的生活垃圾混合收集、运输"⟩
theorem rule_87fdbc05e6f0_22 (e : Evidence) :
    review check_87fdbc05e6f0_22 e = .conflict ↔ conflictFacts check_87fdbc05e6f0_22 e :=
  conflict_iff check_87fdbc05e6f0_22 e
example : tests check_87fdbc05e6f0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十四条（节选）　不得在运输过程中沿途丢弃、遗撒生活垃圾或者滴漏渗滤液。
直接禁止行为
-/
def check_87fdbc05e6f0_24 : Rule := ⟨.direct, "", "", "在运输过程中沿途丢弃、遗撒生活垃圾或者滴漏渗滤液"⟩
theorem rule_87fdbc05e6f0_24 (e : Evidence) :
    review check_87fdbc05e6f0_24 e = .conflict ↔ conflictFacts check_87fdbc05e6f0_24 e :=
  conflict_iff check_87fdbc05e6f0_24 e
example : tests check_87fdbc05e6f0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第三十条（节选）　禁止单位和个人使用高音喇叭、音响器材等发出超过国家标准的噪声干扰周围居民生活。
直接禁止行为
-/
def check_6a364033d690_30 : Rule := ⟨.direct, "", "", "单位和个人使用高音喇叭、音响器材等发出超过国家标准的噪声干扰周围居民生活"⟩
theorem rule_6a364033d690_30 (e : Evidence) :
    review check_6a364033d690_30 e = .conflict ↔ conflictFacts check_6a364033d690_30 e :=
  conflict_iff check_6a364033d690_30 e
example : tests check_6a364033d690_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十条（节选）　机动车和非机动车不得乱停乱放。
直接禁止行为
-/
def check_6a364033d690_40 : Rule := ⟨.direct, "机动车和非机动车", "", "乱停乱放"⟩
theorem rule_6a364033d690_40 (e : Evidence) :
    review check_6a364033d690_40 e = .conflict ↔ conflictFacts check_6a364033d690_40 e :=
  conflict_iff check_6a364033d690_40 e
example : tests check_6a364033d690_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十二条（节选）　用水单位和个人不得擅自改变用水性质和转让计划用水指标。
擅自行为限制
-/
def check_30a492a1f802_22 : Rule := ⟨.unilateral, "用水单位和个人", "擅自", "改变用水性质和转让计划用水指标"⟩
theorem rule_30a492a1f802_22 (e : Evidence) :
    review check_30a492a1f802_22 e = .conflict ↔ conflictFacts check_30a492a1f802_22 e :=
  conflict_iff check_30a492a1f802_22 e
example : tests check_30a492a1f802_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十四条（节选）　外商投资企业工会的财产、经费，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_0fb94d727ff2_34 : Rule := ⟨.direct, "外商投资企业工会的财产、经费，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_0fb94d727ff2_34 (e : Evidence) :
    review check_0fb94d727ff2_34 e = .conflict ↔ conflictFacts check_0fb94d727ff2_34 e :=
  conflict_iff check_0fb94d727ff2_34 e
example : tests check_0fb94d727ff2_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十六条（节选）　工会所属的企业、事业单位的合法权益受法律保护，其隶属关系不得随意改变。
直接禁止行为
-/
def check_0fb94d727ff2_36 : Rule := ⟨.direct, "工会所属的企业、事业单位的合法权益受法律保护，其隶属关系", "", "随意改变"⟩
theorem rule_0fb94d727ff2_36 (e : Evidence) :
    review check_0fb94d727ff2_36 e = .conflict ↔ conflictFacts check_0fb94d727ff2_36 e :=
  conflict_iff check_0fb94d727ff2_36 e
example : tests check_0fb94d727ff2_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第三十四条（节选）　机动车排放检验机构及其负责人对检验数据的真实性和准确性负责，不得伪造排放检验结果或者出具虚假的排放检验报告。
直接禁止行为
-/
def check_224eedd27f0b_34 : Rule := ⟨.direct, "机动车排放检验机构及其负责人对检验数据的真实性和准确性负责，", "", "伪造排放检验结果或者出具虚假的排放检验报告"⟩
theorem rule_224eedd27f0b_34 (e : Evidence) :
    review check_224eedd27f0b_34 e = .conflict ↔ conflictFacts check_224eedd27f0b_34 e :=
  conflict_iff check_224eedd27f0b_34 e
example : tests check_224eedd27f0b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第三十五条（节选）　正常状态下排放黑烟等明显可视大气污染物的机动车，不得上道路行驶。
直接禁止行为
-/
def check_224eedd27f0b_35 : Rule := ⟨.direct, "正常状态下排放黑烟等明显可视大气污染物的机动车，", "", "上道路行驶"⟩
theorem rule_224eedd27f0b_35 (e : Evidence) :
    review check_224eedd27f0b_35 e = .conflict ↔ conflictFacts check_224eedd27f0b_35 e :=
  conflict_iff check_224eedd27f0b_35 e
example : tests check_224eedd27f0b_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第三十七条（节选）　抽检、路检不得收取费用。
直接禁止行为
-/
def check_224eedd27f0b_37 : Rule := ⟨.direct, "抽检、路检", "", "收取费用"⟩
theorem rule_224eedd27f0b_37 (e : Evidence) :
    review check_224eedd27f0b_37 e = .conflict ↔ conflictFacts check_224eedd27f0b_37 e :=
  conflict_iff check_224eedd27f0b_37 e
example : tests check_224eedd27f0b_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四十五条（节选）　在运输过程中不得遗撒、泄漏物料。
直接禁止行为
-/
def check_224eedd27f0b_45 : Rule := ⟨.direct, "在运输过程中", "", "遗撒、泄漏物料"⟩
theorem rule_224eedd27f0b_45 (e : Evidence) :
    review check_224eedd27f0b_45 e = .conflict ↔ conflictFacts check_224eedd27f0b_45 e :=
  conflict_iff check_224eedd27f0b_45 e
example : tests check_224eedd27f0b_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四十九条（节选）　禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
直接禁止行为
-/
def check_224eedd27f0b_49 : Rule := ⟨.direct, "", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_224eedd27f0b_49 (e : Evidence) :
    review check_224eedd27f0b_49 e = .conflict ↔ conflictFacts check_224eedd27f0b_49 e :=
  conflict_iff check_224eedd27f0b_49 e
example : tests check_224eedd27f0b_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十九条（节选）　严禁使用非法改装、报废、安全设施不全、不符合机动车国家安全技术标准等存在事故隐患的车辆从事道路运输。
直接禁止行为
-/
def check_d5ea0dcba52e_39 : Rule := ⟨.direct, "", "", "使用非法改装、报废、安全设施不全、不符合机动车国家安全技术标准等存在事故隐患的车辆从事道路运输"⟩
theorem rule_d5ea0dcba52e_39 (e : Evidence) :
    review check_d5ea0dcba52e_39 e = .conflict ↔ conflictFacts check_d5ea0dcba52e_39 e :=
  conflict_iff check_d5ea0dcba52e_39 e
example : tests check_d5ea0dcba52e_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十一条（节选）　禁止新建低于国家或者省规定标准的矿山。
直接禁止行为
-/
def check_d5ea0dcba52e_41 : Rule := ⟨.direct, "", "", "新建低于国家或者省规定标准的矿山"⟩
theorem rule_d5ea0dcba52e_41 (e : Evidence) :
    review check_d5ea0dcba52e_41 e = .conflict ↔ conflictFacts check_d5ea0dcba52e_41 e :=
  conflict_iff check_d5ea0dcba52e_41 e
example : tests check_d5ea0dcba52e_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十二条（节选）　禁止在居民区和重要工业设施上游直接威胁范围内新建山谷型、傍山型尾矿库。
直接禁止行为
-/
def check_d5ea0dcba52e_42 : Rule := ⟨.direct, "", "", "在居民区和重要工业设施上游直接威胁范围内新建山谷型、傍山型尾矿库"⟩
theorem rule_d5ea0dcba52e_42 (e : Evidence) :
    review check_d5ea0dcba52e_42 e = .conflict ↔ conflictFacts check_d5ea0dcba52e_42 e :=
  conflict_iff check_d5ea0dcba52e_42 e
example : tests check_d5ea0dcba52e_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十四条（节选）　禁止销售、超范围散发宗教内部资料性出版物。
直接禁止行为
-/
def check_3db002981768_24 : Rule := ⟨.direct, "", "", "销售、超范围散发宗教内部资料性出版物"⟩
theorem rule_3db002981768_24 (e : Evidence) :
    review check_3db002981768_24 e = .conflict ↔ conflictFacts check_3db002981768_24 e :=
  conflict_iff check_3db002981768_24 e
example : tests check_3db002981768_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十九条（节选）　义务教育阶段学校教师不得组织有偿家教；
直接禁止行为
-/
def check_2a9cad52974b_29 : Rule := ⟨.direct, "义务教育阶段学校教师", "", "组织有偿家教"⟩
theorem rule_2a9cad52974b_29 (e : Evidence) :
    review check_2a9cad52974b_29 e = .conflict ↔ conflictFacts check_2a9cad52974b_29 e :=
  conflict_iff check_2a9cad52974b_29 e
example : tests check_2a9cad52974b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第九条（节选）　经依法批准的国土空间规划是各类开发、保护、建设活动的基本依据，不得在国土空间规划体系之外另设其他空间规划。
直接禁止行为
-/
def check_d2a70db78af1_9 : Rule := ⟨.direct, "经依法批准的国土空间规划是各类开发、保护、建设活动的基本依据，", "", "在国土空间规划体系之外另设其他空间规划"⟩
theorem rule_d2a70db78af1_9 (e : Evidence) :
    review check_d2a70db78af1_9 e = .conflict ↔ conflictFacts check_d2a70db78af1_9 e :=
  conflict_iff check_d2a70db78af1_9 e
example : tests check_d2a70db78af1_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十四条（节选）　各级人民政府和学校举办者应保证教师工资按月足额发放，任何单位和个人不得克扣、挪用或拖欠。
直接禁止行为
-/
def check_5f6d882f3b18_14 : Rule := ⟨.direct, "各级人民政府和学校举办者应保证教师工资按月足额发放，任何单位和个人", "", "克扣、挪用或拖欠"⟩
theorem rule_5f6d882f3b18_14 (e : Evidence) :
    review check_5f6d882f3b18_14 e = .conflict ↔ conflictFacts check_5f6d882f3b18_14 e :=
  conflict_iff check_5f6d882f3b18_14 e
example : tests check_5f6d882f3b18_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第十八条（节选）　正常晋级增薪不得冲销浮动工资和浮动后固定的工资。
直接禁止行为
-/
def check_5f6d882f3b18_18 : Rule := ⟨.direct, "正常晋级增薪", "", "冲销浮动工资和浮动后固定的工资"⟩
theorem rule_5f6d882f3b18_18 (e : Evidence) :
    review check_5f6d882f3b18_18 e = .conflict ↔ conflictFacts check_5f6d882f3b18_18 e :=
  conflict_iff check_5f6d882f3b18_18 e
example : tests check_5f6d882f3b18_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第十五条（节选）　村民代表名单由所在村的村民委员会报乡（镇）人民政府备案.任何组织和个人不得指定、委派或者随意更换村民代表。
直接禁止行为
-/
def check_496b186005d9_15 : Rule := ⟨.direct, "村民代表名单由所在村的村民委员会报乡（镇）人民政府备案.任何组织和个人", "", "指定、委派或者随意更换村民代表"⟩
theorem rule_496b186005d9_15 (e : Evidence) :
    review check_496b186005d9_15 e = .conflict ↔ conflictFacts check_496b186005d9_15 e :=
  conflict_iff check_496b186005d9_15 e
example : tests check_496b186005d9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十二条（节选）　禁止采集或者采伐国家和省重点保护的天然林木种质资源。
直接禁止行为
-/
def check_06e6f8ea9e51_22 : Rule := ⟨.direct, "", "", "采集或者采伐国家和省重点保护的天然林木种质资源"⟩
theorem rule_06e6f8ea9e51_22 (e : Evidence) :
    review check_06e6f8ea9e51_22 e = .conflict ↔ conflictFacts check_06e6f8ea9e51_22 e :=
  conflict_iff check_06e6f8ea9e51_22 e
example : tests check_06e6f8ea9e51_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十四条（节选）　禁止在污染超标的水域从事养殖生产。
直接禁止行为
-/
def check_5926530a6f55_14 : Rule := ⟨.direct, "", "", "在污染超标的水域从事养殖生产"⟩
theorem rule_5926530a6f55_14 (e : Evidence) :
    review check_5926530a6f55_14 e = .conflict ↔ conflictFacts check_5926530a6f55_14 e :=
  conflict_iff check_5926530a6f55_14 e
example : tests check_5926530a6f55_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十五条（节选）　任何单位和个人，都不得在重点渔业水域的保护区内新建排污口；
直接禁止行为
-/
def check_5926530a6f55_25 : Rule := ⟨.direct, "任何单位和个人，都", "", "在重点渔业水域的保护区内新建排污口"⟩
theorem rule_5926530a6f55_25 (e : Evidence) :
    review check_5926530a6f55_25 e = .conflict ↔ conflictFacts check_5926530a6f55_25 e :=
  conflict_iff check_5926530a6f55_25 e
example : tests check_5926530a6f55_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十六条（节选）　禁止在养殖水域沤麻和洗涤有毒的器具及包装物品。
直接禁止行为
-/
def check_5926530a6f55_26 : Rule := ⟨.direct, "", "", "在养殖水域沤麻和洗涤有毒的器具及包装物品"⟩
theorem rule_5926530a6f55_26 (e : Evidence) :
    review check_5926530a6f55_26 e = .conflict ↔ conflictFacts check_5926530a6f55_26 e :=
  conflict_iff check_5926530a6f55_26 e
example : tests check_5926530a6f55_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十一条（节选）　任何人不得胁迫、诱骗或者利用老年人乞讨。
直接禁止行为
-/
def check_d192356ce639_21 : Rule := ⟨.direct, "任何人", "", "胁迫、诱骗或者利用老年人乞讨"⟩
theorem rule_d192356ce639_21 (e : Evidence) :
    review check_d192356ce639_21 e = .conflict ↔ conflictFacts check_d192356ce639_21 e :=
  conflict_iff check_d192356ce639_21 e
example : tests check_d192356ce639_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第二十八条（节选）　用人单位不得设置妨碍职业学校毕业生平等就业、公平竞争的报考、录用、聘用条件。
直接禁止行为
-/
def check_aece02b685da_28 : Rule := ⟨.direct, "用人单位", "", "设置妨碍职业学校毕业生平等就业、公平竞争的报考、录用、聘用条件"⟩
theorem rule_aece02b685da_28 (e : Evidence) :
    review check_aece02b685da_28 e = .conflict ↔ conflictFacts check_aece02b685da_28 e :=
  conflict_iff check_aece02b685da_28 e
example : tests check_aece02b685da_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十三条（节选）　机动车的安全技术检验由依法取得安全技术检验资质的机构进行，任何单位不得要求机动车到指定的场所进行检验。
直接禁止行为
-/
def check_4729a5747ba5_13 : Rule := ⟨.direct, "机动车的安全技术检验由依法取得安全技术检验资质的机构进行，任何单位", "", "要求机动车到指定的场所进行检验"⟩
theorem rule_4729a5747ba5_13 (e : Evidence) :
    review check_4729a5747ba5_13 e = .conflict ↔ conflictFacts check_4729a5747ba5_13 e :=
  conflict_iff check_4729a5747ba5_13 e
example : tests check_4729a5747ba5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十八条（节选）　非下肢残疾的人不得驾驶残疾人机动轮椅车。
直接禁止行为
-/
def check_4729a5747ba5_18 : Rule := ⟨.direct, "非下肢残疾的人", "", "驾驶残疾人机动轮椅车"⟩
theorem rule_4729a5747ba5_18 (e : Evidence) :
    review check_4729a5747ba5_18 e = .conflict ↔ conflictFacts check_4729a5747ba5_18 e :=
  conflict_iff check_4729a5747ba5_18 e
example : tests check_4729a5747ba5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十条（节选）　禁止使用他人的机动车驾驶证或者伪造、变造的机动车驾驶证驾驶机动车。
直接禁止行为
-/
def check_4729a5747ba5_20 : Rule := ⟨.direct, "", "", "使用他人的机动车驾驶证或者伪造、变造的机动车驾驶证驾驶机动车"⟩
theorem rule_4729a5747ba5_20 (e : Evidence) :
    review check_4729a5747ba5_20 e = .conflict ↔ conflictFacts check_4729a5747ba5_20 e :=
  conflict_iff check_4729a5747ba5_20 e
example : tests check_4729a5747ba5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十七条（节选）　投入使用的公共停车场，不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_4729a5747ba5_27 : Rule := ⟨.unilateral, "投入使用的公共停车场，", "擅自", "停止使用或者改作他用"⟩
theorem rule_4729a5747ba5_27 (e : Evidence) :
    review check_4729a5747ba5_27 e = .conflict ↔ conflictFacts check_4729a5747ba5_27 e :=
  conflict_iff check_4729a5747ba5_27 e
example : tests check_4729a5747ba5_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十三条（节选）　超限、超载车辆不得进入高速公路。
直接禁止行为
-/
def check_4729a5747ba5_43 : Rule := ⟨.direct, "超限、超载车辆", "", "进入高速公路"⟩
theorem rule_4729a5747ba5_43 (e : Evidence) :
    review check_4729a5747ba5_43 e = .conflict ↔ conflictFacts check_4729a5747ba5_43 e :=
  conflict_iff check_4729a5747ba5_43 e
example : tests check_4729a5747ba5_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第五条（节选）　网络交易平台、商品交易市场、餐饮服务等交易、消费场所以及运输、仓储、寄递等经营者，不得为非法野生动物交易行为提供条件、场所或者其他服务。
直接禁止行为
-/
def check_d9f667b498b0_5 : Rule := ⟨.direct, "网络交易平台、商品交易市场、餐饮服务等交易、消费场所以及运输、仓储、寄递等经营者，", "", "为非法野生动物交易行为提供条件、场所或者其他服务"⟩
theorem rule_d9f667b498b0_5 (e : Evidence) :
    review check_d9f667b498b0_5 e = .conflict ↔ conflictFacts check_d9f667b498b0_5 e :=
  conflict_iff check_d9f667b498b0_5 e
example : tests check_d9f667b498b0_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第三条（节选）　任何人不得以任何方式胁迫他人参加集会、游行、示威。
直接禁止行为
-/
def check_0e4272cdcfeb_3 : Rule := ⟨.direct, "任何人", "", "以任何方式胁迫他人参加集会、游行、示威"⟩
theorem rule_0e4272cdcfeb_3 (e : Evidence) :
    review check_0e4272cdcfeb_3 e = .conflict ↔ conflictFacts check_0e4272cdcfeb_3 e :=
  conflict_iff check_0e4272cdcfeb_3 e
example : tests check_0e4272cdcfeb_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第十八条（节选）　在市区、县城举行集会、游行、示威，严禁使用高音喇叭。
直接禁止行为
-/
def check_0e4272cdcfeb_18 : Rule := ⟨.direct, "在市区、县城举行集会、游行、示威，", "", "使用高音喇叭"⟩
theorem rule_0e4272cdcfeb_18 (e : Evidence) :
    review check_0e4272cdcfeb_18 e = .conflict ↔ conflictFacts check_0e4272cdcfeb_18 e :=
  conflict_iff check_0e4272cdcfeb_18 e
example : tests check_0e4272cdcfeb_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十二条（节选）　实行交通管制时，禁止机动车辆通行；
直接禁止行为
-/
def check_0e4272cdcfeb_22 : Rule := ⟨.direct, "实行交通管制时，", "", "机动车辆通行"⟩
theorem rule_0e4272cdcfeb_22 (e : Evidence) :
    review check_0e4272cdcfeb_22 e = .conflict ↔ conflictFacts check_0e4272cdcfeb_22 e :=
  conflict_iff check_0e4272cdcfeb_22 e
example : tests check_0e4272cdcfeb_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第三十条（节选）　外国人在本省境内未经公安机关的批准不得参加本省公民举行的集会、游行、示威。
须事先取得批准
-/
def check_0e4272cdcfeb_30 : Rule := ⟨.prior .approval, "外国人在本省境内未经公安机关的批准", "未经公安机关的批准", "参加本省公民举行的集会、游行、示威"⟩
theorem rule_0e4272cdcfeb_30 (e : Evidence) :
    review check_0e4272cdcfeb_30 e = .conflict ↔ conflictFacts check_0e4272cdcfeb_30 e :=
  conflict_iff check_0e4272cdcfeb_30 e
example : tests check_0e4272cdcfeb_30 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第二十六条（节选）　政府举办的幼儿园、中小学、中等职业学校不得以营利为目的组织开展家庭教育活动。
直接禁止行为
-/
def check_0ca0daf1bf8e_26 : Rule := ⟨.direct, "政府举办的幼儿园、中小学、中等职业学校", "", "以营利为目的组织开展家庭教育活动"⟩
theorem rule_0ca0daf1bf8e_26 (e : Evidence) :
    review check_0ca0daf1bf8e_26 e = .conflict ↔ conflictFacts check_0ca0daf1bf8e_26 e :=
  conflict_iff check_0ca0daf1bf8e_26 e
example : tests check_0ca0daf1bf8e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第二十二条（节选）　康养产业经营者不得以虚假广告欺骗、误导、诱导消费者；
直接禁止行为
-/
def check_d7c93ab30446_22 : Rule := ⟨.direct, "康养产业经营者", "", "以虚假广告欺骗、误导、诱导消费者"⟩
theorem rule_d7c93ab30446_22 (e : Evidence) :
    review check_d7c93ab30446_22 e = .conflict ↔ conflictFacts check_d7c93ab30446_22 e :=
  conflict_iff check_d7c93ab30446_22 e
example : tests check_d7c93ab30446_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第三十一条（节选）　建设单位不得以建设工程未完成审计为由延期工程结算、拖欠工程款。
直接禁止行为
-/
def check_b7b396a2af4b_31 : Rule := ⟨.direct, "建设单位", "", "以建设工程未完成审计为由延期工程结算、拖欠工程款"⟩
theorem rule_b7b396a2af4b_31 (e : Evidence) :
    review check_b7b396a2af4b_31 e = .conflict ↔ conflictFacts check_b7b396a2af4b_31 e :=
  conflict_iff check_b7b396a2af4b_31 e
example : tests check_b7b396a2af4b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第六条（节选）　建设工程勘察、设计单位不得超越其资质等级许可的范围或者以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计任务。
直接禁止行为
-/
def check_b38087747f40_6 : Rule := ⟨.direct, "建设工程勘察、设计单位", "", "超越其资质等级许可的范围或者以其他建设工程勘察、设计单位的名义承揽建设工程勘察、设计任务"⟩
theorem rule_b38087747f40_6 (e : Evidence) :
    review check_b38087747f40_6 e = .conflict ↔ conflictFacts check_b38087747f40_6 e :=
  conflict_iff check_b38087747f40_6 e
example : tests check_b38087747f40_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十六条（节选）　分包单位不得将其分包的勘察、设计再分包。
直接禁止行为
-/
def check_b38087747f40_16 : Rule := ⟨.direct, "分包单位", "", "将其分包的勘察、设计再分包"⟩
theorem rule_b38087747f40_16 (e : Evidence) :
    review check_b38087747f40_16 e = .conflict ↔ conflictFacts check_b38087747f40_16 e :=
  conflict_iff check_b38087747f40_16 e
example : tests check_b38087747f40_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十七条（节选）　建设工程勘察、设计单位不得将所承担的建设工程勘察、设计转包。
直接禁止行为
-/
def check_b38087747f40_17 : Rule := ⟨.direct, "建设工程勘察、设计单位", "", "将所承担的建设工程勘察、设计转包"⟩
theorem rule_b38087747f40_17 (e : Evidence) :
    review check_b38087747f40_17 e = .conflict ↔ conflictFacts check_b38087747f40_17 e :=
  conflict_iff check_b38087747f40_17 e
example : tests check_b38087747f40_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第四条（节选）　律师依法执业受法律保护，任何单位和个人不得干涉、阻挠。
直接禁止行为
-/
def check_772230c88c82_4 : Rule := ⟨.direct, "律师依法执业受法律保护，任何单位和个人", "", "干涉、阻挠"⟩
theorem rule_772230c88c82_4 (e : Evidence) :
    review check_772230c88c82_4 e = .conflict ↔ conflictFacts check_772230c88c82_4 e :=
  conflict_iff check_772230c88c82_4 e
example : tests check_772230c88c82_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第二十五条（节选）　其他任何单位和个人不得调度抗旱应急水量。
直接禁止行为
-/
def check_8f1c61244536_25 : Rule := ⟨.direct, "其他任何单位和个人", "", "调度抗旱应急水量"⟩
theorem rule_8f1c61244536_25 (e : Evidence) :
    review check_8f1c61244536_25 e = .conflict ↔ conflictFacts check_8f1c61244536_25 e :=
  conflict_iff check_8f1c61244536_25 e
example : tests check_8f1c61244536_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十一条（节选）　建立博物馆、文物保管所或者辟为参观游览场所的国有不可移动文物，不得改作企业资产经营；
直接禁止行为
-/
def check_b8ccdbd0218a_51 : Rule := ⟨.direct, "建立博物馆、文物保管所或者辟为参观游览场所的国有不可移动文物，", "", "改作企业资产经营"⟩
theorem rule_b8ccdbd0218a_51 (e : Evidence) :
    review check_b8ccdbd0218a_51 e = .conflict ↔ conflictFacts check_b8ccdbd0218a_51 e :=
  conflict_iff check_b8ccdbd0218a_51 e
example : tests check_b8ccdbd0218a_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第二十六条（节选）　开发生态旅游和康养旅游，不得以牺牲生态环境为代价进行过度开发。
直接禁止行为
-/
def check_42fac611b41c_26 : Rule := ⟨.direct, "开发生态旅游和康养旅游，", "", "以牺牲生态环境为代价进行过度开发"⟩
theorem rule_42fac611b41c_26 (e : Evidence) :
    review check_42fac611b41c_26 e = .conflict ↔ conflictFacts check_42fac611b41c_26 e :=
  conflict_iff check_42fac611b41c_26 e
example : tests check_42fac611b41c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三十六条（节选）　非星级饭店不得使用星级名义或者称谓进行经营活动。
直接禁止行为
-/
def check_d1eefdaebe9d_36 : Rule := ⟨.direct, "非星级饭店", "", "使用星级名义或者称谓进行经营活动"⟩
theorem rule_d1eefdaebe9d_36 (e : Evidence) :
    review check_d1eefdaebe9d_36 e = .conflict ↔ conflictFacts check_d1eefdaebe9d_36 e :=
  conflict_iff check_d1eefdaebe9d_36 e
example : tests check_d1eefdaebe9d_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十四条（节选）　禁止向旅游者强行出售联票、套票或者搭配书籍、保险售票。
直接禁止行为
-/
def check_d1eefdaebe9d_44 : Rule := ⟨.direct, "", "", "向旅游者强行出售联票、套票或者搭配书籍、保险售票"⟩
theorem rule_d1eefdaebe9d_44 (e : Evidence) :
    review check_d1eefdaebe9d_44 e = .conflict ↔ conflictFacts check_d1eefdaebe9d_44 e :=
  conflict_iff check_d1eefdaebe9d_44 e
example : tests check_d1eefdaebe9d_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第四十六条（节选）　旅游景区、景点不得限制旅行社委派的导游人员进行正常的景区、景点导游活动。
直接禁止行为
-/
def check_d1eefdaebe9d_46 : Rule := ⟨.direct, "旅游景区、景点", "", "限制旅行社委派的导游人员进行正常的景区、景点导游活动"⟩
theorem rule_d1eefdaebe9d_46 (e : Evidence) :
    review check_d1eefdaebe9d_46 e = .conflict ↔ conflictFacts check_d1eefdaebe9d_46 e :=
  conflict_iff check_d1eefdaebe9d_46 e
example : tests check_d1eefdaebe9d_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十九条（节选）　无线电台（站）使用者不得擅自变更无线电台（站）执照核定的台（站）址、发射功率、天线高度等有关参数；
擅自行为限制
-/
def check_86d81edf253f_19 : Rule := ⟨.unilateral, "无线电台（站）使用者", "擅自", "变更无线电台（站）执照核定的台（站）址、发射功率、天线高度等有关参数"⟩
theorem rule_86d81edf253f_19 (e : Evidence) :
    review check_86d81edf253f_19 e = .conflict ↔ conflictFacts check_86d81edf253f_19 e :=
  conflict_iff check_86d81edf253f_19 e
example : tests check_86d81edf253f_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第三十四条（节选）　各级机关负责组织实施本机关运行保障年度计划，不得超出计划提供服务保障。
直接禁止行为
-/
def check_4f43aa8b1966_34 : Rule := ⟨.direct, "各级机关负责组织实施本机关运行保障年度计划，", "", "超出计划提供服务保障"⟩
theorem rule_4f43aa8b1966_34 (e : Evidence) :
    review check_4f43aa8b1966_34 e = .conflict ↔ conflictFacts check_4f43aa8b1966_34 e :=
  conflict_iff check_4f43aa8b1966_34 e
example : tests check_4f43aa8b1966_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三条（节选）　村民委员会成员之间不得有夫妻、直系亲属关系。
直接禁止行为
-/
def check_f0dd1ae32a6b_3 : Rule := ⟨.direct, "村民委员会成员之间", "", "有夫妻、直系亲属关系"⟩
theorem rule_f0dd1ae32a6b_3 (e : Evidence) :
    review check_f0dd1ae32a6b_3 e = .conflict ↔ conflictFacts check_f0dd1ae32a6b_3 e :=
  conflict_iff check_f0dd1ae32a6b_3 e
example : tests check_f0dd1ae32a6b_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十四条（节选）　任何村民不得在二个或者二个以上的村重复登记。
直接禁止行为
-/
def check_f0dd1ae32a6b_14 : Rule := ⟨.direct, "任何村民", "", "在二个或者二个以上的村重复登记"⟩
theorem rule_f0dd1ae32a6b_14 (e : Evidence) :
    review check_f0dd1ae32a6b_14 e = .conflict ↔ conflictFacts check_f0dd1ae32a6b_14 e :=
  conflict_iff check_f0dd1ae32a6b_14 e
example : tests check_f0dd1ae32a6b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十八条（节选）　其他任何组织和个人不得指定、委派或者更换村民代表。
直接禁止行为
-/
def check_f0dd1ae32a6b_18 : Rule := ⟨.direct, "其他任何组织和个人", "", "指定、委派或者更换村民代表"⟩
theorem rule_f0dd1ae32a6b_18 (e : Evidence) :
    review check_f0dd1ae32a6b_18 e = .conflict ↔ conflictFacts check_f0dd1ae32a6b_18 e :=
  conflict_iff check_f0dd1ae32a6b_18 e
example : tests check_f0dd1ae32a6b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第九条（节选）　禁止利用标准以及地方标准化指导性技术文件实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_53ed42c2849c_9 : Rule := ⟨.direct, "", "", "利用标准以及地方标准化指导性技术文件实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_53ed42c2849c_9 (e : Evidence) :
    review check_53ed42c2849c_9 e = .conflict ↔ conflictFacts check_53ed42c2849c_9 e :=
  conflict_iff check_53ed42c2849c_9 e
example : tests check_53ed42c2849c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第二十五条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位公开考录公务员、招录工作人员，不得歧视残疾人。
直接禁止行为
-/
def check_1f7b732711b3_25 : Rule := ⟨.direct, "国家机关、社会团体、企业事业单位、民办非企业单位公开考录公务员、招录工作人员，", "", "歧视残疾人"⟩
theorem rule_1f7b732711b3_25 (e : Evidence) :
    review check_1f7b732711b3_25 e = .conflict ↔ conflictFacts check_1f7b732711b3_25 e :=
  conflict_iff check_1f7b732711b3_25 e
example : tests check_1f7b732711b3_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第十三条（节选）　严禁在民用建筑工程项目中使用不符合产品质量标准的民用建筑材料和设备。
直接禁止行为
-/
def check_fe8bf1208709_13 : Rule := ⟨.direct, "", "", "在民用建筑工程项目中使用不符合产品质量标准的民用建筑材料和设备"⟩
theorem rule_fe8bf1208709_13 (e : Evidence) :
    review check_fe8bf1208709_13 e = .conflict ↔ conflictFacts check_fe8bf1208709_13 e :=
  conflict_iff check_fe8bf1208709_13 e
example : tests check_fe8bf1208709_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第十五条（节选）　县级以上人民政府及其有关部门不得将政务服务事项转为中介服务事项；
直接禁止行为
-/
def check_f5bc3fadea96_15 : Rule := ⟨.direct, "县级以上人民政府及其有关部门", "", "将政务服务事项转为中介服务事项"⟩
theorem rule_f5bc3fadea96_15 (e : Evidence) :
    review check_f5bc3fadea96_15 e = .conflict ↔ conflictFacts check_f5bc3fadea96_15 e :=
  conflict_iff check_f5bc3fadea96_15 e
example : tests check_f5bc3fadea96_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十条（节选）　禁止其他单位和个人向社会公开发布气象预报、灾害性天气警报和城市环境气象预报。
直接禁止行为
-/
def check_01531b6967f5_10 : Rule := ⟨.direct, "", "", "其他单位和个人向社会公开发布气象预报、灾害性天气警报和城市环境气象预报"⟩
theorem rule_01531b6967f5_10 (e : Evidence) :
    review check_01531b6967f5_10 e = .conflict ↔ conflictFacts check_01531b6967f5_10 e :=
  conflict_iff check_01531b6967f5_10 e
example : tests check_01531b6967f5_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第二十五条（节选）　城市建成区内洗车、洗衣、洗浴、餐饮等行业经营者不得将污水直接排入雨水管网。
直接禁止行为
-/
def check_13905b1b4cad_25 : Rule := ⟨.direct, "城市建成区内洗车、洗衣、洗浴、餐饮等行业经营者", "", "将污水直接排入雨水管网"⟩
theorem rule_13905b1b4cad_25 (e : Evidence) :
    review check_13905b1b4cad_25 e = .conflict ↔ conflictFacts check_13905b1b4cad_25 e :=
  conflict_iff check_13905b1b4cad_25 e
example : tests check_13905b1b4cad_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第三十一条（节选）　禁止在河湖源头区域内倾倒垃圾、非法砍伐、放牧等行为。
直接禁止行为
-/
def check_13905b1b4cad_31 : Rule := ⟨.direct, "", "", "在河湖源头区域内倾倒垃圾、非法砍伐、放牧等行为"⟩
theorem rule_13905b1b4cad_31 (e : Evidence) :
    review check_13905b1b4cad_31 e = .conflict ↔ conflictFacts check_13905b1b4cad_31 e :=
  conflict_iff check_13905b1b4cad_31 e
example : tests check_13905b1b4cad_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十条（节选）　地表水监测断面取水点上游一千米范围内禁止截流取水和设置排污口；
直接禁止行为
-/
def check_13905b1b4cad_50 : Rule := ⟨.direct, "地表水监测断面取水点上游一千米范围内", "", "截流取水和设置排污口"⟩
theorem rule_13905b1b4cad_50 (e : Evidence) :
    review check_13905b1b4cad_50 e = .conflict ↔ conflictFacts check_13905b1b4cad_50 e :=
  conflict_iff check_13905b1b4cad_50 e
example : tests check_13905b1b4cad_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十一条（节选）　在河道、湖泊、沼泽或者水工程管理范围内不得倾倒、堆放工业废渣、生活垃圾和其他废弃物。
直接禁止行为
-/
def check_1afa8a0a96d5_21 : Rule := ⟨.direct, "在河道、湖泊、沼泽或者水工程管理范围内", "", "倾倒、堆放工业废渣、生活垃圾和其他废弃物"⟩
theorem rule_1afa8a0a96d5_21 (e : Evidence) :
    review check_1afa8a0a96d5_21 e = .conflict ↔ conflictFacts check_1afa8a0a96d5_21 e :=
  conflict_iff check_1afa8a0a96d5_21 e
example : tests check_1afa8a0a96d5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第十一条（节选）　禁止排污单位无排污许可证或者违反排污许可证的规定向汾河流域排放水污染物。
直接禁止行为
-/
def check_65a5093646bd_11 : Rule := ⟨.direct, "", "", "排污单位无排污许可证或者违反排污许可证的规定向汾河流域排放水污染物"⟩
theorem rule_65a5093646bd_11 (e : Evidence) :
    review check_65a5093646bd_11 e = .conflict ↔ conflictFacts check_65a5093646bd_11 e :=
  conflict_iff check_65a5093646bd_11 e
example : tests check_65a5093646bd_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第十七条（节选）　在太原市城市规划区范围内和汾河流域其他行政区域的重点排污控制区范围内，禁止新建炼焦、冶炼、洗煤、选矿、造纸、化工、电镀等严重污染水环境的企业；
直接禁止行为
-/
def check_65a5093646bd_17 : Rule := ⟨.direct, "在太原市城市规划区范围内和汾河流域其他行政区域的重点排污控制区范围内，", "", "新建炼焦、冶炼、洗煤、选矿、造纸、化工、电镀等严重污染水环境的企业"⟩
theorem rule_65a5093646bd_17 (e : Evidence) :
    review check_65a5093646bd_17 e = .conflict ↔ conflictFacts check_65a5093646bd_17 e :=
  conflict_iff check_65a5093646bd_17 e
example : tests check_65a5093646bd_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第十八条（节选）　汾河源头至太原市尖草坪区三给村流域，不得新增排污口或者扩大排污量；
直接禁止行为
-/
def check_65a5093646bd_18 : Rule := ⟨.direct, "汾河源头至太原市尖草坪区三给村流域，", "", "新增排污口或者扩大排污量"⟩
theorem rule_65a5093646bd_18 (e : Evidence) :
    review check_65a5093646bd_18 e = .conflict ↔ conflictFacts check_65a5093646bd_18 e :=
  conflict_iff check_65a5093646bd_18 e
example : tests check_65a5093646bd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十一条（节选）　禁止向汾河流域干流、支流及河滩、岸坡、坑塘、溶洞倾倒垃圾、废渣等固体废物或者堆放其他污染物。
直接禁止行为
-/
def check_65a5093646bd_21 : Rule := ⟨.direct, "", "", "向汾河流域干流、支流及河滩、岸坡、坑塘、溶洞倾倒垃圾、废渣等固体废物或者堆放其他污染物"⟩
theorem rule_65a5093646bd_21 (e : Evidence) :
    review check_65a5093646bd_21 e = .conflict ↔ conflictFacts check_65a5093646bd_21 e :=
  conflict_iff check_65a5093646bd_21 e
example : tests check_65a5093646bd_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十三条（节选）　在汾河流域农田灌溉水体中，禁止倾倒垃圾、废渣等固体废物；
直接禁止行为
-/
def check_65a5093646bd_23 : Rule := ⟨.direct, "在汾河流域农田灌溉水体中，", "", "倾倒垃圾、废渣等固体废物"⟩
theorem rule_65a5093646bd_23 (e : Evidence) :
    review check_65a5093646bd_23 e = .conflict ↔ conflictFacts check_65a5093646bd_23 e :=
  conflict_iff check_65a5093646bd_23 e
example : tests check_65a5093646bd_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十九条（节选）　在地下水禁采区和限采区，不得开凿新井。
直接禁止行为
-/
def check_900383ee45fc_19 : Rule := ⟨.direct, "在地下水禁采区和限采区，", "", "开凿新井"⟩
theorem rule_900383ee45fc_19 (e : Evidence) :
    review check_900383ee45fc_19 e = .conflict ↔ conflictFacts check_900383ee45fc_19 e :=
  conflict_iff check_900383ee45fc_19 e
example : tests check_900383ee45fc_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第三十一条（节选）　禁止占用或者征收、征用汾河流域内一级保护林地和天然草甸；
直接禁止行为
-/
def check_900383ee45fc_31 : Rule := ⟨.direct, "", "", "占用或者征收、征用汾河流域内一级保护林地和天然草甸"⟩
theorem rule_900383ee45fc_31 (e : Evidence) :
    review check_900383ee45fc_31 e = .conflict ↔ conflictFacts check_900383ee45fc_31 e :=
  conflict_iff check_900383ee45fc_31 e
example : tests check_900383ee45fc_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十条（节选）　禁止损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施。
直接禁止行为
-/
def check_5fd285067b00_20 : Rule := ⟨.direct, "", "", "损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施"⟩
theorem rule_5fd285067b00_20 (e : Evidence) :
    review check_5fd285067b00_20 e = .conflict ↔ conflictFacts check_5fd285067b00_20 e :=
  conflict_iff check_5fd285067b00_20 e
example : tests check_5fd285067b00_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十六条（节选）　涉及河道的建设项目不得影响防汛道路的畅通和堤防检查、巡查以及工程维修养护工作的正常进行。
直接禁止行为
-/
def check_5fd285067b00_26 : Rule := ⟨.direct, "涉及河道的建设项目", "", "影响防汛道路的畅通和堤防检查、巡查以及工程维修养护工作的正常进行"⟩
theorem rule_5fd285067b00_26 (e : Evidence) :
    review check_5fd285067b00_26 e = .conflict ↔ conflictFacts check_5fd285067b00_26 e :=
  conflict_iff check_5fd285067b00_26 e
example : tests check_5fd285067b00_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十八条（节选）　禁止在民用建筑的公共门厅、疏散走道、楼梯间、安全出口以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电。
直接禁止行为
-/
def check_926a84e4ae54_28 : Rule := ⟨.direct, "", "", "在民用建筑的公共门厅、疏散走道、楼梯间、安全出口以及其他不符合消防安全要求的室内场所停放电动自行车、电动摩托车或者为其充电"⟩
theorem rule_926a84e4ae54_28 (e : Evidence) :
    review check_926a84e4ae54_28 e = .conflict ↔ conflictFacts check_926a84e4ae54_28 e :=
  conflict_iff check_926a84e4ae54_28 e
example : tests check_926a84e4ae54_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十六条（节选）　禁止伪造、买卖、出租、转借清真食品生产经营许可证和清真标志牌。
直接禁止行为
-/
def check_81b35950058a_16 : Rule := ⟨.direct, "", "", "伪造、买卖、出租、转借清真食品生产经营许可证和清真标志牌"⟩
theorem rule_81b35950058a_16 (e : Evidence) :
    review check_81b35950058a_16 e = .conflict ↔ conflictFacts check_81b35950058a_16 e :=
  conflict_iff check_81b35950058a_16 e
example : tests check_81b35950058a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十七条（节选）　禁止将清真食品专用包装用于包装具有清真饮食习惯的少数民族禁忌的食品。
直接禁止行为
-/
def check_81b35950058a_17 : Rule := ⟨.direct, "", "", "将清真食品专用包装用于包装具有清真饮食习惯的少数民族禁忌的食品"⟩
theorem rule_81b35950058a_17 (e : Evidence) :
    review check_81b35950058a_17 e = .conflict ↔ conflictFacts check_81b35950058a_17 e :=
  conflict_iff check_81b35950058a_17 e
example : tests check_81b35950058a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十九条（节选）　清真食品专区、专柜的工作人员，不得与经营具有清真饮食习惯的少数民族禁忌的食品的工作人员混岗。
直接禁止行为
-/
def check_81b35950058a_19 : Rule := ⟨.direct, "清真食品专区、专柜的工作人员，", "", "与经营具有清真饮食习惯的少数民族禁忌的食品的工作人员混岗"⟩
theorem rule_81b35950058a_19 (e : Evidence) :
    review check_81b35950058a_19 e = .conflict ↔ conflictFacts check_81b35950058a_19 e :=
  conflict_iff check_81b35950058a_19 e
example : tests check_81b35950058a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二十二条（节选）　瓶装液化石油气经营企业不得用非法制造、改装或者报废、超期限未检验或者检验不合格、不符合安全技术规范、无气瓶信息标志或者信息标志模糊不清的气瓶充装燃气；
直接禁止行为
-/
def check_4af4c06e380b_22 : Rule := ⟨.direct, "瓶装液化石油气经营企业", "", "用非法制造、改装或者报废、超期限未检验或者检验不合格、不符合安全技术规范、无气瓶信息标志或者信息标志模糊不清的气瓶充装燃气"⟩
theorem rule_4af4c06e380b_22 (e : Evidence) :
    review check_4af4c06e380b_22 e = .conflict ↔ conflictFacts check_4af4c06e380b_22 e :=
  conflict_iff check_4af4c06e380b_22 e
example : tests check_4af4c06e380b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十条（节选）　在燃气设施保护范围内，禁止建设占压地下燃气管线的建筑物、构筑物或者其他设施。
直接禁止行为
-/
def check_4af4c06e380b_40 : Rule := ⟨.direct, "在燃气设施保护范围内，", "", "建设占压地下燃气管线的建筑物、构筑物或者其他设施"⟩
theorem rule_4af4c06e380b_40 (e : Evidence) :
    review check_4af4c06e380b_40 e = .conflict ↔ conflictFacts check_4af4c06e380b_40 e :=
  conflict_iff check_4af4c06e380b_40 e
example : tests check_4af4c06e380b_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第二十五条（节选）　与建设单位存在利害关系可能影响招标公正性的法人、非法人组织，不得参加投标。
直接禁止行为
-/
def check_17b1f4937134_25 : Rule := ⟨.direct, "与建设单位存在利害关系可能影响招标公正性的法人、非法人组织，", "", "参加投标"⟩
theorem rule_17b1f4937134_25 (e : Evidence) :
    review check_17b1f4937134_25 e = .conflict ↔ conflictFacts check_17b1f4937134_25 e :=
  conflict_iff check_17b1f4937134_25 e
example : tests check_17b1f4937134_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第五十一条（节选）　物业服务企业不得向业主、物业使用人收取手续费等额外费用。
直接禁止行为
-/
def check_17b1f4937134_51 : Rule := ⟨.direct, "物业服务企业", "", "向业主、物业使用人收取手续费等额外费用"⟩
theorem rule_17b1f4937134_51 (e : Evidence) :
    review check_17b1f4937134_51 e = .conflict ↔ conflictFacts check_17b1f4937134_51 e :=
  conflict_iff check_17b1f4937134_51 e
example : tests check_17b1f4937134_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十四条（节选）　禁止引进不符合国家和本省生态环境保护规定的技术、设备、材料和产品。
直接禁止行为
-/
def check_56943767deaf_34 : Rule := ⟨.direct, "", "", "引进不符合国家和本省生态环境保护规定的技术、设备、材料和产品"⟩
theorem rule_56943767deaf_34 (e : Evidence) :
    review check_56943767deaf_34 e = .conflict ↔ conflictFacts check_56943767deaf_34 e :=
  conflict_iff check_56943767deaf_34 e
example : tests check_56943767deaf_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第十七条（节选）　过渡期管理办法由设区的市人民政府制定，过渡期不得晚于2029年12月31日。
直接禁止行为
-/
def check_dadaa28b07cc_17 : Rule := ⟨.direct, "过渡期管理办法由设区的市人民政府制定，过渡期", "", "晚于2029年12月31日"⟩
theorem rule_dadaa28b07cc_17 (e : Evidence) :
    review check_dadaa28b07cc_17 e = .conflict ↔ conflictFacts check_dadaa28b07cc_17 e :=
  conflict_iff check_dadaa28b07cc_17 e
example : tests check_dadaa28b07cc_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十八条（节选）　改建、扩建城市道路，不得挤占非机动车道供机动车停放、通行。
直接禁止行为
-/
def check_dadaa28b07cc_28 : Rule := ⟨.direct, "改建、扩建城市道路，", "", "挤占非机动车道供机动车停放、通行"⟩
theorem rule_dadaa28b07cc_28 (e : Evidence) :
    review check_dadaa28b07cc_28 e = .conflict ↔ conflictFacts check_dadaa28b07cc_28 e :=
  conflict_iff check_dadaa28b07cc_28 e
example : tests check_dadaa28b07cc_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第三十八条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事畜禽屠宰管理活动。
直接禁止行为
-/
def check_0bf1c96b9d2f_38 : Rule := ⟨.direct, "因食品安全犯罪被判处有期徒刑以上刑罚的，终身", "", "从事畜禽屠宰管理活动"⟩
theorem rule_0bf1c96b9d2f_38 (e : Evidence) :
    review check_0bf1c96b9d2f_38 e = .conflict ↔ conflictFacts check_0bf1c96b9d2f_38 e :=
  conflict_iff check_0bf1c96b9d2f_38 e
example : tests check_0bf1c96b9d2f_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三十一条（节选）　被污染的粮食不得非法销售、加工。
直接禁止行为
-/
def check_1921ee1cca1e_31 : Rule := ⟨.direct, "被污染的粮食", "", "非法销售、加工"⟩
theorem rule_1921ee1cca1e_31 (e : Evidence) :
    review check_1921ee1cca1e_31 e = .conflict ↔ conflictFacts check_1921ee1cca1e_31 e :=
  conflict_iff check_1921ee1cca1e_31 e
example : tests check_1921ee1cca1e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第二十五条（节选）　禁止以歪曲、贬损、丑化等方式利用红色文化遗址。
直接禁止行为
-/
def check_22c37e5f6dd7_25 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等方式利用红色文化遗址"⟩
theorem rule_22c37e5f6dd7_25 (e : Evidence) :
    review check_22c37e5f6dd7_25 e = .conflict ↔ conflictFacts check_22c37e5f6dd7_25 e :=
  conflict_iff check_22c37e5f6dd7_25 e
example : tests check_22c37e5f6dd7_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十六条（节选）　不得擅自改动或者迁移他人的通信线路以及其他通信设施。
擅自行为限制
-/
def check_c877cf91a0ca_16 : Rule := ⟨.unilateral, "", "擅自", "改动或者迁移他人的通信线路以及其他通信设施"⟩
theorem rule_c877cf91a0ca_16 (e : Evidence) :
    review check_c877cf91a0ca_16 e = .conflict ↔ conflictFacts check_c877cf91a0ca_16 e :=
  conflict_iff check_c877cf91a0ca_16 e
example : tests check_c877cf91a0ca_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十七条（节选）　禁止出售、运输、收购无来源证明的废旧通信设施。
直接禁止行为
-/
def check_c877cf91a0ca_37 : Rule := ⟨.direct, "", "", "出售、运输、收购无来源证明的废旧通信设施"⟩
theorem rule_c877cf91a0ca_37 (e : Evidence) :
    review check_c877cf91a0ca_37 e = .conflict ↔ conflictFacts check_c877cf91a0ca_37 e :=
  conflict_iff check_c877cf91a0ca_37 e
example : tests check_c877cf91a0ca_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第十九条（节选）　任何单位和个人应为地震监测和异常现象调查提供便利，不得妨碍和阻挠地震工作人员进行地震监测和异常现象调查。
直接禁止行为
-/
def check_b45f786b6136_19 : Rule := ⟨.direct, "任何单位和个人应为地震监测和异常现象调查提供便利，", "", "妨碍和阻挠地震工作人员进行地震监测和异常现象调查"⟩
theorem rule_b45f786b6136_19 (e : Evidence) :
    review check_b45f786b6136_19 e = .conflict ↔ conflictFacts check_b45f786b6136_19 e :=
  conflict_iff check_b45f786b6136_19 e
example : tests check_b45f786b6136_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十八条（节选）　学校、幼儿园周边二百米范围内不得设立营业性娱乐场所、酒吧、互联网上网服务营业场所以及其他法律法规规定未成年人不宜活动的场所。
直接禁止行为
-/
def check_e2e5ce352c7f_18 : Rule := ⟨.direct, "学校、幼儿园周边二百米范围内", "", "设立营业性娱乐场所、酒吧、互联网上网服务营业场所以及其他法律法规规定未成年人不宜活动的场所"⟩
theorem rule_e2e5ce352c7f_18 (e : Evidence) :
    review check_e2e5ce352c7f_18 e = .conflict ↔ conflictFacts check_e2e5ce352c7f_18 e :=
  conflict_iff check_e2e5ce352c7f_18 e
example : tests check_e2e5ce352c7f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十四条（节选）　禁止在风景名胜区外围保护地带从事破坏资源、影响景观、污染环境、妨碍游览的活动。
直接禁止行为
-/
def check_3b799e172a21_24 : Rule := ⟨.direct, "", "", "在风景名胜区外围保护地带从事破坏资源、影响景观、污染环境、妨碍游览的活动"⟩
theorem rule_3b799e172a21_24 (e : Evidence) :
    review check_3b799e172a21_24 e = .conflict ↔ conflictFacts check_3b799e172a21_24 e :=
  conflict_iff check_3b799e172a21_24 e
example : tests check_3b799e172a21_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第十条（节选）　办理许可、备案不得收取费用。
直接禁止行为
-/
def check_e87f9fb5337d_10 : Rule := ⟨.direct, "办理许可、备案", "", "收取费用"⟩
theorem rule_e87f9fb5337d_10 (e : Evidence) :
    review check_e87f9fb5337d_10 e = .conflict ↔ conflictFacts check_e87f9fb5337d_10 e :=
  conflict_iff check_e87f9fb5337d_10 e
example : tests check_e87f9fb5337d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五十二条（节选）　禁止在收费站安全岛通道外一百米区域内从事与公安执勤执法、高速公路管理、服务和交车辆通行费无关的活动。
直接禁止行为
-/
def check_bc3d1024eb4a_52 : Rule := ⟨.direct, "", "", "在收费站安全岛通道外一百米区域内从事与公安执勤执法、高速公路管理、服务和交车辆通行费无关的活动"⟩
theorem rule_bc3d1024eb4a_52 (e : Evidence) :
    review check_bc3d1024eb4a_52 e = .conflict ↔ conflictFacts check_bc3d1024eb4a_52 e :=
  conflict_iff check_bc3d1024eb4a_52 e
example : tests check_bc3d1024eb4a_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
