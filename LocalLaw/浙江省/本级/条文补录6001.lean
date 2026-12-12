import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十七条（节选）　义乌试验区内各类市场主体从事经营活动，应当遵守法律法规，遵守社会公德、商业道德。
并列行动分别核对
-/
def check_f257573178d3_27 : Rule :=
  ⟨"义乌试验区内各类市场主体从事经营活动，应当", "遵守法律法规", "", "遵守社会公德、商业道德", .must⟩
theorem rule_f257573178d3_27 (e : Evidence) :
    review check_f257573178d3_27 e = .met ↔ complete check_f257573178d3_27 e :=
  met_iff check_f257573178d3_27 e
example : tests check_f257573178d3_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第十八条（节选）　搬迁撤并类村庄，应当限制新建、扩建建设项目，并按照规定推进全域土地综合整治。
同案两步履行核对
-/
def check_d8a1775960fc_18 : Rule :=
  ⟨"搬迁撤并类村庄，应当", "限制新建、扩建建设项目", "并", "按照规定推进全域土地综合整治", .must⟩
theorem rule_d8a1775960fc_18 (e : Evidence) :
    review check_d8a1775960fc_18 e = .met ↔ complete check_d8a1775960fc_18 e :=
  met_iff check_d8a1775960fc_18 e
example : tests check_d8a1775960fc_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第二十八条（节选）　专利行政部门行使本条第一款、第二款规定的职权时，当事人应当协助、配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_22d3c53fcb99_28 : Rule :=
  ⟨"专利行政部门行使本条第一款、第二款规定的职权时，当事人应当", "协助、配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_22d3c53fcb99_28 (e : Evidence) :
    review check_22d3c53fcb99_28 e = .met ↔ complete check_22d3c53fcb99_28 e :=
  met_iff check_22d3c53fcb99_28 e
example : tests check_22d3c53fcb99_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十八条（节选）　监督抽查和质量监测的检验工作应当委托有资质的检验机构进行，不得向被检验人收取检验费用。
同案履行及禁止核对
-/
def check_1987789056d3_18 : Rule :=
  ⟨"监督抽查和质量监测的检验工作应当", "委托有资质的检验机构进行", "不得", "向被检验人收取检验费用", .mustNot⟩
theorem rule_1987789056d3_18 (e : Evidence) :
    review check_1987789056d3_18 e = .met ↔ complete check_1987789056d3_18 e :=
  met_iff check_1987789056d3_18 e
example : tests check_1987789056d3_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十二条（节选）　省级财政应当在预算中安排中小微企业发展专项资金，并适当向山区、海岛县（市、区）倾斜。
同案两步履行核对
-/
def check_11feac31dc92_32 : Rule :=
  ⟨"省级财政应当", "在预算中安排中小微企业发展专项资金", "并", "适当向山区、海岛县（市、区）倾斜", .must⟩
theorem rule_11feac31dc92_32 (e : Evidence) :
    review check_11feac31dc92_32 e = .met ↔ complete check_11feac31dc92_32 e :=
  met_iff check_11feac31dc92_32 e
example : tests check_11feac31dc92_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第三条（节选）　公共信用信息的归集、披露、使用及其管理活动，应当遵循合法、安全、及时、准确的原则，不得侵犯国家秘密、商业秘密和个人隐私。
同案履行及禁止核对
-/
def check_9254a041d75b_3 : Rule :=
  ⟨"公共信用信息的归集、披露、使用及其管理活动，应当", "遵循合法、安全、及时、准确的原则", "不得", "侵犯国家秘密、商业秘密和个人隐私", .mustNot⟩
theorem rule_9254a041d75b_3 (e : Evidence) :
    review check_9254a041d75b_3 e = .met ↔ complete check_9254a041d75b_3 e :=
  met_iff check_9254a041d75b_3 e
