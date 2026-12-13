import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十九条（节选）　街道办事处履行乡村振兴促进相关职责的，适用本条例关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_a8975c7c9aa4_69 : Rule :=
  ⟨"街道办事处履行乡村振兴促进相关职责的", "适用本条例关于乡镇人民政府的规定", .referral⟩
theorem rule_a8975c7c9aa4_69 (e : Evidence) :
    applyRule check_a8975c7c9aa4_69 e = result check_a8975c7c9aa4_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a8975c7c9aa4_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a8975c7c9aa4_69.response = .yes :=
  triggered_iff check_a8975c7c9aa4_69 e
example : tests check_a8975c7c9aa4_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十六条（节选）　市人大常委会受全国人大常委会委托，对法律或者相关法律制度在本市的实施情况进行检查的，按照全国人大常委会执法检查要求，参照本办法有关规定执行。
完整前件与适用依据分支
-/
def check_9b878f7b56ad_36 : Rule :=
  ⟨"市人大常委会受全国人大常委会委托，对法律或者相关法律制度在本市的实施情况进行检查的", "按照全国人大常委会执法检查要求，参照本办法有关规定执行", .referral⟩
theorem rule_9b878f7b56ad_36 (e : Evidence) :
    applyRule check_9b878f7b56ad_36 e = result check_9b878f7b56ad_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b878f7b56ad_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b878f7b56ad_36.response = .yes :=
  triggered_iff check_9b878f7b56ad_36 e
example : tests check_9b878f7b56ad_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十九条（节选）　公用企业、中介服务机构以及行业协会、商会违反本条例规定损害营商环境的，依照有关法律、法规规定承担相应责任，并将违法情况纳入市场主体信用信息公示系统或者信用信息共享平台。
完整前件与适用依据分支
-/
def check_f1fa9058ea0b_69 : Rule :=
  ⟨"公用企业、中介服务机构以及行业协会、商会违反本条例规定损害营商环境的", "依照有关法律、法规规定承担相应责任，并将违法情况纳入市场主体信用信息公示系统或者信用信息共享平台", .referral⟩
theorem rule_f1fa9058ea0b_69 (e : Evidence) :
    applyRule check_f1fa9058ea0b_69 e = result check_f1fa9058ea0b_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1fa9058ea0b_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1fa9058ea0b_69.response = .yes :=
  triggered_iff check_f1fa9058ea0b_69 e
example : tests check_f1fa9058ea0b_69 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三十三条（节选）　对违反本条例行为责令限期改正，责任人拒不改正的，城市管理综合行政执法部门可以采取代为改正措施，所需费用由责任人承担。
完整前件与可选分支
-/
def check_f36e820925ef_33 : Rule :=
  ⟨"对违反本条例行为责令限期改正，责任人拒不改正的", "城市管理综合行政执法部门可以采取代为改正措施，所需费用由责任人承担", .option⟩
theorem rule_f36e820925ef_33 (e : Evidence) :
    applyRule check_f36e820925ef_33 e = result check_f36e820925ef_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f36e820925ef_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f36e820925ef_33.response = .yes :=
  triggered_iff check_f36e820925ef_33 e
example : tests check_f36e820925ef_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四十六条（节选）　妨碍历史风貌建筑修缮施工的，所有权人、经营管理人可以向人民法院提起诉讼，排除妨碍。
完整前件与可选分支
-/
def check_69180cb24895_46 : Rule :=
  ⟨"妨碍历史风貌建筑修缮施工的", "所有权人、经营管理人可以向人民法院提起诉讼，排除妨碍", .option⟩
theorem rule_69180cb24895_46 (e : Evidence) :
    applyRule check_69180cb24895_46 e = result check_69180cb24895_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69180cb24895_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69180cb24895_46.response = .yes :=
  triggered_iff check_69180cb24895_46 e
example : tests check_69180cb24895_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十九条（节选）　公职人员违反本规定，有食品浪费行为，情节严重或者屡教不改的，由有权机关根据情节依法给予处理。
完整前件与指定办理分支
-/
def check_6a6e1f1f0643_29 : Rule :=
  ⟨"公职人员违反本规定，有食品浪费行为，情节严重或者屡教不改的", "由有权机关根据情节依法给予处理", .assignment⟩
