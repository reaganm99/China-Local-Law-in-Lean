import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十六条（节选）　管委会应当坚持统一规划、综合开发、集约节约利用的原则，
并列原则核对
-/
def check_4c678874e1e1_16 : Rule := ⟨.principles, "管委会", "坚持", "统一规划", ["综合开发", "集约节约利用"]⟩
theorem rule_4c678874e1e1_16 (e : Evidence) :
    review check_4c678874e1e1_16 e = .unmet ↔ gap check_4c678874e1e1_16 e :=
  gap_iff check_4c678874e1e1_16 e
example : tests check_4c678874e1e1_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二条（节选）　低空经济发展应当遵循政府引导、市场推动、创新驱动、应用牵引、协调推进、保障安全的原则。
并列原则核对
-/
def check_565ba11932a5_2 : Rule := ⟨.principles, "低空经济发展", "遵循", "政府引导", ["市场推动", "创新驱动", "应用牵引", "协调推进", "保障安全"]⟩
theorem rule_565ba11932a5_2 (e : Evidence) :
    review check_565ba11932a5_2 e = .unmet ↔ gap check_565ba11932a5_2 e :=
  gap_iff check_565ba11932a5_2 e
example : tests check_565ba11932a5_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十一条（节选）　开展低空飞行活动的单位和个人应当遵守飞行管理有关法律法规和规章制度，
规定要求核对
-/
def check_565ba11932a5_31 : Rule := ⟨.provisions, "开展低空飞行活动的单位和个人", "遵守", "飞行管理有关法律法规和规章制度", []⟩
theorem rule_565ba11932a5_31 (e : Evidence) :
    review check_565ba11932a5_31 e = .unmet ↔ gap check_565ba11932a5_31 e :=
  gap_iff check_565ba11932a5_31 e
example : tests check_565ba11932a5_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三条（节选）　本市供水用水应当遵循安全、节约、优质、高效的原则，
并列原则核对
-/
def check_4e2181b9fd90_3 : Rule := ⟨.principles, "本市供水用水", "遵循", "安全", ["节约", "优质", "高效"]⟩
theorem rule_4e2181b9fd90_3 (e : Evidence) :
    review check_4e2181b9fd90_3 e = .unmet ↔ gap check_4e2181b9fd90_3 e :=
  gap_iff check_4e2181b9fd90_3 e
example : tests check_4e2181b9fd90_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第三条（节选）　供用电应当遵循安全、有序、绿色的原则，
并列原则核对
-/
def check_29dd1a75d8ad_3 : Rule := ⟨.principles, "供用电", "遵循", "安全", ["有序", "绿色"]⟩
theorem rule_29dd1a75d8ad_3 (e : Evidence) :
    review check_29dd1a75d8ad_3 e = .unmet ↔ gap check_29dd1a75d8ad_3 e :=
  gap_iff check_29dd1a75d8ad_3 e
example : tests check_29dd1a75d8ad_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三条（节选）　信息化发展应当遵循科学先进、统筹规划、统一标准、实用高效、资源共享和保障安全的原则。
并列原则核对
-/
def check_ee33a9bef93f_3 : Rule := ⟨.principles, "信息化发展", "遵循", "科学先进", ["统筹规划", "统一标准", "实用高效", "资源共享和保障安全"]⟩
theorem rule_ee33a9bef93f_3 (e : Evidence) :
    review check_ee33a9bef93f_3 e = .unmet ↔ gap check_ee33a9bef93f_3 e :=
  gap_iff check_ee33a9bef93f_3 e
example : tests check_ee33a9bef93f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第九条（节选）　制定和实施信息化发展规划应当遵循城乡统筹、均衡发展、集约建设、资源共享的原则，
并列原则核对
-/
def check_ee33a9bef93f_9 : Rule := ⟨.principles, "制定和实施信息化发展规划", "遵循", "城乡统筹", ["均衡发展", "集约建设", "资源共享"]⟩
theorem rule_ee33a9bef93f_9 (e : Evidence) :
    review check_ee33a9bef93f_9 e = .unmet ↔ gap check_ee33a9bef93f_9 e :=
  gap_iff check_ee33a9bef93f_9 e
