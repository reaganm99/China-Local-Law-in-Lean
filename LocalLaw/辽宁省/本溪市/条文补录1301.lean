import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十条（节选）　饮用水水源保护区内，禁止一切污染水源的活动。
直接禁止行为
-/
def check_2e50890532d3_10 : Rule := ⟨.direct, "饮用水水源保护区内，", "", "一切污染水源的活动"⟩
theorem rule_2e50890532d3_10 (e : Evidence) :
    review check_2e50890532d3_10 e = .conflict ↔ conflictFacts check_2e50890532d3_10 e :=
  conflict_iff check_2e50890532d3_10 e
example : tests check_2e50890532d3_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十四条（节选）　禁止无证或者超越资质证书规定的经营范围承接城市供水工程的设计、施工业务。
直接禁止行为
-/
def check_2e50890532d3_14 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的经营范围承接城市供水工程的设计、施工业务"⟩
theorem rule_2e50890532d3_14 (e : Evidence) :
    review check_2e50890532d3_14 e = .conflict ↔ conflictFacts check_2e50890532d3_14 e :=
  conflict_iff check_2e50890532d3_14 e
example : tests check_2e50890532d3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十九条（节选）　禁止擅自将自建供水管网系统与城市公共供水管网系统连接；
擅自行为限制
-/
def check_2e50890532d3_19 : Rule := ⟨.unilateral, "", "擅自", "将自建供水管网系统与城市公共供水管网系统连接"⟩
theorem rule_2e50890532d3_19 (e : Evidence) :
    review check_2e50890532d3_19 e = .conflict ↔ conflictFacts check_2e50890532d3_19 e :=
  conflict_iff check_2e50890532d3_19 e
example : tests check_2e50890532d3_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十五条（节选）　在保修期内，不得暂停供热。
直接禁止行为
-/
def check_d01c37a854c2_25 : Rule := ⟨.direct, "在保修期内，", "", "暂停供热"⟩
theorem rule_d01c37a854c2_25 (e : Evidence) :
    review check_d01c37a854c2_25 e = .conflict ↔ conflictFacts check_d01c37a854c2_25 e :=
  conflict_iff check_d01c37a854c2_25 e
example : tests check_d01c37a854c2_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十六条（节选）　供热单位不得以单位欠缴陈欠采暖费为由拒绝供热。
直接禁止行为
-/
def check_d01c37a854c2_26 : Rule := ⟨.direct, "供热单位", "", "以单位欠缴陈欠采暖费为由拒绝供热"⟩
theorem rule_d01c37a854c2_26 (e : Evidence) :
    review check_d01c37a854c2_26 e = .conflict ↔ conflictFacts check_d01c37a854c2_26 e :=
  conflict_iff check_d01c37a854c2_26 e
example : tests check_d01c37a854c2_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第十条（节选）　禁止无资质证书、超越资质等级许可范围或允许其他单位、个人以本企业的名义从事房屋室内装饰装修活动。
直接禁止行为
-/
def check_41179af19f2f_10 : Rule := ⟨.direct, "", "", "无资质证书、超越资质等级许可范围或允许其他单位、个人以本企业的名义从事房屋室内装饰装修活动"⟩
theorem rule_41179af19f2f_10 (e : Evidence) :
    review check_41179af19f2f_10 e = .conflict ↔ conflictFacts check_41179af19f2f_10 e :=
  conflict_iff check_41179af19f2f_10 e
example : tests check_41179af19f2f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第二十六条（节选）　机关、企事业等具有公共服务职能的部门在工作日内不得收取停车费。
直接禁止行为
-/
def check_e342a16ff523_26 : Rule := ⟨.direct, "机关、企事业等具有公共服务职能的部门在工作日内", "", "收取停车费"⟩
theorem rule_e342a16ff523_26 (e : Evidence) :
    review check_e342a16ff523_26 e = .conflict ↔ conflictFacts check_e342a16ff523_26 e :=
  conflict_iff check_e342a16ff523_26 e