example : tests check_9254a041d75b_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第十四条（节选）　劳动人事争议仲裁院应当配备专职仲裁员和办案辅助工作人员，配置必要的案件审理场所和设施设备。
并列行动分别核对
-/
def check_ab03911eb670_14 : Rule :=
  ⟨"劳动人事争议仲裁院应当", "配备专职仲裁员和办案辅助工作人员", "", "配置必要的案件审理场所和设施设备", .must⟩
theorem rule_ab03911eb670_14 (e : Evidence) :
    review check_ab03911eb670_14 e = .met ↔ complete check_ab03911eb670_14 e :=
  met_iff check_ab03911eb670_14 e
example : tests check_ab03911eb670_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二十七条（节选）　当事人申请证人出庭作证，应当在举证期限届满前提出，并经仲裁庭准许。
同案两步履行核对
-/
def check_ab03911eb670_27 : Rule :=
  ⟨"当事人申请证人出庭作证，应当", "在举证期限届满前提出", "并", "经仲裁庭准许", .must⟩
theorem rule_ab03911eb670_27 (e : Evidence) :
    review check_ab03911eb670_27 e = .met ↔ complete check_ab03911eb670_27 e :=
  met_iff check_ab03911eb670_27 e
example : tests check_ab03911eb670_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第二十七条（节选）　经本级人民代表大会常务委员会审查和批准的发展规划调整方案，应当及时公布，并向人民代表大会下次会议报告。
同案两步履行核对
-/
def check_df5b44209454_27 : Rule :=
  ⟨"经本级人民代表大会常务委员会审查和批准的发展规划调整方案，应当", "及时公布", "并", "向人民代表大会下次会议报告", .must⟩
theorem rule_df5b44209454_27 (e : Evidence) :
    review check_df5b44209454_27 e = .met ↔ complete check_df5b44209454_27 e :=
  met_iff check_df5b44209454_27 e
example : tests check_df5b44209454_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第八条（节选）　司法鉴定机构和司法鉴定人应当遵守法律、法规，遵守职业道德、职业纪律和鉴定技术规范。
并列行动分别核对
-/
def check_e4ea9ff0f7c0_8 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人应当", "遵守法律、法规", "", "遵守职业道德、职业纪律和鉴定技术规范", .must⟩
theorem rule_e4ea9ff0f7c0_8 (e : Evidence) :
    review check_e4ea9ff0f7c0_8 e = .met ↔ complete check_e4ea9ff0f7c0_8 e :=
  met_iff check_e4ea9ff0f7c0_8 e
example : tests check_e4ea9ff0f7c0_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四十二条（节选）　司法鉴定机构和司法鉴定人应当保守在执业活动中知悉的国家秘密、商业秘密，不得泄露个人隐私。
同案履行及禁止核对
-/
def check_e4ea9ff0f7c0_42 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人应当", "保守在执业活动中知悉的国家秘密、商业秘密", "不得", "泄露个人隐私", .mustNot⟩
theorem rule_e4ea9ff0f7c0_42 (e : Evidence) :
    review check_e4ea9ff0f7c0_42 e = .met ↔ complete check_e4ea9ff0f7c0_42 e :=
  met_iff check_e4ea9ff0f7c0_42 e
example : tests check_e4ea9ff0f7c0_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十六条（节选）　被征收人要求提供其他用于产权调换房屋的，房屋征收部门应当在六个月内交付与原用于产权调换房屋面积、地段相当的现房，并依照本条例第十六条、第十七条的规定计算、结清差价。
同案两步履行核对
-/
def check_384a6841e707_26 : Rule :=
  ⟨"被征收人要求提供其他用于产权调换房屋的，房屋征收部门应当", "在六个月内交付与原用于产权调换房屋面积、地段相当的现房", "并", "依照本条例第十六条、第十七条的规定计算、结清差价", .must⟩
theorem rule_384a6841e707_26 (e : Evidence) :
    review check_384a6841e707_26 e = .met ↔ complete check_384a6841e707_26 e :=
  met_iff check_384a6841e707_26 e
