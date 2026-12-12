import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十七条（节选）　焦得布、尾山、火烧山、二龙眼泉、宝龙泉、双龙泉、响水泉等矿水区应当进行科学保护，不得以任何方式污染泉水及其水源区域。
同案履行及禁止核对
-/
def check_c8471662bcb3_17 : Rule :=
  ⟨"焦得布、尾山、火烧山、二龙眼泉、宝龙泉、双龙泉、响水泉等矿水区应当", "进行科学保护", "不得", "以任何方式污染泉水及其水源区域", .mustNot⟩
theorem rule_c8471662bcb3_17 (e : Evidence) :
    review check_c8471662bcb3_17 e = .met ↔ complete check_c8471662bcb3_17 e :=
  met_iff check_c8471662bcb3_17 e
example : tests check_c8471662bcb3_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十六条（节选）　在购销活动中，以单方质量检验结论为结算依据的，应当符合有关标准或者标样的规定，不得提等提级、压等压级。
同案履行及禁止核对
-/
def check_d5e72f3df432_26 : Rule :=
  ⟨"在购销活动中，以单方质量检验结论为结算依据的，应当", "符合有关标准或者标样的规定", "不得", "提等提级、压等压级", .mustNot⟩
theorem rule_d5e72f3df432_26 (e : Evidence) :
    review check_d5e72f3df432_26 e = .met ↔ complete check_d5e72f3df432_26 e :=
  met_iff check_d5e72f3df432_26 e
example : tests check_d5e72f3df432_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第十六条（节选）　办理代表建议、批评和意见应当实行部门领导、具体承办单位领导和承办人员分级负责的制度，落实办理工作责任制。
并列行动分别核对
-/
def check_9ec88050963a_16 : Rule :=
  ⟨"办理代表建议、批评和意见应当", "实行部门领导、具体承办单位领导和承办人员分级负责的制度", "", "落实办理工作责任制", .must⟩
theorem rule_9ec88050963a_16 (e : Evidence) :
    review check_9ec88050963a_16 e = .met ↔ complete check_9ec88050963a_16 e :=
  met_iff check_9ec88050963a_16 e
example : tests check_9ec88050963a_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十条（节选）　省人民政府提出的法规案，应当经其全体会议或者常务会议讨论通过，并于常务委员会举行会议15日前提交常务委员会。
同案两步履行核对
-/
def check_56ec4f7d4708_50 : Rule :=
  ⟨"省人民政府提出的法规案，应当", "经其全体会议或者常务会议讨论通过", "并", "于常务委员会举行会议15日前提交常务委员会", .must⟩
theorem rule_56ec4f7d4708_50 (e : Evidence) :
    review check_56ec4f7d4708_50 e = .met ↔ complete check_56ec4f7d4708_50 e :=
  met_iff check_56ec4f7d4708_50 e
example : tests check_56ec4f7d4708_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第五十六条（节选）　各级人民政府和有关部门工作人员参加或者组织上述活动，应当遵守全省政商交往正面清单、负面清单和住宿、交通、就餐等公务管理有关规定，不得接受馈赠。
同案履行及禁止核对
-/
def check_d525f3e32ae3_56 : Rule :=
  ⟨"各级人民政府和有关部门工作人员参加或者组织上述活动，应当", "遵守全省政商交往正面清单、负面清单和住宿、交通、就餐等公务管理有关规定", "不得", "接受馈赠", .mustNot⟩
theorem rule_d525f3e32ae3_56 (e : Evidence) :
    review check_d525f3e32ae3_56 e = .met ↔ complete check_d525f3e32ae3_56 e :=
  met_iff check_d525f3e32ae3_56 e
example : tests check_d525f3e32ae3_56 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五十一条（节选）　旅行社应当按照导游服务内容全额支付团队旅游的接待和服务费用，不得要求导游垫付接待和服务费用或者向导游收取费用。
同案履行及禁止核对
-/
def check_1d49744e4d96_51 : Rule :=
  ⟨"旅行社应当", "按照导游服务内容全额支付团队旅游的接待和服务费用", "不得", "要求导游垫付接待和服务费用或者向导游收取费用", .mustNot⟩