example : tests check_e342a16ff523_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第八条（节选）　任何单位和个人不得擅自改变绿地系统规划、绿线和绿地性质、用途；
擅自行为限制
-/
def check_ccc165c7283c_8 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "改变绿地系统规划、绿线和绿地性质、用途"⟩
theorem rule_ccc165c7283c_8 (e : Evidence) :
    review check_ccc165c7283c_8 e = .conflict ↔ conflictFacts check_ccc165c7283c_8 e :=
  conflict_iff check_ccc165c7283c_8 e
example : tests check_ccc165c7283c_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十二条（节选）　应严格遵守有关环境保护的法律、法规，各项建设不得危害居住环境。
直接禁止行为
-/
def check_2665932de1b0_22 : Rule := ⟨.direct, "应严格遵守有关环境保护的法律、法规，各项建设", "", "危害居住环境"⟩
theorem rule_2665932de1b0_22 (e : Evidence) :
    review check_2665932de1b0_22 e = .conflict ↔ conflictFacts check_2665932de1b0_22 e :=
  conflict_iff check_2665932de1b0_22 e
example : tests check_2665932de1b0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第三十二条（节选）　市、县（区）人民政府依法组织有关部门进行事故调查和处理，任何单位和个人不得阻挠和干涉对事故的依法调查、责任认定及处理。
直接禁止行为
-/
def check_65ffe5cd980a_32 : Rule := ⟨.direct, "市、县（区）人民政府依法组织有关部门进行事故调查和处理，任何单位和个人", "", "阻挠和干涉对事故的依法调查、责任认定及处理"⟩
theorem rule_65ffe5cd980a_32 (e : Evidence) :
    review check_65ffe5cd980a_32 e = .conflict ↔ conflictFacts check_65ffe5cd980a_32 e :=
  conflict_iff check_65ffe5cd980a_32 e
example : tests check_65ffe5cd980a_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第十四条（节选）　禁止伪造、变造、买卖、租借采伐许可证。
直接禁止行为
-/
def check_fcf47e6b22a1_14 : Rule := ⟨.direct, "", "", "伪造、变造、买卖、租借采伐许可证"⟩
theorem rule_fcf47e6b22a1_14 (e : Evidence) :
    review check_fcf47e6b22a1_14 e = .conflict ↔ conflictFacts check_fcf47e6b22a1_14 e :=
  conflict_iff check_fcf47e6b22a1_14 e
example : tests check_fcf47e6b22a1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第二十条（节选）　禁止将天然林改造为人工林。
直接禁止行为
-/
def check_fcf47e6b22a1_20 : Rule := ⟨.direct, "", "", "将天然林改造为人工林"⟩
theorem rule_fcf47e6b22a1_20 (e : Evidence) :
    review check_fcf47e6b22a1_20 e = .conflict ↔ conflictFacts check_fcf47e6b22a1_20 e :=
  conflict_iff check_fcf47e6b22a1_20 e
example : tests check_fcf47e6b22a1_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二十四条（节选）　任何单位不得拒绝录用符合录用条件的残疾人。
直接禁止行为
-/
def check_c08150552c65_24 : Rule := ⟨.direct, "任何单位", "", "拒绝录用符合录用条件的残疾人"⟩
theorem rule_c08150552c65_24 (e : Evidence) :
    review check_c08150552c65_24 e = .conflict ↔ conflictFacts check_c08150552c65_24 e :=
  conflict_iff check_c08150552c65_24 e
example : tests check_c08150552c65_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十四条（节选）　禁止转让墓穴。
直接禁止行为
-/
def check_8e4aec44149c_14 : Rule := ⟨.direct, "", "", "转让墓穴"⟩
theorem rule_8e4aec44149c_14 (e : Evidence) :
    review check_8e4aec44149c_14 e = .conflict ↔ conflictFacts check_8e4aec44149c_14 e :=
  conflict_iff check_8e4aec44149c_14 e