example : tests check_ee33a9bef93f_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第十八条（节选）　公共体育设施的规划和建设应当遵循统筹协调、城乡兼顾、合理布局、规范实用和方便群众的原则。
并列原则核对
-/
def check_f8e710213dd4_18 : Rule := ⟨.principles, "公共体育设施的规划和建设", "遵循", "统筹协调", ["城乡兼顾", "合理布局", "规范实用和方便群众"]⟩
theorem rule_f8e710213dd4_18 (e : Evidence) :
    review check_f8e710213dd4_18 e = .unmet ↔ gap check_f8e710213dd4_18 e :=
  gap_iff check_f8e710213dd4_18 e
example : tests check_f8e710213dd4_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十三条（节选）　公共体育设施的设计，应当符合国家规定的技术规范，
标准规范核对
-/
def check_f8e710213dd4_23 : Rule := ⟨.technical, "公共体育设施的设计，", "符合", "国家规定的技术规范", []⟩
theorem rule_f8e710213dd4_23 (e : Evidence) :
    review check_f8e710213dd4_23 e = .unmet ↔ gap check_f8e710213dd4_23 e :=
  gap_iff check_f8e710213dd4_23 e
example : tests check_f8e710213dd4_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十四条（节选）　基金的使用和管理应当符合国家关于基金会的有关规定，
规定要求核对
-/
def check_f8e710213dd4_34 : Rule := ⟨.provisions, "基金的使用和管理", "符合", "国家关于基金会的有关规定", []⟩
theorem rule_f8e710213dd4_34 (e : Evidence) :
    review check_f8e710213dd4_34 e = .unmet ↔ gap check_f8e710213dd4_34 e :=
  gap_iff check_f8e710213dd4_34 e
example : tests check_f8e710213dd4_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第二十九条（节选）　公共图书馆应当遵守国家知识产权保护的法律法规，
规定要求核对
-/
def check_c0555304d246_29 : Rule := ⟨.provisions, "公共图书馆", "遵守", "国家知识产权保护的法律法规", []⟩
theorem rule_c0555304d246_29 (e : Evidence) :
    review check_c0555304d246_29 e = .unmet ↔ gap check_c0555304d246_29 e :=
  gap_iff check_c0555304d246_29 e
example : tests check_c0555304d246_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第四条（节选）　公共汽车电车客运的发展，应当遵循统筹规划、合理布局、方便快捷、政府扶持的原则，
并列原则核对
-/
def check_ac70a1a9a5c4_4 : Rule := ⟨.principles, "公共汽车电车客运的发展，", "遵循", "统筹规划", ["合理布局", "方便快捷", "政府扶持"]⟩
theorem rule_ac70a1a9a5c4_4 (e : Evidence) :
    review check_ac70a1a9a5c4_4 e = .unmet ↔ gap check_ac70a1a9a5c4_4 e :=
  gap_iff check_ac70a1a9a5c4_4 e
example : tests check_ac70a1a9a5c4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第十五条（节选）　设置、调整公共汽车电车线路，应当符合国家有关城市道路设计、城市公共交通站场设计等规范，
规定要求核对
-/
def check_ac70a1a9a5c4_15 : Rule := ⟨.provisions, "设置、调整公共汽车电车线路，", "符合", "国家有关城市道路设计、城市公共交通站场设计等规范", []⟩
theorem rule_ac70a1a9a5c4_15 (e : Evidence) :
    review check_ac70a1a9a5c4_15 e = .unmet ↔ gap check_ac70a1a9a5c4_15 e :=
  gap_iff check_ac70a1a9a5c4_15 e