example : tests check_384a6841e707_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十七条（节选）　县级以上人民政府有关部门、乡镇人民政府、街道办事处、村（居）民委员会、农村集体经济组织以及相关组织或者个人应当配合土地调查工作，如实提供相关资料。
并列行动分别核对
-/
def check_e17812b3f9ad_17 : Rule :=
  ⟨"县级以上人民政府有关部门、乡镇人民政府、街道办事处、村（居）民委员会、农村集体经济组织以及相关组织或者个人应当", "配合土地调查工作", "", "如实提供相关资料", .must⟩
theorem rule_e17812b3f9ad_17 (e : Evidence) :
    review check_e17812b3f9ad_17 e = .met ↔ complete check_e17812b3f9ad_17 e :=
  met_iff check_e17812b3f9ad_17 e
example : tests check_e17812b3f9ad_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第十五条（节选）　城市照明灯光、广告灯光、景观灯光和建筑物、构筑物外墙玻璃的设置，应当符合城市容貌标准、城市景观风貌控制和引导要求以及环境保护要求，并保持整洁、完好、美观。
同案两步履行核对
-/
def check_6d2c6d399ac6_15 : Rule :=
  ⟨"城市照明灯光、广告灯光、景观灯光和建筑物、构筑物外墙玻璃的设置，应当", "符合城市容貌标准、城市景观风貌控制和引导要求以及环境保护要求", "并", "保持整洁、完好、美观", .must⟩
theorem rule_6d2c6d399ac6_15 (e : Evidence) :
    review check_6d2c6d399ac6_15 e = .met ↔ complete check_6d2c6d399ac6_15 e :=
  met_iff check_6d2c6d399ac6_15 e
example : tests check_6d2c6d399ac6_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第二十二条（节选）　城市道路上运输砂石、水泥等散装货物、液体、垃圾、粪便等车辆，应当采取密闭、全覆盖、清洗等措施，不得泄漏、散落和带泥运行。
同案履行及禁止核对
-/
def check_6d2c6d399ac6_22 : Rule :=
  ⟨"城市道路上运输砂石、水泥等散装货物、液体、垃圾、粪便等车辆，应当", "采取密闭、全覆盖、清洗等措施", "不得", "泄漏、散落和带泥运行", .mustNot⟩
theorem rule_6d2c6d399ac6_22 (e : Evidence) :
    review check_6d2c6d399ac6_22 e = .met ↔ complete check_6d2c6d399ac6_22 e :=
  met_iff check_6d2c6d399ac6_22 e
example : tests check_6d2c6d399ac6_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十五条（节选）　遗产区、缓冲区以外的核心监控区的开发利用，应当符合生态环境保护、国土空间管控等要求，并与大运河遗产及其历史风貌相适应。
同案两步履行核对
-/
def check_eba578d8fae2_25 : Rule :=
  ⟨"遗产区、缓冲区以外的核心监控区的开发利用，应当", "符合生态环境保护、国土空间管控等要求", "并", "与大运河遗产及其历史风貌相适应", .must⟩
theorem rule_eba578d8fae2_25 (e : Evidence) :
    review check_eba578d8fae2_25 e = .met ↔ complete check_eba578d8fae2_25 e :=
  met_iff check_eba578d8fae2_25 e
example : tests check_eba578d8fae2_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第七条（节选）　省宗教团体对其设立的宗教院校应当履行办学主体责任，明确宗教院校的培养目标；
并列行动分别核对
-/
def check_438661073c0e_7 : Rule :=
  ⟨"省宗教团体对其设立的宗教院校应当", "履行办学主体责任", "", "明确宗教院校的培养目标", .must⟩
theorem rule_438661073c0e_7 (e : Evidence) :
    review check_438661073c0e_7 e = .met ↔ complete check_438661073c0e_7 e :=
  met_iff check_438661073c0e_7 e
example : tests check_438661073c0e_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第七条（节选）　本省行政区域内的机关、组织和个人应当尊重代表的权利，支持代表依法执行代表职务。
并列行动分别核对
-/
def check_476f77a6b93b_7 : Rule :=
  ⟨"本省行政区域内的机关、组织和个人应当", "尊重代表的权利", "", "支持代表依法执行代表职务", .must⟩
