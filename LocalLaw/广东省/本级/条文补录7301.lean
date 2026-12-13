import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三条（节选）　本条例所称集体协商，是指职工方与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项进行平等协商的行为。
定义的属类与限定语核对
-/
def check_bc12a371715c_3 : Rule :=
  ⟨"集体协商", "职工方与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项进行平等协商", "行为", []⟩
theorem rule_bc12a371715c_3 (e : Evidence) :
    review check_bc12a371715c_3 e = .matched ↔ fits check_bc12a371715c_3 e :=
  matched_iff check_bc12a371715c_3 e
example : tests check_bc12a371715c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第二条（节选）　本条例所称厂务公开，是指企业依照本条例规定，向本企业职工公开企业的重大决策、企业生产经营管理的重大事项、涉及职工切身利益和企业廉政建设的事项，接受职工监督的民主管理制度。
定义的属类与限定语核对
-/
def check_49e727816ee5_2 : Rule :=
  ⟨"厂务公开", "企业依照本条例规定，向本企业职工公开企业的重大决策、企业生产经营管理的重大事项、涉及职工切身利益和企业廉政建设的事项，接受职工监督", "民主管理制度", []⟩
theorem rule_49e727816ee5_2 (e : Evidence) :
    review check_49e727816ee5_2 e = .matched ↔ fits check_49e727816ee5_2 e :=
  matched_iff check_49e727816ee5_2 e
example : tests check_49e727816ee5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第三十二条（节选）　本条例所称进口货物、物品的合法来源证明，是指合法有效的进口手续，境内的进货发票或者依法拍卖成交确认书，或者其他可以证明进口货物、物品来源合法的材料。
定义的属类与限定语核对
-/
def check_88046a98248f_32 : Rule :=
  ⟨"进口货物、物品的合法来源证明", "合法有效的进口手续，境内的进货发票或者依法拍卖成交确认书，或者其他可以证明进口货物、物品来源合法", "材料", []⟩
theorem rule_88046a98248f_32 (e : Evidence) :
    review check_88046a98248f_32 e = .matched ↔ fits check_88046a98248f_32 e :=
  matched_iff check_88046a98248f_32 e
example : tests check_88046a98248f_32 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第三条（节选）　本条例所称规范性文件，是指在本行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织的权利、义务，具有普遍约束力、在一定时期内可以反复适用的文件。
定义的属类与限定语核对
-/
def check_b392c501fc4c_3 : Rule :=
  ⟨"规范性文件", "在本行政区域内有关国家机关依照法定权限和程序制定并公开发布，涉及公民、法人和其他组织的权利、义务，具有普遍约束力、在一定时期内可以反复适用", "文件", []⟩
theorem rule_b392c501fc4c_3 (e : Evidence) :
    review check_b392c501fc4c_3 e = .matched ↔ fits check_b392c501fc4c_3 e :=
  matched_iff check_b392c501fc4c_3 e
example : tests check_b392c501fc4c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二条（节选）　本条例所称预售商品房，是指依法成立的房地产开发经营企业依法将其开发的商品房在竣工验收前出售，由预购人按合同约定支付购房款，预售人按合同约定交付商品房的行为。
定义的属类与限定语核对
-/
def check_104061040fa4_2 : Rule :=
  ⟨"预售商品房", "依法成立的房地产开发经营企业依法将其开发的商品房在竣工验收前出售，由预购人按合同约定支付购房款，预售人按合同约定交付商品房", "行为", []⟩
theorem rule_104061040fa4_2 (e : Evidence) :
    review check_104061040fa4_2 e = .matched ↔ fits check_104061040fa4_2 e :=
  matched_iff check_104061040fa4_2 e
example : tests check_104061040fa4_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十八条（节选）　本办法所称区域性人民调解委员会，是指依照《中华人民共和国人民调解法》和本办法规定，在流动人口聚居区、行政接边地区、风景旅游区、中央商贸区、大型集贸市场、城市综合体、大型住宅小区等特定区域设立的人民调解组织。
定义的属类与限定语核对
-/
def check_7bba3c8420ee_58 : Rule :=
  ⟨"区域性人民调解委员会", "依照《中华人民共和国人民调解法》和本办法规定，在流动人口聚居区、行政接边地区、风景旅游区、中央商贸区、大型集贸市场、城市综合体、大型住宅小区等特定区域设立", "人民调解组织", []⟩