example : tests check_ac70a1a9a5c4_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第三十二条（节选）　政府管理公园内的商业服务经营项目实行承包、租赁、合作经营等经营方式的，应当符合本市国有资产管理的有关规定，
规定要求核对
-/
def check_7f49e8eb3eca_32 : Rule := ⟨.provisions, "政府管理公园内的商业服务经营项目实行承包、租赁、合作经营等经营方式的，", "符合", "本市国有资产管理的有关规定", []⟩
theorem rule_7f49e8eb3eca_32 (e : Evidence) :
    review check_7f49e8eb3eca_32 e = .unmet ↔ gap check_7f49e8eb3eca_32 e :=
  gap_iff check_7f49e8eb3eca_32 e
example : tests check_7f49e8eb3eca_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第八条（节选）　新建、改建、扩建博物馆应当符合博物馆建筑设计规范等国家标准，
标准规范核对
-/
def check_a7d4bffbd845_8 : Rule := ⟨.technical, "新建、改建、扩建博物馆", "符合", "博物馆建筑设计规范等国家标准", []⟩
theorem rule_a7d4bffbd845_8 (e : Evidence) :
    review check_a7d4bffbd845_8 e = .unmet ↔ gap check_a7d4bffbd845_8 e :=
  gap_iff check_a7d4bffbd845_8 e
example : tests check_a7d4bffbd845_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三条（节选）　历史文化名城保护工作应当遵循科学规划、分类管理、严格保护、合理利用、共治共享、区域协同的原则。
并列原则核对
-/
def check_f9130055c8cc_3 : Rule := ⟨.principles, "历史文化名城保护工作", "遵循", "科学规划", ["分类管理", "严格保护", "合理利用", "共治共享", "区域协同"]⟩
theorem rule_f9130055c8cc_3 (e : Evidence) :
    review check_f9130055c8cc_3 e = .unmet ↔ gap check_f9130055c8cc_3 e :=
  gap_iff check_f9130055c8cc_3 e
example : tests check_f9130055c8cc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第二十条（节选）　网络直播者应当遵守法律法规规定，
规定要求核对
-/
def check_dda2d2695802_20 : Rule := ⟨.provisions, "网络直播者", "遵守", "法律法规规定", []⟩
theorem rule_dda2d2695802_20 (e : Evidence) :
    review check_dda2d2695802_20 e = .unmet ↔ gap check_dda2d2695802_20 e :=
  gap_iff check_dda2d2695802_20 e
example : tests check_dda2d2695802_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第二十二条（节选）　专项规划应当遵循总体规划，
规划方案核对
-/
def check_394abda6a156_22 : Rule := ⟨.planning, "专项规划", "遵循", "总体规划", []⟩
theorem rule_394abda6a156_22 (e : Evidence) :
    review check_394abda6a156_22 e = .unmet ↔ gap check_394abda6a156_22 e :=
  gap_iff check_394abda6a156_22 e
example : tests check_394abda6a156_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十四条（节选）　确因社会经济发展、产业布局和区域功能调整需要改变建筑物用途的，应当符合国家、省有关规定，
规定要求核对
-/
def check_394abda6a156_54 : Rule := ⟨.provisions, "确因社会经济发展、产业布局和区域功能调整需要改变建筑物用途的，", "符合", "国家、省有关规定", []⟩
theorem rule_394abda6a156_54 (e : Evidence) :
    review check_394abda6a156_54 e = .unmet ↔ gap check_394abda6a156_54 e :=
  gap_iff check_394abda6a156_54 e
example : tests check_394abda6a156_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四十三条（节选）　立法听证会应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_c864b564e634_43 : Rule := ⟨.principles, "立法听证会", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_c864b564e634_43 (e : Evidence) :
    review check_c864b564e634_43 e = .unmet ↔ gap check_c864b564e634_43 e :=
  gap_iff check_c864b564e634_43 e
example : tests check_c864b564e634_43 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十九条（节选）　农村集体经济组织确认其成员资格的条件应当符合法律、法规和规章的规定，
规定要求核对
-/
def check_9b8b8c0ce158_19 : Rule := ⟨.provisions, "农村集体经济组织确认其成员资格的条件", "符合", "法律、法规和规章的规定", []⟩
theorem rule_9b8b8c0ce158_19 (e : Evidence) :
    review check_9b8b8c0ce158_19 e = .unmet ↔ gap check_9b8b8c0ce158_19 e :=
  gap_iff check_9b8b8c0ce158_19 e