theorem rule_476f77a6b93b_7 (e : Evidence) :
    review check_476f77a6b93b_7 e = .met ↔ complete check_476f77a6b93b_7 e :=
  met_iff check_476f77a6b93b_7 e
example : tests check_476f77a6b93b_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十八条（节选）　有关机关应当将处理结果书面报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团，并告知代表。
同案两步履行核对
-/
def check_476f77a6b93b_28 : Rule :=
  ⟨"有关机关应当", "将处理结果书面报告本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "并", "告知代表", .must⟩
theorem rule_476f77a6b93b_28 (e : Evidence) :
    review check_476f77a6b93b_28 e = .met ↔ complete check_476f77a6b93b_28 e :=
  met_iff check_476f77a6b93b_28 e
example : tests check_476f77a6b93b_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十二条（节选）　代表建议、批评和意见的办理情况，应当向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告，并印发下一次人民代表大会会议。
同案两步履行核对
-/
def check_476f77a6b93b_42 : Rule :=
  ⟨"代表建议、批评和意见的办理情况，应当", "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团报告", "并", "印发下一次人民代表大会会议", .must⟩
theorem rule_476f77a6b93b_42 (e : Evidence) :
    review check_476f77a6b93b_42 e = .met ↔ complete check_476f77a6b93b_42 e :=
  met_iff check_476f77a6b93b_42 e
example : tests check_476f77a6b93b_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第十二条（节选）　承包期内，承包方家庭成员分户并申请分别签订承包合同的，发包方应当与分立后的农户分别签订，并依法办理土地承包经营权证变更登记。
同案两步履行核对
-/
def check_368ae3638870_12 : Rule :=
  ⟨"承包期内，承包方家庭成员分户并申请分别签订承包合同的，发包方应当", "与分立后的农户分别签订", "并", "依法办理土地承包经营权证变更登记", .must⟩
theorem rule_368ae3638870_12 (e : Evidence) :
    review check_368ae3638870_12 e = .met ↔ complete check_368ae3638870_12 e :=
  met_iff check_368ae3638870_12 e
example : tests check_368ae3638870_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第十八条（节选）　对工会提出的意见，有关部门应当及时研究，并给予答复。
同案两步履行核对
-/
def check_685ed0246023_18 : Rule :=
  ⟨"对工会提出的意见，有关部门应当", "及时研究", "并", "给予答复", .must⟩
theorem rule_685ed0246023_18 (e : Evidence) :
    review check_685ed0246023_18 e = .met ↔ complete check_685ed0246023_18 e :=
  met_iff check_685ed0246023_18 e
example : tests check_685ed0246023_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第六条（节选）　经营者应当遵守《中华人民共和国消费者权益保护法》《中华人民共和国产品质量法》《中华人民共和国价格法》等有关法律、法规的规定，履行保障消费者权益的义务。
并列行动分别核对
-/
def check_6e24f15f4f76_6 : Rule :=
  ⟨"经营者应当", "遵守《中华人民共和国消费者权益保护法》《中华人民共和国产品质量法》《中华人民共和国价格法》等有关法律、法规的规定", "", "履行保障消费者权益的义务", .must⟩
theorem rule_6e24f15f4f76_6 (e : Evidence) :
    review check_6e24f15f4f76_6 e = .met ↔ complete check_6e24f15f4f76_6 e :=
  met_iff check_6e24f15f4f76_6 e
example : tests check_6e24f15f4f76_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第十三条（节选）　赡养人应当尊重老年夫妻共同生活的意愿，不得强迫老年夫妻分开居住。
同案履行及禁止核对
-/
def check_a606f180ae58_13 : Rule :=
  ⟨"赡养人应当", "尊重老年夫妻共同生活的意愿", "不得", "强迫老年夫妻分开居住", .mustNot⟩
theorem rule_a606f180ae58_13 (e : Evidence) :
    review check_a606f180ae58_13 e = .met ↔ complete check_a606f180ae58_13 e :=
  met_iff check_a606f180ae58_13 e