theorem rule_1d49744e4d96_51 (e : Evidence) :
    review check_1d49744e4d96_51 e = .met ↔ complete check_1d49744e4d96_51 e :=
  met_iff check_1d49744e4d96_51 e
example : tests check_1d49744e4d96_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十四条（节选）　审计报告应当对审计事项、审计结果作出评价，并反馈给被审计单位或者有关人员。
同案两步履行核对
-/
def check_b8a8b0246b34_24 : Rule :=
  ⟨"审计报告应当", "对审计事项、审计结果作出评价", "并", "反馈给被审计单位或者有关人员", .must⟩
theorem rule_b8a8b0246b34_24 (e : Evidence) :
    review check_b8a8b0246b34_24 e = .met ↔ complete check_b8a8b0246b34_24 e :=
  met_iff check_b8a8b0246b34_24 e
example : tests check_b8a8b0246b34_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第三条（节选）　农村公路的发展应当遵循全面规划、科学管理、建管并重的原则，实行政府主导、分级负责、社会参与。
并列行动分别核对
-/
def check_9f51e910a6a9_3 : Rule :=
  ⟨"农村公路的发展应当", "遵循全面规划、科学管理、建管并重的原则", "", "实行政府主导、分级负责、社会参与", .must⟩
theorem rule_9f51e910a6a9_3 (e : Evidence) :
    review check_9f51e910a6a9_3 e = .met ↔ complete check_9f51e910a6a9_3 e :=
  met_iff check_9f51e910a6a9_3 e
example : tests check_9f51e910a6a9_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十一条（节选）　从事农村可再生能源新技术和新产品推广的单位和个人，应当推广技术成熟、经济合理、安全可靠的技术、设备和产品，加强对用户的技术指导。
并列行动分别核对
-/
def check_fbffbd5cd8bd_11 : Rule :=
  ⟨"从事农村可再生能源新技术和新产品推广的单位和个人，应当", "推广技术成熟、经济合理、安全可靠的技术、设备和产品", "", "加强对用户的技术指导", .must⟩
theorem rule_fbffbd5cd8bd_11 (e : Evidence) :
    review check_fbffbd5cd8bd_11 e = .met ↔ complete check_fbffbd5cd8bd_11 e :=
  met_iff check_fbffbd5cd8bd_11 e
example : tests check_fbffbd5cd8bd_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十五条（节选）　县级以上文物和城乡规划主管部门发现具有保护价值，但尚未认定为不可移动文物或者历史建筑的建（构）筑物的，应当先行采取保护措施，并及时依法履行认定程序。
同案两步履行核对
-/
def check_6a7768162515_15 : Rule :=
  ⟨"县级以上文物和城乡规划主管部门发现具有保护价值，但尚未认定为不可移动文物或者历史建筑的建（构）筑物的，应当", "先行采取保护措施", "并", "及时依法履行认定程序", .must⟩
theorem rule_6a7768162515_15 (e : Evidence) :
    review check_6a7768162515_15 e = .met ↔ complete check_6a7768162515_15 e :=
  met_iff check_6a7768162515_15 e
example : tests check_6a7768162515_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第三条（节选）　经营者在市场交易中，应当遵循自愿、平等、公平、诚实信用的原则，遵守公认的商业道德。
并列行动分别核对
-/
def check_edfff2d48ad5_3 : Rule :=
  ⟨"经营者在市场交易中，应当", "遵循自愿、平等、公平、诚实信用的原则", "", "遵守公认的商业道德", .must⟩
theorem rule_edfff2d48ad5_3 (e : Evidence) :
    review check_edfff2d48ad5_3 e = .met ↔ complete check_edfff2d48ad5_3 e :=
  met_iff check_edfff2d48ad5_3 e