example : tests check_9b8b8c0ce158_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第八条（节选）　学生应当遵守法律法规和学校的安全管理制度，
规定要求核对
-/
def check_ae4730b3c2da_8 : Rule := ⟨.provisions, "学生", "遵守", "法律法规和学校的安全管理制度", []⟩
theorem rule_ae4730b3c2da_8 (e : Evidence) :
    review check_ae4730b3c2da_8 e = .unmet ↔ gap check_ae4730b3c2da_8 e :=
  gap_iff check_ae4730b3c2da_8 e
example : tests check_ae4730b3c2da_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第二十二条（节选）　校外机构及其工作人员应当遵守学校的安全管理规定，
规定要求核对
-/
def check_ae4730b3c2da_22 : Rule := ⟨.provisions, "校外机构及其工作人员", "遵守", "学校的安全管理规定", []⟩
theorem rule_ae4730b3c2da_22 (e : Evidence) :
    review check_ae4730b3c2da_22 e = .unmet ↔ gap check_ae4730b3c2da_22 e :=
  gap_iff check_ae4730b3c2da_22 e
example : tests check_ae4730b3c2da_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第四条（节选）　巡游出租汽车客运行业应当遵循统筹管理、依法经营、公平竞争、方便公众的原则。
并列原则核对
-/
def check_78c65d315673_4 : Rule := ⟨.principles, "巡游出租汽车客运行业", "遵循", "统筹管理", ["依法经营", "公平竞争", "方便公众"]⟩
theorem rule_78c65d315673_4 (e : Evidence) :
    review check_78c65d315673_4 e = .unmet ↔ gap check_78c65d315673_4 e :=
  gap_iff check_78c65d315673_4 e
example : tests check_78c65d315673_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第二十条（节选）　本市建筑物、构筑物和其他设施的规划、设计、建造等应当符合国家、地方的城市容貌标准。
标准规范核对
-/
def check_96bfb17d468d_20 : Rule := ⟨.technical, "本市建筑物、构筑物和其他设施的规划、设计、建造等", "符合", "国家、地方的城市容貌标准", []⟩
theorem rule_96bfb17d468d_20 (e : Evidence) :
    review check_96bfb17d468d_20 e = .unmet ↔ gap check_96bfb17d468d_20 e :=
  gap_iff check_96bfb17d468d_20 e
example : tests check_96bfb17d468d_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十五条（节选）　幼儿园的招生应当符合国家、省、市有关规定，
规定要求核对
-/
def check_9d783a2744d0_25 : Rule := ⟨.provisions, "幼儿园的招生", "符合", "国家、省、市有关规定", []⟩
theorem rule_9d783a2744d0_25 (e : Evidence) :
    review check_9d783a2744d0_25 e = .unmet ↔ gap check_9d783a2744d0_25 e :=
  gap_iff check_9d783a2744d0_25 e
example : tests check_9d783a2744d0_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第五条（节选）　建筑废弃物处置应当遵循综合利用、绿色环保、安全无害和谁产生、谁承担处置责任的原则，
并列原则核对
-/
def check_a50098e4f01b_5 : Rule := ⟨.principles, "建筑废弃物处置", "遵循", "综合利用", ["绿色环保", "安全无害和谁产生", "谁承担处置责任"]⟩
theorem rule_a50098e4f01b_5 (e : Evidence) :
    review check_a50098e4f01b_5 e = .unmet ↔ gap check_a50098e4f01b_5 e :=
  gap_iff check_a50098e4f01b_5 e