example : tests check_a606f180ae58_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第二十八条（节选）　广播、电视、报刊、互联网站等媒体应当开展经常性的家庭教育公益性宣传，普及家庭教育知识。
并列行动分别核对
-/
def check_454992841977_28 : Rule :=
  ⟨"广播、电视、报刊、互联网站等媒体应当", "开展经常性的家庭教育公益性宣传", "", "普及家庭教育知识", .must⟩
theorem rule_454992841977_28 (e : Evidence) :
    review check_454992841977_28 e = .met ↔ complete check_454992841977_28 e :=
  met_iff check_454992841977_28 e
example : tests check_454992841977_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第二十条（节选）　利用电视、互联网等媒介以直播、短视频等形式推销商品或者服务，应当遵守法律、法规、规章规定，不得进行虚假或者引人误解的商业宣传。
同案履行及禁止核对
-/
def check_f88a3c505d39_20 : Rule :=
  ⟨"利用电视、互联网等媒介以直播、短视频等形式推销商品或者服务，应当", "遵守法律、法规、规章规定", "不得", "进行虚假或者引人误解的商业宣传", .mustNot⟩
theorem rule_f88a3c505d39_20 (e : Evidence) :
    review check_f88a3c505d39_20 e = .met ↔ complete check_f88a3c505d39_20 e :=
  met_iff check_f88a3c505d39_20 e
example : tests check_f88a3c505d39_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十五条（节选）　广播电视台（站）的新闻报道应当真实、客观、公正，不得弄虚作假。
同案履行及禁止核对
-/
def check_572cf33c114c_25 : Rule :=
  ⟨"广播电视台（站）的新闻报道应当", "真实、客观、公正", "不得", "弄虚作假", .mustNot⟩
theorem rule_572cf33c114c_25 (e : Evidence) :
    review check_572cf33c114c_25 e = .met ↔ complete check_572cf33c114c_25 e :=
  met_iff check_572cf33c114c_25 e
example : tests check_572cf33c114c_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第六条（节选）　监理单位应当取得省建设行政主管部门或者国务院有关部门核发的资质证书，并按照核准的资质等级从事监理业务。
同案两步履行核对
-/
def check_7de2d199d388_6 : Rule :=
  ⟨"监理单位应当", "取得省建设行政主管部门或者国务院有关部门核发的资质证书", "并", "按照核准的资质等级从事监理业务", .must⟩
theorem rule_7de2d199d388_6 (e : Evidence) :
    review check_7de2d199d388_6 e = .met ↔ complete check_7de2d199d388_6 e :=
  met_iff check_7de2d199d388_6 e
example : tests check_7de2d199d388_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第三条（节选）　经济开发建设及文物利用等活动，必须遵循文物工作的方针，不得对文物造成损害。
同案履行及禁止核对
-/
def check_50e39c7537f2_3 : Rule :=
  ⟨"经济开发建设及文物利用等活动，必须", "遵循文物工作的方针", "不得", "对文物造成损害", .mustNot⟩
theorem rule_50e39c7537f2_3 (e : Evidence) :
    review check_50e39c7537f2_3 e = .met ↔ complete check_50e39c7537f2_3 e :=
  met_iff check_50e39c7537f2_3 e
example : tests check_50e39c7537f2_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十九条（节选）　建设项目施工、运营或者植树造林等活动，应当与已建成的固定无线电监测台（站）保持国家规定的安全间距，不得危及固定无线电监测台（站）的安全或者妨碍其正常使用。
同案履行及禁止核对
-/
def check_733d5bc98035_19 : Rule :=
  ⟨"建设项目施工、运营或者植树造林等活动，应当", "与已建成的固定无线电监测台（站）保持国家规定的安全间距", "不得", "危及固定无线电监测台（站）的安全或者妨碍其正常使用", .mustNot⟩