theorem rule_6a6e1f1f0643_29 (e : Evidence) :
    applyRule check_6a6e1f1f0643_29 e = result check_6a6e1f1f0643_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a6e1f1f0643_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a6e1f1f0643_29.response = .yes :=
  triggered_iff check_6a6e1f1f0643_29 e
example : tests check_6a6e1f1f0643_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第九条（节选）　已经编制国土空间规划的，不再编制土地利用总体规划和城乡规划。
完整前件与排除分支
-/
def check_a4b35057b5bb_9 : Rule :=
  ⟨"已经编制国土空间规划的", "不再编制土地利用总体规划和城乡规划", .exclusion⟩
theorem rule_a4b35057b5bb_9 (e : Evidence) :
    applyRule check_a4b35057b5bb_9 e = result check_a4b35057b5bb_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4b35057b5bb_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4b35057b5bb_9.response = .yes :=
  triggered_iff check_a4b35057b5bb_9 e
example : tests check_a4b35057b5bb_9 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第二条（节选）　台湾地区的公司、企业、其他经济组织或者个人作为投资者在本市投资的，适用本办法。
完整前件与适用依据分支
-/
def check_4b8fd15e81d3_2 : Rule :=
  ⟨"台湾地区的公司、企业、其他经济组织或者个人作为投资者在本市投资的", "适用本办法", .referral⟩
theorem rule_4b8fd15e81d3_2 (e : Evidence) :
    applyRule check_4b8fd15e81d3_2 e = result check_4b8fd15e81d3_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b8fd15e81d3_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b8fd15e81d3_2.response = .yes :=
  triggered_iff check_4b8fd15e81d3_2 e
example : tests check_4b8fd15e81d3_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十八条（节选）　工会劳动法律监督委员会通过调查，认为用人单位存在违反本条例第十三条规定情形的，应当提请本级工会向用人单位发出《工会劳动法律监督意见书》，督促用人单位及时纠正。
完整前件与应办分支
-/
def check_6583d99f1c45_18 : Rule :=
  ⟨"工会劳动法律监督委员会通过调查，认为用人单位存在违反本条例第十三条规定情形的", "应当提请本级工会向用人单位发出《工会劳动法律监督意见书》，督促用人单位及时纠正", .duty⟩
theorem rule_6583d99f1c45_18 (e : Evidence) :
    applyRule check_6583d99f1c45_18 e = result check_6583d99f1c45_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6583d99f1c45_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6583d99f1c45_18.response = .yes :=
  triggered_iff check_6583d99f1c45_18 e
example : tests check_6583d99f1c45_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十九条（节选）　国家工作人员违反本条例规定，在工会劳动法律监督工作中不履行职责，或者有滥用职权、玩忽职守、徇私舞弊等其他违法行为的，由有权机关依法给予处理。
完整前件与指定办理分支
-/
def check_6583d99f1c45_29 : Rule :=
  ⟨"国家工作人员违反本条例规定，在工会劳动法律监督工作中不履行职责，或者有滥用职权、玩忽职守、徇私舞弊等其他违法行为的", "由有权机关依法给予处理", .assignment⟩
theorem rule_6583d99f1c45_29 (e : Evidence) :
    applyRule check_6583d99f1c45_29 e = result check_6583d99f1c45_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6583d99f1c45_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6583d99f1c45_29.response = .yes :=
  triggered_iff check_6583d99f1c45_29 e
example : tests check_6583d99f1c45_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四十三条（节选）　法律、法规对集体土地上建设的房屋进行交易有限制性规定的，从其规定。
完整前件与适用依据分支
-/
def check_fd2c5a07b0f7_43 : Rule :=
  ⟨"法律、法规对集体土地上建设的房屋进行交易有限制性规定的", "从其规定", .referral⟩
theorem rule_fd2c5a07b0f7_43 (e : Evidence) :
    applyRule check_fd2c5a07b0f7_43 e = result check_fd2c5a07b0f7_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd2c5a07b0f7_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd2c5a07b0f7_43.response = .yes :=
  triggered_iff check_fd2c5a07b0f7_43 e
example : tests check_fd2c5a07b0f7_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十七条（节选）　国家另有发卡（码）要求的，按照规定实现融合使用，推动多卡集成、多码融合、一码通用。
完整前件与适用依据分支
-/
def check_40bc20663135_17 : Rule :=
  ⟨"国家另有发卡（码）要求的", "按照规定实现融合使用，推动多卡集成、多码融合、一码通用", .referral⟩