example : tests check_a50098e4f01b_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十四条（节选）　非许可类装饰装修废弃物暂存场所应当符合生态环境、交通安全、土地管理、市容环境卫生管理规定，
规定要求核对
-/
def check_a50098e4f01b_24 : Rule := ⟨.provisions, "非许可类装饰装修废弃物暂存场所", "符合", "生态环境、交通安全、土地管理、市容环境卫生管理规定", []⟩
theorem rule_a50098e4f01b_24 (e : Evidence) :
    review check_a50098e4f01b_24 e = .unmet ↔ gap check_a50098e4f01b_24 e :=
  gap_iff check_a50098e4f01b_24 e
example : tests check_a50098e4f01b_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第三十条（节选）　建筑废弃物消纳场、综合利用项目的选址，应当遵守国家和省相关环境保护标准，
标准规范核对
-/
def check_a50098e4f01b_30 : Rule := ⟨.technical, "建筑废弃物消纳场、综合利用项目的选址，", "遵守", "国家和省相关环境保护标准", []⟩
theorem rule_a50098e4f01b_30 (e : Evidence) :
    review check_a50098e4f01b_30 e = .unmet ↔ gap check_a50098e4f01b_30 e :=
  gap_iff check_a50098e4f01b_30 e
example : tests check_a50098e4f01b_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第四条（节选）　房地产中介服务活动应当遵循自愿、公平、诚实信用的原则。
并列原则核对
-/
def check_b8ecd6139c28_4 : Rule := ⟨.principles, "房地产中介服务活动", "遵循", "自愿", ["公平", "诚实信用"]⟩
theorem rule_b8ecd6139c28_4 (e : Evidence) :
    review check_b8ecd6139c28_4 e = .unmet ↔ gap check_b8ecd6139c28_4 e :=
  gap_iff check_b8ecd6139c28_4 e
example : tests check_b8ecd6139c28_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三条（节选）　排水应当遵循尊重自然、城乡统筹、科学规划、污染防治、保障安全、综合利用的原则，
并列原则核对
-/
def check_a15888d3b283_3 : Rule := ⟨.principles, "排水", "遵循", "尊重自然", ["城乡统筹", "科学规划", "污染防治", "保障安全", "综合利用"]⟩
theorem rule_a15888d3b283_3 (e : Evidence) :
    review check_a15888d3b283_3 e = .unmet ↔ gap check_a15888d3b283_3 e :=
  gap_iff check_a15888d3b283_3 e
example : tests check_a15888d3b283_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十三条（节选）　排水规划应当符合国民经济和社会发展规划、国土空间总体规划、水污染防治规划，
规划方案核对
-/
def check_a15888d3b283_13 : Rule := ⟨.planning, "排水规划", "符合", "国民经济和社会发展规划、国土空间总体规划、水污染防治规划", []⟩
theorem rule_a15888d3b283_13 (e : Evidence) :
    review check_a15888d3b283_13 e = .unmet ↔ gap check_a15888d3b283_13 e :=
  gap_iff check_a15888d3b283_13 e
example : tests check_a15888d3b283_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第七条（节选）　旅游观光公共交通线路，应当符合旅游规划的要求，
规划方案核对
-/
def check_f7b9a5611aae_7 : Rule := ⟨.planning, "旅游观光公共交通线路，", "符合", "旅游规划的要求", []⟩
theorem rule_f7b9a5611aae_7 (e : Evidence) :
    review check_f7b9a5611aae_7 e = .unmet ↔ gap check_f7b9a5611aae_7 e :=
  gap_iff check_f7b9a5611aae_7 e
example : tests check_f7b9a5611aae_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十三条（节选）　旅游专项规划应当符合旅游发展规划。
规划方案核对
-/
def check_f7b9a5611aae_23 : Rule := ⟨.planning, "旅游专项规划", "符合", "旅游发展规划", []⟩
theorem rule_f7b9a5611aae_23 (e : Evidence) :
    review check_f7b9a5611aae_23 e = .unmet ↔ gap check_f7b9a5611aae_23 e :=
  gap_iff check_f7b9a5611aae_23 e