example : tests check_8e4aec44149c_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十六条（节选）　禁止将骨灰装棺土葬。
直接禁止行为
-/
def check_8e4aec44149c_26 : Rule := ⟨.direct, "", "", "将骨灰装棺土葬"⟩
theorem rule_8e4aec44149c_26 (e : Evidence) :
    review check_8e4aec44149c_26 e = .conflict ↔ conflictFacts check_8e4aec44149c_26 e :=
  conflict_iff check_8e4aec44149c_26 e
example : tests check_8e4aec44149c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三十二条（节选）　禁止在城市主干道路、繁华商业区、国家机关、部队、学校附近和城市进出口道路两侧从事殡葬用品生产、经营活动。
直接禁止行为
-/
def check_8e4aec44149c_32 : Rule := ⟨.direct, "", "", "在城市主干道路、繁华商业区、国家机关、部队、学校附近和城市进出口道路两侧从事殡葬用品生产、经营活动"⟩
theorem rule_8e4aec44149c_32 (e : Evidence) :
    review check_8e4aec44149c_32 e = .conflict ↔ conflictFacts check_8e4aec44149c_32 e :=
  conflict_iff check_8e4aec44149c_32 e
example : tests check_8e4aec44149c_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第三十三条（节选）　禁止在火葬区制造、运输、销售棺木等土葬用品。
直接禁止行为
-/
def check_8e4aec44149c_33 : Rule := ⟨.direct, "", "", "在火葬区制造、运输、销售棺木等土葬用品"⟩
theorem rule_8e4aec44149c_33 (e : Evidence) :
    review check_8e4aec44149c_33 e = .conflict ↔ conflictFacts check_8e4aec44149c_33 e :=
  conflict_iff check_8e4aec44149c_33 e
example : tests check_8e4aec44149c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第二十四条（节选）　其他任何组织或者个人不得向社会发布灾害性天气预报、警报和气象灾害预警信号。
直接禁止行为
-/
def check_85c3ef75d930_24 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布灾害性天气预报、警报和气象灾害预警信号"⟩
theorem rule_85c3ef75d930_24 (e : Evidence) :
    review check_85c3ef75d930_24 e = .conflict ↔ conflictFacts check_85c3ef75d930_24 e :=
  conflict_iff check_85c3ef75d930_24 e
example : tests check_85c3ef75d930_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第三十条（节选）　其他任何单位和个人不得编造、传播有关气象灾害预测和应急处置工作的虚假信息。
直接禁止行为
-/
def check_85c3ef75d930_30 : Rule := ⟨.direct, "其他任何单位和个人", "", "编造、传播有关气象灾害预测和应急处置工作的虚假信息"⟩
theorem rule_85c3ef75d930_30 (e : Evidence) :
    review check_85c3ef75d930_30 e = .conflict ↔ conflictFacts check_85c3ef75d930_30 e :=
  conflict_iff check_85c3ef75d930_30 e
example : tests check_85c3ef75d930_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第三十二条（节选）　气象主管机构和其他有关部门不得隐瞒、谎报或者授意他人隐瞒、谎报气象灾害信息和灾情。
直接禁止行为
-/
def check_85c3ef75d930_32 : Rule := ⟨.direct, "气象主管机构和其他有关部门", "", "隐瞒、谎报或者授意他人隐瞒、谎报气象灾害信息和灾情"⟩
theorem rule_85c3ef75d930_32 (e : Evidence) :
    review check_85c3ef75d930_32 e = .conflict ↔ conflictFacts check_85c3ef75d930_32 e :=
  conflict_iff check_85c3ef75d930_32 e
example : tests check_85c3ef75d930_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十六条（节选）　禁止无排污许可证或者违反排污许可证的规定向水体或管网排放废水、污水。
直接禁止行为
-/
def check_cc71a3922a2c_16 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可证的规定向水体或管网排放废水、污水"⟩
theorem rule_cc71a3922a2c_16 (e : Evidence) :
    review check_cc71a3922a2c_16 e = .conflict ↔ conflictFacts check_cc71a3922a2c_16 e :=
  conflict_iff check_cc71a3922a2c_16 e
