import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第十五条（节选）　企业及办事机构必须建立财务、会计账册，并按国家有关规定向管委会报送会计和统计报表；
同案两步履行核对
-/
def check_de36b2fe3259_15 : Rule :=
  ⟨"企业及办事机构必须", "建立财务、会计账册", "并", "按国家有关规定向管委会报送会计和统计报表", .must⟩
theorem rule_de36b2fe3259_15 (e : Evidence) :
    review check_de36b2fe3259_15 e = .met ↔ complete check_de36b2fe3259_15 e :=
  met_iff check_de36b2fe3259_15 e
example : tests check_de36b2fe3259_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十条（节选）　(四)属于上级有关机关或者组织职权范围的，应当及时向上级有关机关或者组织反映，并向代表说明情况。
同案两步履行核对
-/
def check_a35e949f4005_20 : Rule :=
  ⟨"(四)属于上级有关机关或者组织职权范围的，应当", "及时向上级有关机关或者组织反映", "并", "向代表说明情况", .must⟩
theorem rule_a35e949f4005_20 (e : Evidence) :
    review check_a35e949f4005_20 e = .met ↔ complete check_a35e949f4005_20 e :=
  met_iff check_a35e949f4005_20 e
example : tests check_a35e949f4005_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十七条（节选）　住宅专项维修资金专户应当通过转账方式结算，不得支取现金。
同案履行及禁止核对
-/
def check_a7b399073dfb_17 : Rule :=
  ⟨"住宅专项维修资金专户应当", "通过转账方式结算", "不得", "支取现金", .mustNot⟩
theorem rule_a7b399073dfb_17 (e : Evidence) :
    review check_a7b399073dfb_17 e = .met ↔ complete check_a7b399073dfb_17 e :=
  met_iff check_a7b399073dfb_17 e
example : tests check_a7b399073dfb_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十七条（节选）　市、县（市、区）住房和城乡建设主管部门、自行管理住宅专项维修资金的业主委员会以及专户管理银行，应当加强对业主个人信息的安全管理，不得泄露、篡改、毁损或者非法提供给他人。
同案履行及禁止核对
-/
def check_a7b399073dfb_37 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门、自行管理住宅专项维修资金的业主委员会以及专户管理银行，应当", "加强对业主个人信息的安全管理", "不得", "泄露、篡改、毁损或者非法提供给他人", .mustNot⟩
theorem rule_a7b399073dfb_37 (e : Evidence) :
    review check_a7b399073dfb_37 e = .met ↔ complete check_a7b399073dfb_37 e :=
  met_iff check_a7b399073dfb_37 e
example : tests check_a7b399073dfb_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十四条（节选）　行政机关对台湾同胞投资企业的行政执法检查，应当依法进行，不得随意重复检查。
同案履行及禁止核对
-/
def check_5c8eb3e0c3f6_14 : Rule :=
  ⟨"行政机关对台湾同胞投资企业的行政执法检查，应当", "依法进行", "不得", "随意重复检查", .mustNot⟩
theorem rule_5c8eb3e0c3f6_14 (e : Evidence) :
    review check_5c8eb3e0c3f6_14 e = .met ↔ complete check_5c8eb3e0c3f6_14 e :=
  met_iff check_5c8eb3e0c3f6_14 e
example : tests check_5c8eb3e0c3f6_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十九条（节选）　新建、改建或者扩建建设项目应当配套建设、安装节水设施，并与主体工程同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_7b43cc60864e_49 : Rule :=
  ⟨"新建、改建或者扩建建设项目应当", "配套建设、安装节水设施", "并", "与主体工程同时设计、同时施工、同时投入使用", .must⟩
theorem rule_7b43cc60864e_49 (e : Evidence) :
    review check_7b43cc60864e_49 e = .met ↔ complete check_7b43cc60864e_49 e :=
  met_iff check_7b43cc60864e_49 e
example : tests check_7b43cc60864e_49 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门对海丝史迹保护规划实施前经批准已建设的建筑物、构筑物，不符合现有规划的，应当进行改建或者拆迁，并依法给予补偿；
同案两步履行核对
-/
def check_04200050cec4_18 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门对海丝史迹保护规划实施前经批准已建设的建筑物、构筑物，不符合现有规划的，应当", "进行改建或者拆迁", "并", "依法给予补偿", .must⟩
theorem rule_04200050cec4_18 (e : Evidence) :
    review check_04200050cec4_18 e = .met ↔ complete check_04200050cec4_18 e :=
  met_iff check_04200050cec4_18 e