example : tests check_edfff2d48ad5_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第十五条（节选）　广场、公园、机场、车站、码头、商场等公共场所经营管理单位应当利用宣传栏、信息橱窗、电子显示屏等设施，开展反家庭暴力宣传教育。
并列行动分别核对
-/
def check_b1f945b5241f_15 : Rule :=
  ⟨"广场、公园、机场、车站、码头、商场等公共场所经营管理单位应当", "利用宣传栏、信息橱窗、电子显示屏等设施", "", "开展反家庭暴力宣传教育", .must⟩
theorem rule_b1f945b5241f_15 (e : Evidence) :
    review check_b1f945b5241f_15 e = .met ↔ complete check_b1f945b5241f_15 e :=
  met_iff check_b1f945b5241f_15 e
example : tests check_b1f945b5241f_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第十九条（节选）　首先接到家庭暴力投诉、反映或者求助的部门、单位，应当按照工作职责做好受理、跟进和转介工作，不得推诿；
同案履行及禁止核对
-/
def check_b1f945b5241f_19 : Rule :=
  ⟨"首先接到家庭暴力投诉、反映或者求助的部门、单位，应当", "按照工作职责做好受理、跟进和转介工作", "不得", "推诿", .mustNot⟩
theorem rule_b1f945b5241f_19 (e : Evidence) :
    review check_b1f945b5241f_19 e = .met ↔ complete check_b1f945b5241f_19 e :=
  met_iff check_b1f945b5241f_19 e
example : tests check_b1f945b5241f_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十四条（节选）　村（居）民委员会及社区应当利用辖区文化活动室、图书室、农家书屋、农村大喇叭等公共文化服务设施，开展以睦邻友善、尊老爱幼、移风易俗、健康生活、家庭美德、反对邪教、破除封建迷信等为内容的哲学社会科学普及活动。
并列行动分别核对
-/
def check_0f36afe8b8b3_24 : Rule :=
  ⟨"村（居）民委员会及社区应当", "利用辖区文化活动室、图书室、农家书屋、农村大喇叭等公共文化服务设施", "", "开展以睦邻友善、尊老爱幼、移风易俗、健康生活、家庭美德、反对邪教、破除封建迷信等为内容的哲学社会科学普及活动", .must⟩
theorem rule_0f36afe8b8b3_24 (e : Evidence) :
    review check_0f36afe8b8b3_24 e = .met ↔ complete check_0f36afe8b8b3_24 e :=
  met_iff check_0f36afe8b8b3_24 e
example : tests check_0f36afe8b8b3_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十八条（节选）　广场、公园、机场、车站、码头、商场、风景名胜区等公共场所经营管理单位应当利用宣传栏、信息橱窗、电子显示屏等设施，开展哲学社会科学普及活动。
并列行动分别核对
-/
def check_0f36afe8b8b3_28 : Rule :=
  ⟨"广场、公园、机场、车站、码头、商场、风景名胜区等公共场所经营管理单位应当", "利用宣传栏、信息橱窗、电子显示屏等设施", "", "开展哲学社会科学普及活动", .must⟩
theorem rule_0f36afe8b8b3_28 (e : Evidence) :
    review check_0f36afe8b8b3_28 e = .met ↔ complete check_0f36afe8b8b3_28 e :=
  met_iff check_0f36afe8b8b3_28 e
example : tests check_0f36afe8b8b3_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十八条（节选）　道路维修、供排水工程、园林植物修剪、供电线路维护等产生的废弃物，施工单位应当及时清理，不得乱堆乱放。
同案履行及禁止核对
-/
def check_0de4efdd2590_38 : Rule :=
  ⟨"道路维修、供排水工程、园林植物修剪、供电线路维护等产生的废弃物，施工单位应当", "及时清理", "不得", "乱堆乱放", .mustNot⟩
theorem rule_0de4efdd2590_38 (e : Evidence) :
    review check_0de4efdd2590_38 e = .met ↔ complete check_0de4efdd2590_38 e :=
  met_iff check_0de4efdd2590_38 e
