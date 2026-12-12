import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十四条（节选）　县级以上地方人民政府、有关行政部门和行业组织，对在继续教育工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0330694142d5_14 : Rule :=
  ⟨"县级以上地方人民政府、有关行政部门和行业组织，对", "在继续教育工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_0330694142d5_14 (e : Evidence) :
    review check_0330694142d5_14 e = .both ↔ ready check_0330694142d5_14 e :=
  ready_iff check_0330694142d5_14 e
example : tests check_0330694142d5_14 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第四条（节选）　鼓励推行科学的质量管理方法，采用先进的科学技术，鼓励企业产品质量达到并超过行业标准、国家标准和国际标准，对产品质量管理先进和产品质量达到先进水平、成绩显著的单位和个人，由省人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_cbb4cd943c9c_4 : Rule :=
  ⟨"鼓励推行科学的质量管理方法，采用先进的科学技术，鼓励企业产品质量达到并超过行业标准、国家标准和国际标准，对", "产品质量管理先进和产品质量达到先进水平、成绩显著的", true, true, "，由省人民政府给予", .listed⟩
theorem rule_cbb4cd943c9c_4 (e : Evidence) :
    review check_cbb4cd943c9c_4 e = .listed ↔ ready check_cbb4cd943c9c_4 e :=
  ready_iff check_cbb4cd943c9c_4 e
example : tests check_cbb4cd943c9c_4 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十八条（节选）　对人民调解工作成绩显著的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_93e482a949c5_38 : Rule :=
  ⟨"对", "人民调解工作成绩显著的", true, true, "给予", .combined⟩
theorem rule_93e482a949c5_38 (e : Evidence) :
    review check_93e482a949c5_38 e = .combined ↔ ready check_93e482a949c5_38 e :=
  ready_iff check_93e482a949c5_38 e
example : tests check_93e482a949c5_38 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第七条（节选）　县级以上地方各级人民政府及有关部门对在全民健身工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b9927828a38e_7 : Rule :=
  ⟨"县级以上地方各级人民政府及有关部门对", "在全民健身工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_b9927828a38e_7 (e : Evidence) :
    review check_b9927828a38e_7 e = .both ↔ ready check_b9927828a38e_7 e :=
  ready_iff check_b9927828a38e_7 e
example : tests check_b9927828a38e_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十二条（节选）　县级以上地方人民政府对在农村公路工作中做出突出贡献的单位和个人，按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a98e25c936a4_12 : Rule :=
  ⟨"县级以上地方人民政府对", "在农村公路工作中做出突出贡献的", true, true, "，按照国家和省有关规定予以", .listed⟩
theorem rule_a98e25c936a4_12 (e : Evidence) :
    review check_a98e25c936a4_12 e = .listed ↔ ready check_a98e25c936a4_12 e :=
  ready_iff check_a98e25c936a4_12 e
example : tests check_a98e25c936a4_12 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第六条（节选）　对在农村机电提灌的建设、管理、保护和抗旱救灾等方面作出显著成绩的单位和个人，由县级以上人民政府给予表彰或奖励。
表彰或奖励适用对象核对
-/
def check_b6471b7a2ca4_6 : Rule :=
  ⟨"对", "在农村机电提灌的建设、管理、保护和抗旱救灾等方面作出显著成绩的", true, true, "，由县级以上人民政府给予", .either⟩
theorem rule_b6471b7a2ca4_6 (e : Evidence) :
    review check_b6471b7a2ca4_6 e = .either ↔ ready check_b6471b7a2ca4_6 e :=
  ready_iff check_b6471b7a2ca4_6 e
example : tests check_b6471b7a2ca4_6 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第八条（节选）　地方各级人民政府对在固体废物污染防治工作以及相关的综合利用活动中做出显著成绩的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_4c3f3d7c25e8_8 : Rule :=
  ⟨"地方各级人民政府对", "在固体废物污染防治工作以及相关的综合利用活动中做出显著成绩的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_4c3f3d7c25e8_8 (e : Evidence) :
    review check_4c3f3d7c25e8_8 e = .listed ↔ ready check_4c3f3d7c25e8_8 e :=
  ready_iff check_4c3f3d7c25e8_8 e
example : tests check_4c3f3d7c25e8_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十三条（节选）　对在地方志工作中做出突出成绩的单位和个人，按照国家规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_aae3b2e48026_23 : Rule :=
  ⟨"对", "在地方志工作中做出突出成绩的", true, true, "，按照国家规定予以", .both⟩
theorem rule_aae3b2e48026_23 (e : Evidence) :
    review check_aae3b2e48026_23 e = .both ↔ ready check_aae3b2e48026_23 e :=
  ready_iff check_aae3b2e48026_23 e
example : tests check_aae3b2e48026_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第八条（节选）　对在地质环境保护、利用和地质灾害防治工作中取得显著成绩的单位和个人，由县级以上人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_875e9e82cd67_8 : Rule :=
  ⟨"对", "在地质环境保护、利用和地质灾害防治工作中取得显著成绩的", true, true, "，由县级以上人民政府给予", .listed⟩
theorem rule_875e9e82cd67_8 (e : Evidence) :
    review check_875e9e82cd67_8 e = .listed ↔ ready check_875e9e82cd67_8 e :=
  ready_iff check_875e9e82cd67_8 e