example : tests check_04200050cec4_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十三条（节选）　客船应当按照规定的载客定额载运乘客，不得超载。
同案履行及禁止核对
-/
def check_229fb5a4feb6_23 : Rule :=
  ⟨"客船应当", "按照规定的载客定额载运乘客", "不得", "超载", .mustNot⟩
theorem rule_229fb5a4feb6_23 (e : Evidence) :
    review check_229fb5a4feb6_23 e = .met ↔ complete check_229fb5a4feb6_23 e :=
  met_iff check_229fb5a4feb6_23 e
example : tests check_229fb5a4feb6_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十九条（节选）　物业服务企业承担物业服务事务，应当签订前期物业服务合同或者物业服务合同，并向县（市、区）物业管理主管部门备案。
同案两步履行核对
-/
def check_e2cc5eec283e_19 : Rule :=
  ⟨"物业服务企业承担物业服务事务，应当", "签订前期物业服务合同或者物业服务合同", "并", "向县（市、区）物业管理主管部门备案", .must⟩
theorem rule_e2cc5eec283e_19 (e : Evidence) :
    review check_e2cc5eec283e_19 e = .met ↔ complete check_e2cc5eec283e_19 e :=
  met_iff check_e2cc5eec283e_19 e
example : tests check_e2cc5eec283e_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第十条（节选）　市社区大学应当利用所在社区教育资源，开展社区老年教育活动。
并列行动分别核对
-/
def check_d7bf4fdee09a_10 : Rule :=
  ⟨"市社区大学应当", "利用所在社区教育资源", "", "开展社区老年教育活动", .must⟩
theorem rule_d7bf4fdee09a_10 (e : Evidence) :
    review check_d7bf4fdee09a_10 e = .met ↔ complete check_d7bf4fdee09a_10 e :=
  met_iff check_d7bf4fdee09a_10 e
example : tests check_d7bf4fdee09a_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第二十条（节选）　杀鼠剂经营单位所销售的杀鼠剂应当属于国家许可生产的产品，并且符合国家标准或者行业标准。
同案两步履行核对
-/
def check_d4bce5fd1a53_20 : Rule :=
  ⟨"杀鼠剂经营单位所销售的杀鼠剂应当", "属于国家许可生产的产品", "并且", "符合国家标准或者行业标准", .must⟩
theorem rule_d4bce5fd1a53_20 (e : Evidence) :
    review check_d4bce5fd1a53_20 e = .met ↔ complete check_d4bce5fd1a53_20 e :=
  met_iff check_d4bce5fd1a53_20 e
example : tests check_d4bce5fd1a53_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第二十二条（节选）　车辆、船只等交通工具进入风景名胜区营运应当符合环保要求，并按指定路线行驶、指定地点停放。
同案两步履行核对
-/
def check_f0449ff03fe0_22 : Rule :=
  ⟨"车辆、船只等交通工具进入风景名胜区营运应当", "符合环保要求", "并", "按指定路线行驶、指定地点停放", .must⟩
theorem rule_f0449ff03fe0_22 (e : Evidence) :
    review check_f0449ff03fe0_22 e = .met ↔ complete check_f0449ff03fe0_22 e :=
  met_iff check_f0449ff03fe0_22 e
example : tests check_f0449ff03fe0_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第十八条（节选）　农产品批发市场、农贸市场和经营食用农产品的大中型超市等农产品经营场所开办者对进入本场所经营的食用农产品质量安全负有管理责任，应当配备专、兼职质量安全管理人员，建立食用农产品质量安全档案。
并列行动分别核对
-/
def check_f6bc89bb9f93_18 : Rule :=
  ⟨"农产品批发市场、农贸市场和经营食用农产品的大中型超市等农产品经营场所开办者对进入本场所经营的食用农产品质量安全负有管理责任，应当", "配备专、兼职质量安全管理人员", "", "建立食用农产品质量安全档案", .must⟩
theorem rule_f6bc89bb9f93_18 (e : Evidence) :
    review check_f6bc89bb9f93_18 e = .met ↔ complete check_f6bc89bb9f93_18 e :=
  met_iff check_f6bc89bb9f93_18 e
example : tests check_f6bc89bb9f93_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第二十条（节选）　开发区内企业的职工实行劳动合同制(或聘任制)，企业必须与职工签订劳动合同，并推行集体合同制度。
同案两步履行核对
-/
def check_30687452a989_20 : Rule :=
  ⟨"开发区内企业的职工实行劳动合同制(或聘任制)，企业必须", "与职工签订劳动合同", "并", "推行集体合同制度", .must⟩
theorem rule_30687452a989_20 (e : Evidence) :
    review check_30687452a989_20 e = .met ↔ complete check_30687452a989_20 e :=
  met_iff check_30687452a989_20 e
example : tests check_30687452a989_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