example : tests check_0de4efdd2590_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第七条（节选）　市、县燃气发展规划应当将燃气设施工程建设、规模、管网铺设范围等具体事项作为重点内容，并分别纳入城市总体规划和镇总体规划。
同案两步履行核对
-/
def check_0a5e361c8c30_7 : Rule :=
  ⟨"市、县燃气发展规划应当", "将燃气设施工程建设、规模、管网铺设范围等具体事项作为重点内容", "并", "分别纳入城市总体规划和镇总体规划", .must⟩
theorem rule_0a5e361c8c30_7 (e : Evidence) :
    review check_0a5e361c8c30_7 e = .met ↔ complete check_0a5e361c8c30_7 e :=
  met_iff check_0a5e361c8c30_7 e
example : tests check_0a5e361c8c30_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十四条（节选）　燃气用户应当遵守安全用气规则，不得危害公共安全。
同案履行及禁止核对
-/
def check_0a5e361c8c30_34 : Rule :=
  ⟨"燃气用户应当", "遵守安全用气规则", "不得", "危害公共安全", .mustNot⟩
theorem rule_0a5e361c8c30_34 (e : Evidence) :
    review check_0a5e361c8c30_34 e = .met ↔ complete check_0a5e361c8c30_34 e :=
  met_iff check_0a5e361c8c30_34 e
example : tests check_0a5e361c8c30_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第七十条（节选）　按照本条例规定实施行政处罚的部门应当制定行政处罚裁量标准，并在本条例施行之日起六个月内报本级人民代表大会常务委员会备案。
同案两步履行核对
-/
def check_97badc8bd6e7_70 : Rule :=
  ⟨"按照本条例规定实施行政处罚的部门应当", "制定行政处罚裁量标准", "并", "在本条例施行之日起六个月内报本级人民代表大会常务委员会备案", .must⟩
theorem rule_97badc8bd6e7_70 (e : Evidence) :
    review check_97badc8bd6e7_70 e = .met ↔ complete check_97badc8bd6e7_70 e :=
  met_iff check_97badc8bd6e7_70 e
example : tests check_97badc8bd6e7_70 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十六条（节选）　企业和奶站应当按照合同约定支付奶资，不得拖欠、克扣、挪用或者占用。
同案履行及禁止核对
-/
def check_0256bb63654b_36 : Rule :=
  ⟨"企业和奶站应当", "按照合同约定支付奶资", "不得", "拖欠、克扣、挪用或者占用", .mustNot⟩
theorem rule_0256bb63654b_36 (e : Evidence) :
    review check_0256bb63654b_36 e = .met ↔ complete check_0256bb63654b_36 e :=
  met_iff check_0256bb63654b_36 e
example : tests check_0256bb63654b_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十三条（节选）　防洪工程建设，应当履行建设程序，依法实行项目法人负责制、招标投标制、工程质量监理制和合同管理制。
并列行动分别核对
-/
def check_d2e42380659c_13 : Rule :=
  ⟨"防洪工程建设，应当", "履行建设程序", "", "依法实行项目法人负责制、招标投标制、工程质量监理制和合同管理制", .must⟩
theorem rule_d2e42380659c_13 (e : Evidence) :
    review check_d2e42380659c_13 e = .met ↔ complete check_d2e42380659c_13 e :=
  met_iff check_d2e42380659c_13 e
example : tests check_d2e42380659c_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二十一条（节选）　发包和承包双方应当执行国家和省规定的勘察、设计取费标准，不得擅自提高或者降低；
同案履行及禁止核对
-/
def check_c2c080fa5a85_21 : Rule :=
  ⟨"发包和承包双方应当", "执行国家和省规定的勘察、设计取费标准", "不得", "擅自提高或者降低", .mustNot⟩
theorem rule_c2c080fa5a85_21 (e : Evidence) :
    review check_c2c080fa5a85_21 e = .met ↔ complete check_c2c080fa5a85_21 e :=
  met_iff check_c2c080fa5a85_21 e