example : tests check_cc71a3922a2c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四十三条（节选）　利用屋面安装太阳能热水器等设施，不得破坏屋面、影响建筑防水功能和房屋安全。
直接禁止行为
-/
def check_aebbb4524b01_43 : Rule := ⟨.direct, "利用屋面安装太阳能热水器等设施，", "", "破坏屋面、影响建筑防水功能和房屋安全"⟩
theorem rule_aebbb4524b01_43 (e : Evidence) :
    review check_aebbb4524b01_43 e = .conflict ↔ conflictFacts check_aebbb4524b01_43 e :=
  conflict_iff check_aebbb4524b01_43 e
example : tests check_aebbb4524b01_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四十六条（节选）　物业管理区域内规划用于停放车辆的车库不得改变用途。
直接禁止行为
-/
def check_aebbb4524b01_46 : Rule := ⟨.direct, "物业管理区域内规划用于停放车辆的车库", "", "改变用途"⟩
theorem rule_aebbb4524b01_46 (e : Evidence) :
    review check_aebbb4524b01_46 e = .conflict ↔ conflictFacts check_aebbb4524b01_46 e :=
  conflict_iff check_aebbb4524b01_46 e
example : tests check_aebbb4524b01_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第十六条（节选）　禁止毒鱼、电鱼和使用破坏性网具及采取其他破坏性方法捕捞野生鱼类。
直接禁止行为
-/
def check_bc8565d3c73d_16 : Rule := ⟨.direct, "", "", "毒鱼、电鱼和使用破坏性网具及采取其他破坏性方法捕捞野生鱼类"⟩
theorem rule_bc8565d3c73d_16 (e : Evidence) :
    review check_bc8565d3c73d_16 e = .conflict ↔ conflictFacts check_bc8565d3c73d_16 e :=
  conflict_iff check_bc8565d3c73d_16 e
example : tests check_bc8565d3c73d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十四条（节选）　禁止开荒种植；
直接禁止行为
-/
def check_bc8565d3c73d_24 : Rule := ⟨.direct, "", "", "开荒种植"⟩
theorem rule_bc8565d3c73d_24 (e : Evidence) :
    review check_bc8565d3c73d_24 e = .conflict ↔ conflictFacts check_bc8565d3c73d_24 e :=
  conflict_iff check_bc8565d3c73d_24 e
example : tests check_bc8565d3c73d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第十二条（节选）　禁止在禁渔期、禁渔区捕捞野生鱼类。
直接禁止行为
-/
def check_cb6c914ff5f0_12 : Rule := ⟨.direct, "", "", "在禁渔期、禁渔区捕捞野生鱼类"⟩
theorem rule_cb6c914ff5f0_12 (e : Evidence) :
    review check_cb6c914ff5f0_12 e = .conflict ↔ conflictFacts check_cb6c914ff5f0_12 e :=
  conflict_iff check_cb6c914ff5f0_12 e
example : tests check_cb6c914ff5f0_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第六条（节选）　任何部门、单位不得违法设定非税收入的项目、范围和标准；
直接禁止行为
-/
def check_2626df5d829c_6 : Rule := ⟨.direct, "任何部门、单位", "", "违法设定非税收入的项目、范围和标准"⟩
theorem rule_2626df5d829c_6 (e : Evidence) :
    review check_2626df5d829c_6 e = .conflict ↔ conflictFacts check_2626df5d829c_6 e :=
  conflict_iff check_2626df5d829c_6 e
example : tests check_2626df5d829c_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第十六条（节选）　执收单位不得以任何形式将非税收入分成资金直接上解其上级执收单位或者拨付其下级执收单位。
直接禁止行为
-/
def check_2626df5d829c_16 : Rule := ⟨.direct, "执收单位", "", "以任何形式将非税收入分成资金直接上解其上级执收单位或者拨付其下级执收单位"⟩
theorem rule_2626df5d829c_16 (e : Evidence) :
    review check_2626df5d829c_16 e = .conflict ↔ conflictFacts check_2626df5d829c_16 e :=
  conflict_iff check_2626df5d829c_16 e
example : tests check_2626df5d829c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