example : tests check_875e9e82cd67_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第九条（节选）　对在城市园林绿化工作中成绩显著的单位和个人，由人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_69c6da57150c_9 : Rule :=
  ⟨"对", "在城市园林绿化工作中成绩显著的", true, true, "，由人民政府给予", .both⟩
theorem rule_69c6da57150c_9 (e : Evidence) :
    review check_69c6da57150c_9 e = .both ↔ ready check_69c6da57150c_9 e :=
  ready_iff check_69c6da57150c_9 e
example : tests check_69c6da57150c_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第十一条（节选）　对在就业创业促进工作中作出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_d6911ad3f3a7_11 : Rule :=
  ⟨"对", "在就业创业促进工作中作出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_d6911ad3f3a7_11 (e : Evidence) :
    review check_d6911ad3f3a7_11 e = .both ↔ ready check_d6911ad3f3a7_11 e :=
  ready_iff check_d6911ad3f3a7_11 e
example : tests check_d6911ad3f3a7_11 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十七条（节选）　对在技术交易项目实施、促进技术成果商品化、资本化及技术市场监督、服务工作中做出显著成绩的单位和个人，由各级人民政府或者有关部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_fa9f1e9728de_17 : Rule :=
  ⟨"对", "在技术交易项目实施、促进技术成果商品化、资本化及技术市场监督、服务工作中做出显著成绩的", true, true, "，由各级人民政府或者有关部门给予", .listed⟩
theorem rule_fa9f1e9728de_17 (e : Evidence) :
    review check_fa9f1e9728de_17 e = .listed ↔ ready check_fa9f1e9728de_17 e :=
  ready_iff check_fa9f1e9728de_17 e
example : tests check_fa9f1e9728de_17 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第九条（节选）　对在档案收集、整理、保护、利用、信息化建设及其监督管理活动等方面做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_0228fd29d47e_9 : Rule :=
  ⟨"对", "在档案收集、整理、保护、利用、信息化建设及其监督管理活动等方面做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_0228fd29d47e_9 (e : Evidence) :
    review check_0228fd29d47e_9 e = .listed ↔ ready check_0228fd29d47e_9 e :=
  ready_iff check_0228fd29d47e_9 e
example : tests check_0228fd29d47e_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十条（节选）　对在水利工程建设、管理、保护、节约用水、水生态文明建设和推动水利科技进步等工作中取得显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_1ef748246169_10 : Rule :=
  ⟨"对", "在水利工程建设、管理、保护、节约用水、水生态文明建设和推动水利科技进步等工作中取得显著成绩的", true, true, "，按照国家和省有关规定给予", .combined⟩
theorem rule_1ef748246169_10 (e : Evidence) :
    review check_1ef748246169_10 e = .combined ↔ ready check_1ef748246169_10 e :=
  ready_iff check_1ef748246169_10 e
example : tests check_1ef748246169_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第十条（节选）　对在爱国卫生与健康促进工作中做出突出贡献的单位和个人，按照国家、省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8e0aa98900ac_10 : Rule :=
  ⟨"对", "在爱国卫生与健康促进工作中做出突出贡献的", true, true, "，按照国家、省有关规定给予", .listed⟩
theorem rule_8e0aa98900ac_10 (e : Evidence) :
    review check_8e0aa98900ac_10 e = .listed ↔ ready check_8e0aa98900ac_10 e :=
  ready_iff check_8e0aa98900ac_10 e
example : tests check_8e0aa98900ac_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十条（节选）　对保护和改善环境有显著成绩的单位和个人，由地方各级人民政府或者有关部门给予奖励。
奖励适用对象核对
-/
def check_e344322d1fe5_10 : Rule :=
  ⟨"对", "保护和改善环境有显著成绩的", true, true, "，由地方各级人民政府或者有关部门给予", .reward⟩
theorem rule_e344322d1fe5_10 (e : Evidence) :
    review check_e344322d1fe5_10 e = .reward ↔ ready check_e344322d1fe5_10 e :=
  ready_iff check_e344322d1fe5_10 e
example : tests check_e344322d1fe5_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第二十三条（节选）　对在财会监督工作中作出突出贡献的单位和个人，按照国家和省有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5fe52c96f18d_23 : Rule :=
  ⟨"对", "在财会监督工作中作出突出贡献的", true, true, "，按照国家和省有关规定予以", .listed⟩
theorem rule_5fe52c96f18d_23 (e : Evidence) :
    review check_5fe52c96f18d_23 e = .listed ↔ ready check_5fe52c96f18d_23 e :=
  ready_iff check_5fe52c96f18d_23 e
example : tests check_5fe52c96f18d_23 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十一条（节选）　对在阆中古城保护工作中作出突出贡献的单位和个人，按照国家有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_0ee331bcb530_11 : Rule :=
  ⟨"对", "在阆中古城保护工作中作出突出贡献的", true, true, "，按照国家有关规定给予", .either⟩
theorem rule_0ee331bcb530_11 (e : Evidence) :
    review check_0ee331bcb530_11 e = .either ↔ ready check_0ee331bcb530_11 e :=
  ready_iff check_0ee331bcb530_11 e
example : tests check_0ee331bcb530_11 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