theorem rule_7bba3c8420ee_58 (e : Evidence) :
    review check_7bba3c8420ee_58 e = .matched ↔ fits check_7bba3c8420ee_58 e :=
  matched_iff check_7bba3c8420ee_58 e
example : tests check_7bba3c8420ee_58 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第四十九条（节选）　本办法所称定价成本监审，是指制定政府指导价、政府定价过程中，政府价格主管部门在调查、核算、审核经营者成本基础上，核定定价成本的行为。
定义的属类与限定语核对
-/
def check_a286ee24b324_49 : Rule :=
  ⟨"定价成本监审", "制定政府指导价、政府定价过程中，政府价格主管部门在调查、核算、审核经营者成本基础上，核定定价成本", "行为", []⟩
theorem rule_a286ee24b324_49 (e : Evidence) :
    review check_a286ee24b324_49 e = .matched ↔ fits check_a286ee24b324_49 e :=
  matched_iff check_a286ee24b324_49 e
example : tests check_a286ee24b324_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十七条（节选）　本条例所称珠江三角洲地区，是指广州市、深圳市、珠海市、佛山市、江门市、东莞市、中山市、惠州市和肇庆市的行政区域。
定义的属类与限定语核对
-/
def check_7ac62ae1d96d_37 : Rule :=
  ⟨"珠江三角洲地区", "广州市、深圳市、珠海市、佛山市、江门市、东莞市、中山市、惠州市和肇庆市", "行政区域", []⟩
theorem rule_7ac62ae1d96d_37 (e : Evidence) :
    review check_7ac62ae1d96d_37 e = .matched ↔ fits check_7ac62ae1d96d_37 e :=
  matched_iff check_7ac62ae1d96d_37 e
example : tests check_7ac62ae1d96d_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第六十四条（节选）　本条例所称旅游业，是指从事组织、招徕、接待旅游者，为旅游者提供交通、游览、住宿、餐饮、购物、娱乐、休闲、信息等服务的行业。
定义的属类与限定语核对
-/
def check_42272f657f0e_64 : Rule :=
  ⟨"旅游业", "从事组织、招徕、接待旅游者，为旅游者提供交通、游览、住宿、餐饮、购物、娱乐、休闲、信息等服务", "行业", []⟩
theorem rule_42272f657f0e_64 (e : Evidence) :
    review check_42272f657f0e_64 e = .matched ↔ fits check_42272f657f0e_64 e :=
  matched_iff check_42272f657f0e_64 e
example : tests check_42272f657f0e_64 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第二条（节选）　本条例所称林长制，是指各级林长领导、组织、协调责任区域内的森林、林木、林地、湿地、草地、自然保护地、野生动植物等林业资源及其生态系统保护发展工作的制度。
定义的属类与限定语核对
-/
def check_bbca3833c592_2 : Rule :=
  ⟨"林长制", "各级林长领导、组织、协调责任区域内的森林、林木、林地、湿地、草地、自然保护地、野生动植物等林业资源及其生态系统保护发展工作", "制度", []⟩
theorem rule_bbca3833c592_2 (e : Evidence) :
    review check_bbca3833c592_2 e = .matched ↔ fits check_bbca3833c592_2 e :=
  matched_iff check_bbca3833c592_2 e
example : tests check_bbca3833c592_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十九条（节选）　本条例所称的标准化技术委员会是指从事专门领域标准起草和技术审查等标准化工作的技术性非法人组织。
定义的属类与限定语核对
-/
def check_847b7b9ab5dc_49 : Rule :=
  ⟨"标准化技术委员会", "从事专门领域标准起草和技术审查等标准化工作", "技术性非法人组织", []⟩
theorem rule_847b7b9ab5dc_49 (e : Evidence) :
    review check_847b7b9ab5dc_49 e = .matched ↔ fits check_847b7b9ab5dc_49 e :=
  matched_iff check_847b7b9ab5dc_49 e
example : tests check_847b7b9ab5dc_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第四十六条（节选）　本条例所称岸线，是指临水控制线和外缘边界线之间的带状区域。
定义的属类与限定语核对
-/
def check_0a4d2fb00dff_46 : Rule :=
  ⟨"岸线", "临水控制线和外缘边界线之间", "带状区域", []⟩