example : tests check_c2c080fa5a85_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十七条（节选）　志愿服务组织应当通过现场走访、电话或者网络询问等方式核实有关信息，并及时予以答复。
同案两步履行核对
-/
def check_73d48fc7b4ed_27 : Rule :=
  ⟨"志愿服务组织应当", "通过现场走访、电话或者网络询问等方式核实有关信息", "并", "及时予以答复", .must⟩
theorem rule_73d48fc7b4ed_27 (e : Evidence) :
    review check_73d48fc7b4ed_27 e = .met ↔ complete check_73d48fc7b4ed_27 e :=
  met_iff check_73d48fc7b4ed_27 e
example : tests check_73d48fc7b4ed_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十五条（节选）　父母或者其他监护人应当尊重未成年人的人格尊严，保护未成年人的隐私权。
并列行动分别核对
-/
def check_8e306630cda0_15 : Rule :=
  ⟨"父母或者其他监护人应当", "尊重未成年人的人格尊严", "", "保护未成年人的隐私权", .must⟩
theorem rule_8e306630cda0_15 (e : Evidence) :
    review check_8e306630cda0_15 e = .met ↔ complete check_8e306630cda0_15 e :=
  met_iff check_8e306630cda0_15 e
example : tests check_8e306630cda0_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第二十二条（节选）　学校、教师和其他教育工作者应当保护未成年学生的隐私权，不得擅自披露和使用其个人信息。
同案履行及禁止核对
-/
def check_8e306630cda0_22 : Rule :=
  ⟨"学校、教师和其他教育工作者应当", "保护未成年学生的隐私权", "不得", "擅自披露和使用其个人信息", .mustNot⟩
theorem rule_8e306630cda0_22 (e : Evidence) :
    review check_8e306630cda0_22 e = .met ↔ complete check_8e306630cda0_22 e :=
  met_iff check_8e306630cda0_22 e
example : tests check_8e306630cda0_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十八条（节选）　大型企业向中小民营经济组织采购货物、工程、服务等，应当合理约定付款期限并及时支付账款，不得以收到第三方付款作为向中小民营经济组织支付账款的条件。
同案履行及禁止核对
-/
def check_ed5cd00fb3b2_58 : Rule :=
  ⟨"大型企业向中小民营经济组织采购货物、工程、服务等，应当", "合理约定付款期限并及时支付账款", "不得", "以收到第三方付款作为向中小民营经济组织支付账款的条件", .mustNot⟩
theorem rule_ed5cd00fb3b2_58 (e : Evidence) :
    review check_ed5cd00fb3b2_58 e = .met ↔ complete check_ed5cd00fb3b2_58 e :=
  met_iff check_ed5cd00fb3b2_58 e
example : tests check_ed5cd00fb3b2_58 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第四十二条（节选）　从事水土保持监测、方案编制、技术评估的机构，应当遵守国家有关技术标准、规范和规程，不得伪造数据或者提供虚假报告。
同案履行及禁止核对
-/
def check_6a7349b3b443_42 : Rule :=
  ⟨"从事水土保持监测、方案编制、技术评估的机构，应当", "遵守国家有关技术标准、规范和规程", "不得", "伪造数据或者提供虚假报告", .mustNot⟩
theorem rule_6a7349b3b443_42 (e : Evidence) :
    review check_6a7349b3b443_42 e = .met ↔ complete check_6a7349b3b443_42 e :=
  met_iff check_6a7349b3b443_42 e
example : tests check_6a7349b3b443_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第九条（节选）　新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，并符合国家、省、市（地）有关生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的要求。
同案两步履行核对
-/
def check_2c25f6946a96_9 : Rule :=
  ⟨"新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当", "依法进行生态环境影响评价", "并", "符合国家、省、市（地）有关生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的要求", .must⟩
theorem rule_2c25f6946a96_9 (e : Evidence) :
    review check_2c25f6946a96_9 e = .met ↔ complete check_2c25f6946a96_9 e :=
  met_iff check_2c25f6946a96_9 e