example : tests check_f7b9a5611aae_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十七条（节选）　新建、改建、扩建旅游区（点）等旅游建设项目，应当符合旅游发展规划和城乡规划，
规划方案核对
-/
def check_f7b9a5611aae_27 : Rule := ⟨.planning, "新建、改建、扩建旅游区（点）等旅游建设项目，", "符合", "旅游发展规划和城乡规划", []⟩
theorem rule_f7b9a5611aae_27 (e : Evidence) :
    review check_f7b9a5611aae_27 e = .unmet ↔ gap check_f7b9a5611aae_27 e :=
  gap_iff check_f7b9a5611aae_27 e
example : tests check_f7b9a5611aae_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十九条（节选）　学校、幼儿园和托儿所提供的食品、饮用水，应当符合食品安全标准和要求以及国家关于学生营养午餐供应量的有关规定，
规定要求核对
-/
def check_d166b0c88325_29 : Rule := ⟨.provisions, "学校、幼儿园和托儿所提供的食品、饮用水，", "符合", "食品安全标准和要求以及国家关于学生营养午餐供应量的有关规定", []⟩
theorem rule_d166b0c88325_29 (e : Evidence) :
    review check_d166b0c88325_29 e = .unmet ↔ gap check_d166b0c88325_29 e :=
  gap_iff check_d166b0c88325_29 e
example : tests check_d166b0c88325_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第九条（节选）　捐赠财产的使用和管理应当符合《中华人民共和国公益事业捐赠法》的规定。
规定要求核对
-/
def check_44d37c6babfb_9 : Rule := ⟨.provisions, "捐赠财产的使用和管理", "符合", "《中华人民共和国公益事业捐赠法》的规定", []⟩
theorem rule_44d37c6babfb_9 (e : Evidence) :
    review check_44d37c6babfb_9 e = .unmet ↔ gap check_44d37c6babfb_9 e :=
  gap_iff check_44d37c6babfb_9 e
example : tests check_44d37c6babfb_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十七条（节选）　残疾人就业保障金的征收、使用和管理应当符合国家的有关规定。
规定要求核对
-/
def check_44d37c6babfb_27 : Rule := ⟨.provisions, "残疾人就业保障金的征收、使用和管理", "符合", "国家的有关规定", []⟩
theorem rule_44d37c6babfb_27 (e : Evidence) :
    review check_44d37c6babfb_27 e = .unmet ↔ gap check_44d37c6babfb_27 e :=
  gap_iff check_44d37c6babfb_27 e
example : tests check_44d37c6babfb_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十七条（节选）　公墓的设置必须符合城乡建设发展总体规划要求。
规划方案核对
-/
def check_32b2fa54186e_17 : Rule := ⟨.planning, "公墓的设置", "符合", "城乡建设发展总体规划要求", []⟩
theorem rule_32b2fa54186e_17 (e : Evidence) :
    review check_32b2fa54186e_17 e = .unmet ↔ gap check_32b2fa54186e_17 e :=
  gap_iff check_32b2fa54186e_17 e
example : tests check_32b2fa54186e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十四条（节选）　殡仪服务的收费应当执行国家和省、市的有关规定。
规定要求核对
-/
def check_32b2fa54186e_24 : Rule := ⟨.provisions, "殡仪服务的收费", "执行", "国家和省、市的有关规定", []⟩
theorem rule_32b2fa54186e_24 (e : Evidence) :
    review check_32b2fa54186e_24 e = .unmet ↔ gap check_32b2fa54186e_24 e :=
  gap_iff check_32b2fa54186e_24 e
example : tests check_32b2fa54186e_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五十条（节选）　流溪河流域内区人民政府应当遵循保障水安全、改善水环境的原则，
并列原则核对
-/
def check_d74ff28c1361_50 : Rule := ⟨.principles, "流溪河流域内区人民政府", "遵循", "保障水安全", ["改善水环境"]⟩
theorem rule_d74ff28c1361_50 (e : Evidence) :
    review check_d74ff28c1361_50 e = .unmet ↔ gap check_d74ff28c1361_50 e :=
  gap_iff check_d74ff28c1361_50 e