theorem rule_40bc20663135_17 (e : Evidence) :
    applyRule check_40bc20663135_17 e = result check_40bc20663135_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40bc20663135_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40bc20663135_17.response = .yes :=
  triggered_iff check_40bc20663135_17 e
example : tests check_40bc20663135_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第四十六条（节选）　违反本办法，妨害村民依法行使选举权和被选举权，或者采取不正当手段破坏村民委员会选举工作的，村民有权向乡、民族乡、镇的人民代表大会和人民政府或者区人民代表大会常务委员会和人民政府及其有关主管部门举报。
完整前件与行权分支
-/
def check_86e101a0c174_46 : Rule :=
  ⟨"违反本办法，妨害村民依法行使选举权和被选举权，或者采取不正当手段破坏村民委员会选举工作的", "村民有权向乡、民族乡、镇的人民代表大会和人民政府或者区人民代表大会常务委员会和人民政府及其有关主管部门举报", .right⟩
theorem rule_86e101a0c174_46 (e : Evidence) :
    applyRule check_86e101a0c174_46 e = result check_86e101a0c174_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86e101a0c174_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86e101a0c174_46.response = .yes :=
  triggered_iff check_86e101a0c174_46 e
example : tests check_86e101a0c174_46 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二十五条（节选）　已经取得采矿权的企业，因合并、分立、合资、合作经营、资产出售等改变资产产权情形，需要变更采矿权主体的，按照规定的权限，报经地质矿产主管部门批准。
完整前件与适用依据分支
-/
def check_f9fb3963a707_25 : Rule :=
  ⟨"已经取得采矿权的企业，因合并、分立、合资、合作经营、资产出售等改变资产产权情形，需要变更采矿权主体的", "按照规定的权限，报经地质矿产主管部门批准", .referral⟩
theorem rule_f9fb3963a707_25 (e : Evidence) :
    applyRule check_f9fb3963a707_25 e = result check_f9fb3963a707_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9fb3963a707_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9fb3963a707_25.response = .yes :=
  triggered_iff check_f9fb3963a707_25 e
example : tests check_f9fb3963a707_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十七条（节选）　法律、行政法规和本市地方性法规对森林、林木、林地管理另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_99faa2112e8c_67 : Rule :=
  ⟨"法律、行政法规和本市地方性法规对森林、林木、林地管理另有规定的", "适用其规定", .referral⟩
theorem rule_99faa2112e8c_67 (e : Evidence) :
    applyRule check_99faa2112e8c_67 e = result check_99faa2112e8c_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99faa2112e8c_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99faa2112e8c_67.response = .yes :=
  triggered_iff check_99faa2112e8c_67 e
example : tests check_99faa2112e8c_67 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十八条（节选）　职业学校、职业培训机构在职业教育活动中违反本条例规定的，由教育部门、人力资源和社会保障部门或者行业主管部门依法处理。
完整前件与指定办理分支
-/
def check_8b2b9d4ca953_58 : Rule :=
  ⟨"职业学校、职业培训机构在职业教育活动中违反本条例规定的", "由教育部门、人力资源和社会保障部门或者行业主管部门依法处理", .assignment⟩
theorem rule_8b2b9d4ca953_58 (e : Evidence) :
    applyRule check_8b2b9d4ca953_58 e = result check_8b2b9d4ca953_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b2b9d4ca953_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b2b9d4ca953_58.response = .yes :=
  triggered_iff check_8b2b9d4ca953_58 e
example : tests check_8b2b9d4ca953_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十九条（节选）　单位进口自用的计量器具，属于国家强制检定目录范围的，必须经市市场监督管理部门指定的计量检定机构检定合格后，方准使用。
完整前件与应办分支
-/
def check_7a93d9ae69e7_19 : Rule :=
  ⟨"单位进口自用的计量器具，属于国家强制检定目录范围的", "必须经市市场监督管理部门指定的计量检定机构检定合格后，方准使用", .duty⟩
theorem rule_7a93d9ae69e7_19 (e : Evidence) :
    applyRule check_7a93d9ae69e7_19 e = result check_7a93d9ae69e7_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a93d9ae69e7_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a93d9ae69e7_19.response = .yes :=
  triggered_iff check_7a93d9ae69e7_19 e
example : tests check_7a93d9ae69e7_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