example : tests check_2c25f6946a96_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十七条（节选）　排放水污染物的企业事业单位，应当建立并实施水污染防治责任制度，明确负责人和相关人员的责任。
并列行动分别核对
-/
def check_2c25f6946a96_17 : Rule :=
  ⟨"排放水污染物的企业事业单位，应当", "建立并实施水污染防治责任制度", "", "明确负责人和相关人员的责任", .must⟩
theorem rule_2c25f6946a96_17 (e : Evidence) :
    review check_2c25f6946a96_17 e = .met ↔ complete check_2c25f6946a96_17 e :=
  met_iff check_2c25f6946a96_17 e
example : tests check_2c25f6946a96_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十九条（节选）　含有融雪剂的冰雪，应当单独堆放，并运送到当地人民政府指定的场所集中处理。
同案两步履行核对
-/
def check_2c25f6946a96_19 : Rule :=
  ⟨"含有融雪剂的冰雪，应当", "单独堆放", "并", "运送到当地人民政府指定的场所集中处理", .must⟩
theorem rule_2c25f6946a96_19 (e : Evidence) :
    review check_2c25f6946a96_19 e = .met ↔ complete check_2c25f6946a96_19 e :=
  met_iff check_2c25f6946a96_19 e
example : tests check_2c25f6946a96_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十六条（节选）　商品房销售者应当将销售商品房所需的法定证明材料、建筑结构、面积构成等事项主动向消费者作出真实的介绍和说明，并就消费者的询问作出真实的答复或者出示书面文件。
同案两步履行核对
-/
def check_5f56872ff003_36 : Rule :=
  ⟨"商品房销售者应当", "将销售商品房所需的法定证明材料、建筑结构、面积构成等事项主动向消费者作出真实的介绍和说明", "并", "就消费者的询问作出真实的答复或者出示书面文件", .must⟩
theorem rule_5f56872ff003_36 (e : Evidence) :
    review check_5f56872ff003_36 e = .met ↔ complete check_5f56872ff003_36 e :=
  met_iff check_5f56872ff003_36 e
example : tests check_5f56872ff003_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第三十四条（节选）　后于电力设施建设的其他建设工程，与相邻电力设施的距离必须符合相关规范的要求，不得危及电力设施的安全。
同案履行及禁止核对
-/
def check_6609f2a8cf6b_34 : Rule :=
  ⟨"后于电力设施建设的其他建设工程，与相邻电力设施的距离必须", "符合相关规范的要求", "不得", "危及电力设施的安全", .mustNot⟩
theorem rule_6609f2a8cf6b_34 (e : Evidence) :
    review check_6609f2a8cf6b_34 e = .met ↔ complete check_6609f2a8cf6b_34 e :=
  met_iff check_6609f2a8cf6b_34 e
example : tests check_6609f2a8cf6b_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第三十六条（节选）　县级以上农业农村主管部门在监督检查中发现畜禽定点屠宰厂（场）不再具备本条例规定条件的，应当责令停业整顿，并限期整改；
同案两步履行核对
-/
def check_3ad135230c5a_36 : Rule :=
  ⟨"县级以上农业农村主管部门在监督检查中发现畜禽定点屠宰厂（场）不再具备本条例规定条件的，应当", "责令停业整顿", "并", "限期整改", .must⟩
theorem rule_3ad135230c5a_36 (e : Evidence) :
    review check_3ad135230c5a_36 e = .met ↔ complete check_3ad135230c5a_36 e :=
  met_iff check_3ad135230c5a_36 e
example : tests check_3ad135230c5a_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第三十四条（节选）　大型文艺晚会、大型体育赛事等重大文体活动主办方应当遵守官方标志、特殊标志保护等有关规定，完善知识产权授权合作和风险管控机制。
并列行动分别核对
-/
def check_7035628d2f11_34 : Rule :=
  ⟨"大型文艺晚会、大型体育赛事等重大文体活动主办方应当", "遵守官方标志、特殊标志保护等有关规定", "", "完善知识产权授权合作和风险管控机制", .must⟩