example : tests check_d74ff28c1361_50 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十二条（节选）　湿地公园建设应当符合湿地公园规划，
规划方案核对
-/
def check_67d15eb20b3b_22 : Rule := ⟨.planning, "湿地公园建设", "符合", "湿地公园规划", []⟩
theorem rule_67d15eb20b3b_22 (e : Evidence) :
    review check_67d15eb20b3b_22 e = .unmet ↔ gap check_67d15eb20b3b_22 e :=
  gap_iff check_67d15eb20b3b_22 e
example : tests check_67d15eb20b3b_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十八条（节选）　重要湿地内新建、改建、扩建的建筑物、构筑物，应当符合湿地保护规划以及城市设计的要求，
规定要求核对
-/
def check_67d15eb20b3b_38 : Rule := ⟨.provisions, "重要湿地内新建、改建、扩建的建筑物、构筑物，", "符合", "湿地保护规划以及城市设计的要求", []⟩
theorem rule_67d15eb20b3b_38 (e : Evidence) :
    review check_67d15eb20b3b_38 e = .unmet ↔ gap check_67d15eb20b3b_38 e :=
  gap_iff check_67d15eb20b3b_38 e
example : tests check_67d15eb20b3b_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二十五条（节选）　燃气用户应当遵守燃气安全使用规范，
规定要求核对
-/
def check_bec106dd19b2_25 : Rule := ⟨.provisions, "燃气用户", "遵守", "燃气安全使用规范", []⟩
theorem rule_bec106dd19b2_25 (e : Evidence) :
    review check_bec106dd19b2_25 e = .unmet ↔ gap check_bec106dd19b2_25 e :=
  gap_iff check_bec106dd19b2_25 e
example : tests check_bec106dd19b2_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第四条（节选）　生态公益林建设属于社会公益事业，应当遵循生态优先、严格保护、分级管理、依法补偿、合理利用的原则。
并列原则核对
-/
def check_94541b94951b_4 : Rule := ⟨.principles, "生态公益林建设属于社会公益事业，", "遵循", "生态优先", ["严格保护", "分级管理", "依法补偿", "合理利用"]⟩
theorem rule_94541b94951b_4 (e : Evidence) :
    review check_94541b94951b_4 e = .unmet ↔ gap check_94541b94951b_4 e :=
  gap_iff check_94541b94951b_4 e
example : tests check_94541b94951b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第三十一条（节选）　生活垃圾分类处置设施的建设应当符合国家、省和本市有关标准、技术规范；
标准规范核对
-/
def check_b0306e9adc9d_31 : Rule := ⟨.technical, "生活垃圾分类处置设施的建设", "符合", "国家、省和本市有关标准、技术规范", []⟩
theorem rule_b0306e9adc9d_31 (e : Evidence) :
    review check_b0306e9adc9d_31 e = .unmet ↔ gap check_b0306e9adc9d_31 e :=
  gap_iff check_b0306e9adc9d_31 e
example : tests check_b0306e9adc9d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二十四条（节选）　白云山风景名胜区保护范围内的单位和个体工商户，其生产、生活或服务性设备排放的污染物，必须符合国家和地方规定的排放标准。
标准规范核对
-/
def check_3eb914793bf4_24 : Rule := ⟨.technical, "白云山风景名胜区保护范围内的单位和个体工商户，其生产、生活或服务性设备排放的污染物，", "符合", "国家和地方规定的排放标准", []⟩
theorem rule_3eb914793bf4_24 (e : Evidence) :
    review check_3eb914793bf4_24 e = .unmet ↔ gap check_3eb914793bf4_24 e :=
  gap_iff check_3eb914793bf4_24 e