theorem rule_733d5bc98035_19 (e : Evidence) :
    review check_733d5bc98035_19 e = .met ↔ complete check_733d5bc98035_19 e :=
  met_iff check_733d5bc98035_19 e
example : tests check_733d5bc98035_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第四十四条（节选）　从事未成年人沉迷网络预防和干预活动的机构，应当根据未成年人身心发展规律和不同特点采取科学合理的预防和干预措施，不得通过体罚、变相体罚、殴打、辱骂、虐待或者其他侮辱人格尊严的方式开展预防和干预未成年人沉迷网络的活动。
同案履行及禁止核对
-/
def check_ccccba7c81f0_44 : Rule :=
  ⟨"从事未成年人沉迷网络预防和干预活动的机构，应当", "根据未成年人身心发展规律和不同特点采取科学合理的预防和干预措施", "不得", "通过体罚、变相体罚、殴打、辱骂、虐待或者其他侮辱人格尊严的方式开展预防和干预未成年人沉迷网络的活动", .mustNot⟩
theorem rule_ccccba7c81f0_44 (e : Evidence) :
    review check_ccccba7c81f0_44 e = .met ↔ complete check_ccccba7c81f0_44 e :=
  met_iff check_ccccba7c81f0_44 e
example : tests check_ccccba7c81f0_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第六条（节选）　村民委员会应当尊重和支持村经济合作社依法独立进行经济活动的自主权，保障村经济合作社及其社员的合法权益。
并列行动分别核对
-/
def check_edb23f184acc_6 : Rule :=
  ⟨"村民委员会应当", "尊重和支持村经济合作社依法独立进行经济活动的自主权", "", "保障村经济合作社及其社员的合法权益", .must⟩
theorem rule_edb23f184acc_6 (e : Evidence) :
    review check_edb23f184acc_6 e = .met ↔ complete check_edb23f184acc_6 e :=
  met_iff check_edb23f184acc_6 e
example : tests check_edb23f184acc_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十四条（节选）　机关、团体、企业事业单位以及其他组织应当加强建设项目档案、科学技术研究档案、设备仪器档案等的收集、整理和保护，并按照国家规定向有关单位或者档案馆移交档案。
同案两步履行核对
-/
def check_d499ecdbddb1_24 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织应当", "加强建设项目档案、科学技术研究档案、设备仪器档案等的收集、整理和保护", "并", "按照国家规定向有关单位或者档案馆移交档案", .must⟩
theorem rule_d499ecdbddb1_24 (e : Evidence) :
    review check_d499ecdbddb1_24 e = .met ↔ complete check_d499ecdbddb1_24 e :=
  met_iff check_d499ecdbddb1_24 e
example : tests check_d499ecdbddb1_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十九条（节选）　对应当共同负责的档案开放审核工作，不得拒绝、推诿、拖延。
同案履行及禁止核对
-/
def check_d499ecdbddb1_29 : Rule :=
  ⟨"对应当", "共同负责的档案开放审核工作", "不得", "拒绝、推诿、拖延", .mustNot⟩
theorem rule_d499ecdbddb1_29 (e : Evidence) :
    review check_d499ecdbddb1_29 e = .met ↔ complete check_d499ecdbddb1_29 e :=
  met_iff check_d499ecdbddb1_29 e
example : tests check_d499ecdbddb1_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四十条（节选）　检验机构实施监督检验，被检验人应当予以配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_07db8d648960_40 : Rule :=
  ⟨"检验机构实施监督检验，被检验人应当", "予以配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_07db8d648960_40 (e : Evidence) :
    review check_07db8d648960_40 e = .met ↔ complete check_07db8d648960_40 e :=
  met_iff check_07db8d648960_40 e
example : tests check_07db8d648960_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十七条（节选）　森林火灾扑灭后，森林消防指挥部（所）应当对火灾现场进行全面清理，并留有足够人员看守火场。
同案两步履行核对
-/
def check_d5c92af4539d_27 : Rule :=
  ⟨"森林火灾扑灭后，森林消防指挥部（所）应当", "对火灾现场进行全面清理", "并", "留有足够人员看守火场", .must⟩