theorem rule_0a4d2fb00dff_46 (e : Evidence) :
    review check_0a4d2fb00dff_46 e = .matched ↔ fits check_0a4d2fb00dff_46 e :=
  matched_iff check_0a4d2fb00dff_46 e
example : tests check_0a4d2fb00dff_46 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第六十一条（节选）　本条例所称法律援助人员，是指接受法律援助机构指派或者安排，依法为经济困难公民和符合法定条件的其他当事人提供法律援助服务的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构中具有律师资格或者法律职业资格的工作人员。
定义的属类与限定语核对
-/
def check_722b769ff7dd_61 : Rule :=
  ⟨"法律援助人员", "接受法律援助机构指派或者安排，依法为经济困难公民和符合法定条件的其他当事人提供法律援助服务的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构中具有律师资格或者法律职业资格", "工作人员", []⟩
theorem rule_722b769ff7dd_61 (e : Evidence) :
    review check_722b769ff7dd_61 e = .matched ↔ fits check_722b769ff7dd_61 e :=
  matched_iff check_722b769ff7dd_61 e
example : tests check_722b769ff7dd_61 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三条（节选）　本条例所称股份合作企业是指企业全部资本划分为等额股份，主要由职工股份构成，职工股东共同劳动，民主管理，共享利益，共担风险，依法设立的法人经济组织。
定义的属类与限定语核对
-/
def check_6cddcc966663_3 : Rule :=
  ⟨"股份合作企业", "企业全部资本划分为等额股份，主要由职工股份构成，职工股东共同劳动，民主管理，共享利益，共担风险，依法设立", "法人经济组织", []⟩
theorem rule_6cddcc966663_3 (e : Evidence) :
    review check_6cddcc966663_3 e = .matched ↔ fits check_6cddcc966663_3 e :=
  matched_iff check_6cddcc966663_3 e
example : tests check_6cddcc966663_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三条（节选）　本条例所称的行业协会是指从事相同性质经济活动的经济组织，为维护共同的合法经济利益而自愿组织的非营利性社会团体。
定义的属类与限定语核对
-/
def check_1ed78d4841c5_3 : Rule :=
  ⟨"行业协会", "从事相同性质经济活动的经济组织，为维护共同的合法经济利益而自愿组织", "非营利性社会团体", []⟩
theorem rule_1ed78d4841c5_3 (e : Evidence) :
    review check_1ed78d4841c5_3 e = .matched ↔ fits check_1ed78d4841c5_3 e :=
  matched_iff check_1ed78d4841c5_3 e
example : tests check_1ed78d4841c5_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二条（节选）　本条例所称行政执法责任制，是指依法确认行政执法主体资格、明确行政执法职责、实施行政执法评议考核和落实行政执法责任等规范、监督行政执法活动的制度。
定义的属类与限定语核对
-/
def check_42a641fe546f_2 : Rule :=
  ⟨"行政执法责任制", "依法确认行政执法主体资格、明确行政执法职责、实施行政执法评议考核和落实行政执法责任等规范、监督行政执法活动", "制度", []⟩
theorem rule_42a641fe546f_2 (e : Evidence) :
    review check_42a641fe546f_2 e = .matched ↔ fits check_42a641fe546f_2 e :=
  matched_iff check_42a641fe546f_2 e
example : tests check_42a641fe546f_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第五十二条（节选）　本条例所称铁路监督管理机构，是指国务院铁路行业监督管理部门设立的负责本省行政区域内铁路监督管理工作的地区铁路监督管理机构。
定义的属类与限定语核对
-/
def check_e0da50bc38ba_52 : Rule :=
  ⟨"铁路监督管理机构", "国务院铁路行业监督管理部门设立的负责本省行政区域内铁路监督管理工作", "地区铁路监督管理机构", []⟩
theorem rule_e0da50bc38ba_52 (e : Evidence) :
    review check_e0da50bc38ba_52 e = .matched ↔ fits check_e0da50bc38ba_52 e :=
  matched_iff check_e0da50bc38ba_52 e
example : tests check_e0da50bc38ba_52 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