theorem rule_7035628d2f11_34 (e : Evidence) :
    review check_7035628d2f11_34 e = .met ↔ complete check_7035628d2f11_34 e :=
  met_iff check_7035628d2f11_34 e
example : tests check_7035628d2f11_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十三条（节选）　勘查、开采矿产资源造成环境污染、资源破坏或者引发地质灾害的，探矿权人、采矿权人应当采取必要的措施进行恢复治理，并及时向当地地质矿产主管部门报告。
同案两步履行核对
-/
def check_0ec45ceee83f_43 : Rule :=
  ⟨"勘查、开采矿产资源造成环境污染、资源破坏或者引发地质灾害的，探矿权人、采矿权人应当", "采取必要的措施进行恢复治理", "并", "及时向当地地质矿产主管部门报告", .must⟩
theorem rule_0ec45ceee83f_43 (e : Evidence) :
    review check_0ec45ceee83f_43 e = .met ↔ complete check_0ec45ceee83f_43 e :=
  met_iff check_0ec45ceee83f_43 e
example : tests check_0ec45ceee83f_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第三十条（节选）　民族宗教工作部门应当宣传国家民族宗教方面的法律、法规和政策，依法管理民族宗教事务；
并列行动分别核对
-/
def check_ee201675896d_30 : Rule :=
  ⟨"民族宗教工作部门应当", "宣传国家民族宗教方面的法律、法规和政策", "", "依法管理民族宗教事务", .must⟩
theorem rule_ee201675896d_30 (e : Evidence) :
    review check_ee201675896d_30 e = .met ↔ complete check_ee201675896d_30 e :=
  met_iff check_ee201675896d_30 e
example : tests check_ee201675896d_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第六条（节选）　可开发通航和已通航的河流、湖泊均应当编制航道发展规划，并按照国家规定权限报经批准后实施。
同案两步履行核对
-/
def check_05babb19b552_6 : Rule :=
  ⟨"可开发通航和已通航的河流、湖泊均应当", "编制航道发展规划", "并", "按照国家规定权限报经批准后实施", .must⟩
theorem rule_05babb19b552_6 (e : Evidence) :
    review check_05babb19b552_6 e = .met ↔ complete check_05babb19b552_6 e :=
  met_iff check_05babb19b552_6 e
example : tests check_05babb19b552_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第十二条（节选）　利用取水工程或者设施直接从江河、湖泊或者地下取用水资源的单位和个人，除《取水许可和水资源费征收管理条例》第四条规定的情形外，应当申请办理取水许可证，并缴纳水资源费。
同案两步履行核对
-/
def check_98188cfec13d_12 : Rule :=
  ⟨"利用取水工程或者设施直接从江河、湖泊或者地下取用水资源的单位和个人，除《取水许可和水资源费征收管理条例》第四条规定的情形外，应当", "申请办理取水许可证", "并", "缴纳水资源费", .must⟩
theorem rule_98188cfec13d_12 (e : Evidence) :
    review check_98188cfec13d_12 e = .met ↔ complete check_98188cfec13d_12 e :=
  met_iff check_98188cfec13d_12 e
example : tests check_98188cfec13d_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第二十四条（节选）　尾水应当重复利用，不得直接排放。
同案履行及禁止核对
-/
def check_98188cfec13d_24 : Rule :=
  ⟨"尾水应当", "重复利用", "不得", "直接排放", .mustNot⟩
theorem rule_98188cfec13d_24 (e : Evidence) :
    review check_98188cfec13d_24 e = .met ↔ complete check_98188cfec13d_24 e :=
  met_iff check_98188cfec13d_24 e
example : tests check_98188cfec13d_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第二十条（节选）　机动车驾驶培训学校和培训班应当严格按照国家有关规定和教学大纲进行驾驶培训，不得缩短培训时间或者减少培训内容。
同案履行及禁止核对
-/
def check_d3f68cd1e21b_20 : Rule :=
  ⟨"机动车驾驶培训学校和培训班应当", "严格按照国家有关规定和教学大纲进行驾驶培训", "不得", "缩短培训时间或者减少培训内容", .mustNot⟩