example : tests check_3eb914793bf4_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二条（节选）　矛盾纠纷多元化解工作应当坚持党的领导、协调联动、源头预防、高效便捷、实质化解的原则。
并列原则核对
-/
def check_ebb6bed89426_2 : Rule := ⟨.principles, "矛盾纠纷多元化解工作", "坚持", "党的领导", ["协调联动", "源头预防", "高效便捷", "实质化解"]⟩
theorem rule_ebb6bed89426_2 (e : Evidence) :
    review check_ebb6bed89426_2 e = .unmet ↔ gap check_ebb6bed89426_2 e :=
  gap_iff check_ebb6bed89426_2 e
example : tests check_ebb6bed89426_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十八条（节选）　建设工程项目的绿地率应当符合《广东省城市绿化条例》等规定的标准。
标准规范核对
-/
def check_68e198947cb1_18 : Rule := ⟨.technical, "建设工程项目的绿地率", "符合", "《广东省城市绿化条例》等规定的标准", []⟩
theorem rule_68e198947cb1_18 (e : Evidence) :
    review check_68e198947cb1_18 e = .unmet ↔ gap check_68e198947cb1_18 e :=
  gap_iff check_68e198947cb1_18 e
example : tests check_68e198947cb1_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第二十九条（节选）　村庄居住区绿地率应当符合国土空间规划的要求。
规划方案核对
-/
def check_68e198947cb1_29 : Rule := ⟨.planning, "村庄居住区绿地率", "符合", "国土空间规划的要求", []⟩
theorem rule_68e198947cb1_29 (e : Evidence) :
    review check_68e198947cb1_29 e = .unmet ↔ gap check_68e198947cb1_29 e :=
  gap_iff check_68e198947cb1_29 e
example : tests check_68e198947cb1_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十三条（节选）　受委托单位、个人提供的邮政普遍服务应当符合邮政普遍服务标准。
标准规范核对
-/
def check_34af9452b85c_13 : Rule := ⟨.technical, "受委托单位、个人提供的邮政普遍服务", "符合", "邮政普遍服务标准", []⟩
theorem rule_34af9452b85c_13 (e : Evidence) :
    review check_34af9452b85c_13 e = .unmet ↔ gap check_34af9452b85c_13 e :=
  gap_iff check_34af9452b85c_13 e
example : tests check_34af9452b85c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第九条（节选）　饮用水水源一级保护区、二级保护区、准保护区的划定和调整，应当执行国家和省饮用水水源保护区划分技术规范。
标准规范核对
-/
def check_3f6dbab5c7fe_9 : Rule := ⟨.technical, "饮用水水源一级保护区、二级保护区、准保护区的划定和调整，", "执行", "国家和省饮用水水源保护区划分技术规范", []⟩
theorem rule_3f6dbab5c7fe_9 (e : Evidence) :
    review check_3f6dbab5c7fe_9 e = .unmet ↔ gap check_3f6dbab5c7fe_9 e :=
  gap_iff check_3f6dbab5c7fe_9 e
example : tests check_3f6dbab5c7fe_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第十三条（节选）　饮用水水源保护区的水质应当符合国家规定的水质标准。
标准规范核对
-/
def check_3f6dbab5c7fe_13 : Rule := ⟨.technical, "饮用水水源保护区的水质", "符合", "国家规定的水质标准", []⟩
theorem rule_3f6dbab5c7fe_13 (e : Evidence) :
    review check_3f6dbab5c7fe_13 e = .unmet ↔ gap check_3f6dbab5c7fe_13 e :=
  gap_iff check_3f6dbab5c7fe_13 e
example : tests check_3f6dbab5c7fe_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第三条（节选）　开发区应当遵循开放引领、改革创新、绿色发展、集聚集约、效益优先的原则，
并列原则核对
-/
def check_fcb849798720_3 : Rule := ⟨.principles, "开发区", "遵循", "开放引领", ["改革创新", "绿色发展", "集聚集约", "效益优先"]⟩
theorem rule_fcb849798720_3 (e : Evidence) :
    review check_fcb849798720_3 e = .unmet ↔ gap check_fcb849798720_3 e :=
  gap_iff check_fcb849798720_3 e
example : tests check_fcb849798720_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