theorem rule_d5c92af4539d_27 (e : Evidence) :
    review check_d5c92af4539d_27 e = .met ↔ complete check_d5c92af4539d_27 e :=
  met_iff check_d5c92af4539d_27 e
example : tests check_d5c92af4539d_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第四十二条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者设置的水污染物排放自动监测设备应当与生态环境主管部门联网，并保证监测设备正常运行。
同案两步履行核对
-/
def check_f995474ca4e9_42 : Rule :=
  ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者设置的水污染物排放自动监测设备应当", "与生态环境主管部门联网", "并", "保证监测设备正常运行", .must⟩
theorem rule_f995474ca4e9_42 (e : Evidence) :
    review check_f995474ca4e9_42 e = .met ↔ complete check_f995474ca4e9_42 e :=
  met_iff check_f995474ca4e9_42 e
example : tests check_f995474ca4e9_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第六条（节选）　流动人口应当遵守法律、法规，依法履行国家和本省规定的义务。
并列行动分别核对
-/
def check_cd41d87a21bb_6 : Rule :=
  ⟨"流动人口应当", "遵守法律、法规", "", "依法履行国家和本省规定的义务", .must⟩
theorem rule_cd41d87a21bb_6 (e : Evidence) :
    review check_cd41d87a21bb_6 e = .met ↔ complete check_cd41d87a21bb_6 e :=
  met_iff check_cd41d87a21bb_6 e
example : tests check_cd41d87a21bb_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第八条（节选）　县级以上人民政府每年应当安排一定比例的财政性资金投入基本养老保险基金，并列入财政预算。
同案两步履行核对
-/
def check_e81b1a594a42_8 : Rule :=
  ⟨"县级以上人民政府每年应当", "安排一定比例的财政性资金投入基本养老保险基金", "并", "列入财政预算", .must⟩
theorem rule_e81b1a594a42_8 (e : Evidence) :
    review check_e81b1a594a42_8 e = .met ↔ complete check_e81b1a594a42_8 e :=
  met_iff check_e81b1a594a42_8 e
example : tests check_e81b1a594a42_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第十二条（节选）　县级以上人民政府人力资源社会保障主管部门及职业介绍服务机构，应当对外来务工人员加强艾滋病防治的宣传教育，并为其提供有关信息和咨询服务。
同案两步履行核对
-/
def check_c27d52a2c860_12 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障主管部门及职业介绍服务机构，应当", "对外来务工人员加强艾滋病防治的宣传教育", "并", "为其提供有关信息和咨询服务", .must⟩
theorem rule_c27d52a2c860_12 (e : Evidence) :
    review check_c27d52a2c860_12 e = .met ↔ complete check_c27d52a2c860_12 e :=
  met_iff check_c27d52a2c860_12 e
example : tests check_c27d52a2c860_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第八条（节选）　社会公用计量标准应当有专人保管和维护，不得擅自停止使用。
同案履行及禁止核对
-/
def check_1bc26374fed5_8 : Rule :=
  ⟨"社会公用计量标准应当", "有专人保管和维护", "不得", "擅自停止使用", .mustNot⟩
theorem rule_1bc26374fed5_8 (e : Evidence) :
    review check_1bc26374fed5_8 e = .met ↔ complete check_1bc26374fed5_8 e :=
  met_iff check_1bc26374fed5_8 e
example : tests check_1bc26374fed5_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第四十四条（节选）　道路旅客运输站（场）经营者应当向公众提供真实有效的票务信息,按照规定接入统一的售票信息服务平台，并提供窗口、网络、电话等多种售票方式。
同案两步履行核对
-/
def check_d5b278273081_44 : Rule :=
  ⟨"道路旅客运输站（场）经营者应当", "向公众提供真实有效的票务信息,按照规定接入统一的售票信息服务平台", "并", "提供窗口、网络、电话等多种售票方式", .must⟩
theorem rule_d5b278273081_44 (e : Evidence) :
    review check_d5b278273081_44 e = .met ↔ complete check_d5b278273081_44 e :=
  met_iff check_d5b278273081_44 e