theorem rule_d3f68cd1e21b_20 (e : Evidence) :
    review check_d3f68cd1e21b_20 e = .met ↔ complete check_d3f68cd1e21b_20 e :=
  met_iff check_d3f68cd1e21b_20 e
example : tests check_d3f68cd1e21b_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百一十八条（节选）　交通堵塞时，交通警察应当以指挥疏导交通和纠正交通违法行为为主，不得因处罚交通违法行为而影响交通疏导。
同案履行及禁止核对
-/
def check_d3f68cd1e21b_118 : Rule :=
  ⟨"交通堵塞时，交通警察应当", "以指挥疏导交通和纠正交通违法行为为主", "不得", "因处罚交通违法行为而影响交通疏导", .mustNot⟩
theorem rule_d3f68cd1e21b_118 (e : Evidence) :
    review check_d3f68cd1e21b_118 e = .met ↔ complete check_d3f68cd1e21b_118 e :=
  met_iff check_d3f68cd1e21b_118 e
example : tests check_d3f68cd1e21b_118 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第五十条（节选）　机动车驾驶员培训机构的教练员应当使用教练车辆从事驾驶培训，不得向学员索要或者变相索要、收取财物。
同案履行及禁止核对
-/
def check_12453068b92d_50 : Rule :=
  ⟨"机动车驾驶员培训机构的教练员应当", "使用教练车辆从事驾驶培训", "不得", "向学员索要或者变相索要、收取财物", .mustNot⟩
theorem rule_12453068b92d_50 (e : Evidence) :
    review check_12453068b92d_50 e = .met ↔ complete check_12453068b92d_50 e :=
  met_iff check_12453068b92d_50 e
example : tests check_12453068b92d_50 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十五条（节选）　经营快递业务的企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收。
同案两步履行核对
-/
def check_1189bf0ba1b8_35 : Rule :=
  ⟨"经营快递业务的企业应当", "将快件投递到约定的收件地址、收件人或者收件人指定的代收人", "并", "告知收件人或者代收人当面验收", .must⟩
theorem rule_1189bf0ba1b8_35 (e : Evidence) :
    review check_1189bf0ba1b8_35 e = .met ↔ complete check_1189bf0ba1b8_35 e :=
  met_iff check_1189bf0ba1b8_35 e
example : tests check_1189bf0ba1b8_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二十五条（节选）　在不适合人居和开展生产经营活动的沙化土地范围内，当地人民政府应当依据有关规定进行生态移民，并进行全面治理或者封禁保护。
同案两步履行核对
-/
def check_f772b2d3d01d_25 : Rule :=
  ⟨"在不适合人居和开展生产经营活动的沙化土地范围内，当地人民政府应当", "依据有关规定进行生态移民", "并", "进行全面治理或者封禁保护", .must⟩
theorem rule_f772b2d3d01d_25 (e : Evidence) :
    review check_f772b2d3d01d_25 e = .met ↔ complete check_f772b2d3d01d_25 e :=
  met_iff check_f772b2d3d01d_25 e
example : tests check_f772b2d3d01d_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十五条（节选）　当高速公路路面存有积雪或者积冰，影响高速公路运行安全，尚未达到关闭程度时，高速公路管理机构和高速公路经营企业应当对过往车辆进行提示，并及时清理冰雪或者采取防滑措施。
同案两步履行核对
-/
def check_41a05fc83c29_15 : Rule :=
  ⟨"当高速公路路面存有积雪或者积冰，影响高速公路运行安全，尚未达到关闭程度时，高速公路管理机构和高速公路经营企业应当", "对过往车辆进行提示", "并", "及时清理冰雪或者采取防滑措施", .must⟩
theorem rule_41a05fc83c29_15 (e : Evidence) :
    review check_41a05fc83c29_15 e = .met ↔ complete check_41a05fc83c29_15 e :=
  met_iff check_41a05fc83c29_15 e
example : tests check_41a05fc83c29_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