example : tests check_d5b278273081_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十七条（节选）　流域内水库、水电站、闸坝等工程管理单位应当服从各级人民政府防汛防台抗旱指挥机构的统一调度，保障流域防汛防台抗旱安全。
并列行动分别核对
-/
def check_8361e885f9b8_17 : Rule :=
  ⟨"流域内水库、水电站、闸坝等工程管理单位应当", "服从各级人民政府防汛防台抗旱指挥机构的统一调度", "", "保障流域防汛防台抗旱安全", .must⟩
theorem rule_8361e885f9b8_17 (e : Evidence) :
    review check_8361e885f9b8_17 e = .met ↔ complete check_8361e885f9b8_17 e :=
  met_iff check_8361e885f9b8_17 e
example : tests check_8361e885f9b8_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第十三条（节选）　新闻媒体刊登、播发地震预报消息，应当以国务院或者省人民政府发布的地震预报意见为准，并注明发布主体；
同案两步履行核对
-/
def check_3c5f1e60fb23_13 : Rule :=
  ⟨"新闻媒体刊登、播发地震预报消息，应当", "以国务院或者省人民政府发布的地震预报意见为准", "并", "注明发布主体", .must⟩
theorem rule_3c5f1e60fb23_13 (e : Evidence) :
    review check_3c5f1e60fb23_13 e = .met ↔ complete check_3c5f1e60fb23_13 e :=
  met_iff check_3c5f1e60fb23_13 e
example : tests check_3c5f1e60fb23_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第三十九条（节选）　利用非物质文化遗产进行创作、改编、表演、展示、产品开发、旅游等活动，应当尊重其原真性和文化内涵，不得歪曲滥用。
同案履行及禁止核对
-/
def check_27d97e437ab1_39 : Rule :=
  ⟨"利用非物质文化遗产进行创作、改编、表演、展示、产品开发、旅游等活动，应当", "尊重其原真性和文化内涵", "不得", "歪曲滥用", .mustNot⟩
theorem rule_27d97e437ab1_39 (e : Evidence) :
    review check_27d97e437ab1_39 e = .met ↔ complete check_27d97e437ab1_39 e :=
  met_iff check_27d97e437ab1_39 e
example : tests check_27d97e437ab1_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会组成人员或者乡（镇）人民代表大会代表对本年度上一阶段预算执行情况报告的审议意见，本级人民政府应当研究处理，并按照要求向常务委员会或者乡（镇）人民代表大会提出研究处理情况报告。
同案两步履行核对
-/
def check_010f64d20836_23 : Rule :=
  ⟨"县级以上人民代表大会常务委员会组成人员或者乡（镇）人民代表大会代表对本年度上一阶段预算执行情况报告的审议意见，本级人民政府应当", "研究处理", "并", "按照要求向常务委员会或者乡（镇）人民代表大会提出研究处理情况报告", .must⟩
theorem rule_010f64d20836_23 (e : Evidence) :
    review check_010f64d20836_23 e = .met ↔ complete check_010f64d20836_23 e :=
  met_iff check_010f64d20836_23 e
example : tests check_010f64d20836_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第五十九条（节选）　对本条例施行前已设立的市、县级风景名胜区，设区的市和县（市、区）人民政府应当加强规划、建设、保护和管理，并做好申请设立国家级或者省级风景名胜区的工作。
同案两步履行核对
-/
def check_5e3d94522811_59 : Rule :=
  ⟨"对本条例施行前已设立的市、县级风景名胜区，设区的市和县（市、区）人民政府应当", "加强规划、建设、保护和管理", "并", "做好申请设立国家级或者省级风景名胜区的工作", .must⟩
theorem rule_5e3d94522811_59 (e : Evidence) :
    review check_5e3d94522811_59 e = .met ↔ complete check_5e3d94522811_59 e :=
  met_iff check_5e3d94522811_59 e
example : tests check_5e3d94522811_59 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
