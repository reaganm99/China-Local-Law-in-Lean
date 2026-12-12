import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三条（节选）　苏州国家历史文化名城保护应当遵循保护优先、科学规划、合理利用、协调发展的原则，
并列原则核对
-/
def check_f0485f73fb01_3 : Rule := ⟨.principles, "苏州国家历史文化名城保护", "遵循", "保护优先", ["科学规划", "合理利用", "协调发展"]⟩
theorem rule_f0485f73fb01_3 (e : Evidence) :
    review check_f0485f73fb01_3 e = .unmet ↔ gap check_f0485f73fb01_3 e :=
  gap_iff check_f0485f73fb01_3 e
example : tests check_f0485f73fb01_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第三十六条（节选）　历史城区的产业业态应当符合保护规划的要求。
规划方案核对
-/
def check_f0485f73fb01_36 : Rule := ⟨.planning, "历史城区的产业业态", "符合", "保护规划的要求", []⟩
theorem rule_f0485f73fb01_36 (e : Evidence) :
    review check_f0485f73fb01_36 e = .unmet ↔ gap check_f0485f73fb01_36 e :=
  gap_iff check_f0485f73fb01_36 e
example : tests check_f0485f73fb01_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第五条（节选）　处理学生伤害事故，应当遵循依法、客观公正、合理适当的原则，
并列原则核对
-/
def check_a34320c337fa_5 : Rule := ⟨.principles, "处理学生伤害事故，", "遵循", "依法", ["客观公正", "合理适当"]⟩
theorem rule_a34320c337fa_5 (e : Evidence) :
    review check_a34320c337fa_5 e = .unmet ↔ gap check_a34320c337fa_5 e :=
  gap_iff check_a34320c337fa_5 e
example : tests check_a34320c337fa_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十三条（节选）　所提供的物品和服务应当符合国家、地方的安全、卫生标准。
标准规范核对
-/
def check_a34320c337fa_13 : Rule := ⟨.technical, "所提供的物品和服务", "符合", "国家、地方的安全、卫生标准", []⟩
theorem rule_a34320c337fa_13 (e : Evidence) :
    review check_a34320c337fa_13 e = .unmet ↔ gap check_a34320c337fa_13 e :=
  gap_iff check_a34320c337fa_13 e
example : tests check_a34320c337fa_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第二十九条（节选）　村庄内的建设应当符合消防安全要求。
规定要求核对
-/
def check_c2dd2bc45fb5_29 : Rule := ⟨.provisions, "村庄内的建设", "符合", "消防安全要求", []⟩
theorem rule_c2dd2bc45fb5_29 (e : Evidence) :
    review check_c2dd2bc45fb5_29 e = .unmet ↔ gap check_c2dd2bc45fb5_29 e :=
  gap_iff check_c2dd2bc45fb5_29 e
example : tests check_c2dd2bc45fb5_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第四十四条（节选）　建筑施工单位、乡村建设工匠应当遵守有关法律法规、施工操作规范和施工技术要求，
标准规范核对
-/
def check_c2dd2bc45fb5_44 : Rule := ⟨.technical, "建筑施工单位、乡村建设工匠", "遵守", "有关法律法规、施工操作规范和施工技术要求", []⟩
theorem rule_c2dd2bc45fb5_44 (e : Evidence) :
    review check_c2dd2bc45fb5_44 e = .unmet ↔ gap check_c2dd2bc45fb5_44 e :=
  gap_iff check_c2dd2bc45fb5_44 e
example : tests check_c2dd2bc45fb5_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第五十七条（节选）　处理个人信息应当符合法律、法规和有关规定，
规定要求核对
-/
def check_0bcad175eeac_57 : Rule := ⟨.provisions, "处理个人信息", "符合", "法律、法规和有关规定", []⟩
theorem rule_0bcad175eeac_57 (e : Evidence) :
    review check_0bcad175eeac_57 e = .unmet ↔ gap check_0bcad175eeac_57 e :=
  gap_iff check_0bcad175eeac_57 e
example : tests check_0bcad175eeac_57 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三条（节选）　低空经济发展应当遵循统筹谋划、安全第一、场景牵引、创新驱动的原则。
并列原则核对
-/
def check_5960372a926a_3 : Rule := ⟨.principles, "低空经济发展", "遵循", "统筹谋划", ["安全第一", "场景牵引", "创新驱动"]⟩
theorem rule_5960372a926a_3 (e : Evidence) :
    review check_5960372a926a_3 e = .unmet ↔ gap check_5960372a926a_3 e :=
  gap_iff check_5960372a926a_3 e
example : tests check_5960372a926a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三条（节选）　公共汽车客运是公共交通的重要组成部分，具有公益属性，应当遵循政府主导、优先发展、统筹规划、安全便捷、经济适用、绿色智慧的原则。
并列原则核对
-/
def check_b348a4d7de94_3 : Rule := ⟨.principles, "公共汽车客运是公共交通的重要组成部分，具有公益属性，", "遵循", "政府主导", ["优先发展", "统筹规划", "安全便捷", "经济适用", "绿色智慧"]⟩
theorem rule_b348a4d7de94_3 (e : Evidence) :
    review check_b348a4d7de94_3 e = .unmet ↔ gap check_b348a4d7de94_3 e :=
  gap_iff check_b348a4d7de94_3 e
example : tests check_b348a4d7de94_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十条（节选）　编制公共交通规划应当遵循统筹协调、适度超前、多网融合、安全便捷的原则，
并列原则核对
-/
def check_b348a4d7de94_10 : Rule := ⟨.principles, "编制公共交通规划", "遵循", "统筹协调", ["适度超前", "多网融合", "安全便捷"]⟩
theorem rule_b348a4d7de94_10 (e : Evidence) :
    review check_b348a4d7de94_10 e = .unmet ↔ gap check_b348a4d7de94_10 e :=
  gap_iff check_b348a4d7de94_10 e
example : tests check_b348a4d7de94_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第八条（节选）　公路附属设施的设置，应当符合国家有关标准。
标准规范核对
-/
def check_730129860432_8 : Rule := ⟨.technical, "公路附属设施的设置，", "符合", "国家有关标准", []⟩
theorem rule_730129860432_8 (e : Evidence) :
    review check_730129860432_8 e = .unmet ↔ gap check_730129860432_8 e :=
  gap_iff check_730129860432_8 e
example : tests check_730129860432_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十四条（节选）　在公路、公路用地范围内设置的各类管线及检查井（孔）等设施，应当符合公路管理的相关规定。
规定要求核对
-/
def check_730129860432_24 : Rule := ⟨.provisions, "在公路、公路用地范围内设置的各类管线及检查井（孔）等设施，", "符合", "公路管理的相关规定", []⟩
theorem rule_730129860432_24 (e : Evidence) :
    review check_730129860432_24 e = .unmet ↔ gap check_730129860432_24 e :=
  gap_iff check_730129860432_24 e
example : tests check_730129860432_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第三十一条（节选）　设立经营性收费公路应当符合法律、行政法规的规定。
规定要求核对
-/
def check_730129860432_31 : Rule := ⟨.provisions, "设立经营性收费公路", "符合", "法律、行政法规的规定", []⟩
theorem rule_730129860432_31 (e : Evidence) :
    review check_730129860432_31 e = .unmet ↔ gap check_730129860432_31 e :=
  gap_iff check_730129860432_31 e
example : tests check_730129860432_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第三条（节选）　古城墙保护应当遵循统筹规划、严格保护、合理利用、科学管理的原则。
并列原则核对
-/
def check_1c723a84d3c9_3 : Rule := ⟨.principles, "古城墙保护", "遵循", "统筹规划", ["严格保护", "合理利用", "科学管理"]⟩
theorem rule_1c723a84d3c9_3 (e : Evidence) :
    review check_1c723a84d3c9_3 e = .unmet ↔ gap check_1c723a84d3c9_3 e :=
  gap_iff check_1c723a84d3c9_3 e
example : tests check_1c723a84d3c9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第十五条（节选）　古村落保护规划保护范围内的土地利用和各项建设，应当符合古村落保护规划的要求。
规划方案核对
-/
def check_4b4dd3722bfd_15 : Rule := ⟨.planning, "古村落保护规划保护范围内的土地利用和各项建设，", "符合", "古村落保护规划的要求", []⟩
theorem rule_4b4dd3722bfd_15 (e : Evidence) :
    review check_4b4dd3722bfd_15 e = .unmet ↔ gap check_4b4dd3722bfd_15 e :=
  gap_iff check_4b4dd3722bfd_15 e
example : tests check_4b4dd3722bfd_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十八条（节选）　在历史城区、历史文化街区、历史地段内的城市更新活动，应当符合历史文化名城保护规划的要求，
规划方案核对
-/
def check_58fa8103b34b_38 : Rule := ⟨.planning, "在历史城区、历史文化街区、历史地段内的城市更新活动，", "符合", "历史文化名城保护规划的要求", []⟩
theorem rule_58fa8103b34b_38 (e : Evidence) :
    review check_58fa8103b34b_38 e = .unmet ↔ gap check_58fa8103b34b_38 e :=
  gap_iff check_58fa8103b34b_38 e
example : tests check_58fa8103b34b_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十条（节选）　道路绿化应当符合行车视线、行车净空、交通信号、道路照明、管线安全和行人通行等要求。
规定要求核对
-/
def check_9df9532956e3_20 : Rule := ⟨.provisions, "道路绿化", "符合", "行车视线、行车净空、交通信号、道路照明、管线安全和行人通行等要求", []⟩
theorem rule_9df9532956e3_20 (e : Evidence) :
    review check_9df9532956e3_20 e = .unmet ↔ gap check_9df9532956e3_20 e :=
  gap_iff check_9df9532956e3_20 e
example : tests check_9df9532956e3_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第九条（节选）　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处作出重大行政决策，应当坚持科学决策、民主决策、依法决策的原则，
并列原则核对
-/
def check_e1b40d7d1d8a_9 : Rule := ⟨.principles, "县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处作出重大行政决策，", "坚持", "科学决策", ["民主决策", "依法决策"]⟩
theorem rule_e1b40d7d1d8a_9 (e : Evidence) :
    review check_e1b40d7d1d8a_9 e = .unmet ↔ gap check_e1b40d7d1d8a_9 e :=
  gap_iff check_e1b40d7d1d8a_9 e
example : tests check_e1b40d7d1d8a_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十五条（节选）　在大运河苏州段世界文化遗产保护区、文物保护单位保护范围和建设控制地带内进行建设活动的，应当符合有关规划，
规划方案核对
-/
def check_f080900bd144_25 : Rule := ⟨.planning, "在大运河苏州段世界文化遗产保护区、文物保护单位保护范围和建设控制地带内进行建设活动的，", "符合", "有关规划", []⟩
theorem rule_f080900bd144_25 (e : Evidence) :
    review check_f080900bd144_25 e = .unmet ↔ gap check_f080900bd144_25 e :=
  gap_iff check_f080900bd144_25 e
example : tests check_f080900bd144_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第七条（节选）　编制太湖生态岛（金庭镇）详细规划、村庄规划和有关专项规划，应当符合太湖生态岛（金庭镇）国土空间规划，
规划方案核对
-/
def check_a43f45a88a07_7 : Rule := ⟨.planning, "编制太湖生态岛（金庭镇）详细规划、村庄规划和有关专项规划，", "符合", "太湖生态岛（金庭镇）国土空间规划", []⟩
theorem rule_a43f45a88a07_7 (e : Evidence) :
    review check_a43f45a88a07_7 e = .unmet ↔ gap check_a43f45a88a07_7 e :=
  gap_iff check_a43f45a88a07_7 e
example : tests check_a43f45a88a07_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第九条（节选）　市政设施建设应当符合有关技术规范、质量标准和管理规定，
规定要求核对
-/
def check_8cac99031325_9 : Rule := ⟨.provisions, "市政设施建设", "符合", "有关技术规范、质量标准和管理规定", []⟩
theorem rule_8cac99031325_9 (e : Evidence) :
    review check_8cac99031325_9 e = .unmet ↔ gap check_8cac99031325_9 e :=
  gap_iff check_8cac99031325_9 e
example : tests check_8cac99031325_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第二十九条（节选）　古桥维修应当遵循安全第一、保持风貌、原样修复的原则。
并列原则核对
-/
def check_8cac99031325_29 : Rule := ⟨.principles, "古桥维修", "遵循", "安全第一", ["保持风貌", "原样修复"]⟩
theorem rule_8cac99031325_29 (e : Evidence) :
    review check_8cac99031325_29 e = .unmet ↔ gap check_8cac99031325_29 e :=
  gap_iff check_8cac99031325_29 e
example : tests check_8cac99031325_29 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三十一条（节选）　设置城市道路停车设施应当遵循便民利民、公开透明、科学合理的原则。
并列原则核对
-/
def check_8cac99031325_31 : Rule := ⟨.principles, "设置城市道路停车设施", "遵循", "便民利民", ["公开透明", "科学合理"]⟩
theorem rule_8cac99031325_31 (e : Evidence) :
    review check_8cac99031325_31 e = .unmet ↔ gap check_8cac99031325_31 e :=
  gap_iff check_8cac99031325_31 e
example : tests check_8cac99031325_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第三十七条（节选）　城市照明的规划、设计、建设应当符合国家节能和环保的规定、规范，
规定要求核对
-/
def check_8cac99031325_37 : Rule := ⟨.provisions, "城市照明的规划、设计、建设", "符合", "国家节能和环保的规定、规范", []⟩
theorem rule_8cac99031325_37 (e : Evidence) :
    review check_8cac99031325_37 e = .unmet ↔ gap check_8cac99031325_37 e :=
  gap_iff check_8cac99031325_37 e
example : tests check_8cac99031325_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第二十条（节选）　市民进行体育健身活动时，应当遵守体育健身活动场所的规章制度，
规定要求核对
-/
def check_36d476ebea05_20 : Rule := ⟨.provisions, "市民进行体育健身活动时，", "遵守", "体育健身活动场所的规章制度", []⟩
theorem rule_36d476ebea05_20 (e : Evidence) :
    review check_36d476ebea05_20 e = .unmet ↔ gap check_36d476ebea05_20 e :=
  gap_iff check_36d476ebea05_20 e
example : tests check_36d476ebea05_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第三条（节选）　教育督导应当坚持依法实施、实事求是、客观公正的原则，
并列原则核对
-/
def check_841d0bc83b42_3 : Rule := ⟨.principles, "教育督导", "坚持", "依法实施", ["实事求是", "客观公正"]⟩
theorem rule_841d0bc83b42_3 (e : Evidence) :
    review check_841d0bc83b42_3 e = .unmet ↔ gap check_841d0bc83b42_3 e :=
  gap_iff check_841d0bc83b42_3 e
example : tests check_841d0bc83b42_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十三条（节选）　各类旅游开发建设项目，应当符合旅游发展规划、专项规划和生态环境保护要求，
规定要求核对
-/
def check_9154d71e5356_13 : Rule := ⟨.provisions, "各类旅游开发建设项目，", "符合", "旅游发展规划、专项规划和生态环境保护要求", []⟩
theorem rule_9154d71e5356_13 (e : Evidence) :
    review check_9154d71e5356_13 e = .unmet ↔ gap check_9154d71e5356_13 e :=
  gap_iff check_9154d71e5356_13 e
example : tests check_9154d71e5356_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十六条（节选）　乡村旅游应当遵循政府引导、市场运作、农村居民自愿的原则，
并列原则核对
-/
def check_9154d71e5356_16 : Rule := ⟨.principles, "乡村旅游", "遵循", "政府引导", ["市场运作", "农村居民自愿"]⟩
theorem rule_9154d71e5356_16 (e : Evidence) :
    review check_9154d71e5356_16 e = .unmet ↔ gap check_9154d71e5356_16 e :=
  gap_iff check_9154d71e5356_16 e
example : tests check_9154d71e5356_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十三条（节选）　利用者在查阅档案时应当遵守档案馆的各项规章制度，
规定要求核对
-/
def check_3bcc3d766935_33 : Rule := ⟨.provisions, "利用者在查阅档案时", "遵守", "档案馆的各项规章制度", []⟩
theorem rule_3bcc3d766935_33 (e : Evidence) :
    review check_3bcc3d766935_33 e = .unmet ↔ gap check_3bcc3d766935_33 e :=
  gap_iff check_3bcc3d766935_33 e
example : tests check_3bcc3d766935_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十九条（节选）　在河道管理范围内绿化造林，应当符合河道行洪、引排、防汛抢险、工程安全与水土保持的要求。
规定要求核对
-/
def check_11feb2690c8f_29 : Rule := ⟨.provisions, "在河道管理范围内绿化造林，", "符合", "河道行洪、引排、防汛抢险、工程安全与水土保持的要求", []⟩
theorem rule_11feb2690c8f_29 (e : Evidence) :
    review check_11feb2690c8f_29 e = .unmet ↔ gap check_11feb2690c8f_29 e :=
  gap_iff check_11feb2690c8f_29 e
example : tests check_11feb2690c8f_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十六条（节选）　茶叶衍生品的加工应当符合法律、法规和相关技术标准规定。
规定要求核对
-/
def check_00c0b51e63f3_16 : Rule := ⟨.provisions, "茶叶衍生品的加工", "符合", "法律、法规和相关技术标准规定", []⟩
theorem rule_00c0b51e63f3_16 (e : Evidence) :
    review check_00c0b51e63f3_16 e = .unmet ↔ gap check_00c0b51e63f3_16 e :=
  gap_iff check_00c0b51e63f3_16 e
example : tests check_00c0b51e63f3_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十三条（节选）　灭火救援窗的设置应当符合国家和省消防技术标准要求。
规定要求核对
-/
def check_cc9c866624d6_23 : Rule := ⟨.provisions, "灭火救援窗的设置", "符合", "国家和省消防技术标准要求", []⟩
theorem rule_cc9c866624d6_23 (e : Evidence) :
    review check_cc9c866624d6_23 e = .unmet ↔ gap check_cc9c866624d6_23 e :=
  gap_iff check_cc9c866624d6_23 e
example : tests check_cc9c866624d6_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第五条（节选）　市、县级市（区）人民政府应当执行生态红线区域保护规划，
规划方案核对
-/
def check_e4caa582a66f_5 : Rule := ⟨.planning, "市、县级市（区）人民政府", "执行", "生态红线区域保护规划", []⟩
theorem rule_e4caa582a66f_5 (e : Evidence) :
    review check_e4caa582a66f_5 e = .unmet ↔ gap check_e4caa582a66f_5 e :=
  gap_iff check_e4caa582a66f_5 e
example : tests check_e4caa582a66f_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第十二条（节选）　既有多层住宅增设电梯应当符合建筑结构安全和消防安全等规定和技术要求。
标准规范核对
-/
def check_e4260a4354b5_12 : Rule := ⟨.technical, "既有多层住宅增设电梯", "符合", "建筑结构安全和消防安全等规定和技术要求", []⟩
theorem rule_e4260a4354b5_12 (e : Evidence) :
    review check_e4260a4354b5_12 e = .unmet ↔ gap check_e4260a4354b5_12 e :=
  gap_iff check_e4260a4354b5_12 e
example : tests check_e4260a4354b5_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第八条（节选）　任何单位和个人应当遵守轨道交通管理规定，
规定要求核对
-/
def check_b805f67a0e0e_8 : Rule := ⟨.provisions, "任何单位和个人", "遵守", "轨道交通管理规定", []⟩
theorem rule_b805f67a0e0e_8 (e : Evidence) :
    review check_b805f67a0e0e_8 e = .unmet ↔ gap check_b805f67a0e0e_8 e :=
  gap_iff check_b805f67a0e0e_8 e
example : tests check_b805f67a0e0e_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第九条（节选）　轨道交通规划应当符合苏州国家历史文化名城保护要求，
规定要求核对
-/
def check_b805f67a0e0e_9 : Rule := ⟨.provisions, "轨道交通规划", "符合", "苏州国家历史文化名城保护要求", []⟩
theorem rule_b805f67a0e0e_9 (e : Evidence) :
    review check_b805f67a0e0e_9 e = .unmet ↔ gap check_b805f67a0e0e_9 e :=
  gap_iff check_b805f67a0e0e_9 e
example : tests check_b805f67a0e0e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三十一条（节选）　利用轨道交通车站、区间、车辆设置广告的，应当遵守广告管理的有关规定，
规定要求核对
-/
def check_b805f67a0e0e_31 : Rule := ⟨.provisions, "利用轨道交通车站、区间、车辆设置广告的，", "遵守", "广告管理的有关规定", []⟩
theorem rule_b805f67a0e0e_31 (e : Evidence) :
    review check_b805f67a0e0e_31 e = .unmet ↔ gap check_b805f67a0e0e_31 e :=
  gap_iff check_b805f67a0e0e_31 e
example : tests check_b805f67a0e0e_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第四十八条（节选）　有轨电车上道路行驶，应当遵守道路交通安全管理规定。
规定要求核对
-/
def check_b805f67a0e0e_48 : Rule := ⟨.provisions, "有轨电车上道路行驶，", "遵守", "道路交通安全管理规定", []⟩
theorem rule_b805f67a0e0e_48 (e : Evidence) :
    review check_b805f67a0e0e_48 e = .unmet ↔ gap check_b805f67a0e0e_48 e :=
  gap_iff check_b805f67a0e0e_48 e
example : tests check_b805f67a0e0e_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十七条（节选）　学员应当遵守机动车驾驶员培训管理制度，
规定要求核对
-/
def check_03489d847355_27 : Rule := ⟨.provisions, "学员", "遵守", "机动车驾驶员培训管理制度", []⟩
theorem rule_03489d847355_27 (e : Evidence) :
    review check_03489d847355_27 e = .unmet ↔ gap check_03489d847355_27 e :=
  gap_iff check_03489d847355_27 e
example : tests check_03489d847355_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十三条（节选）　堤顶需要向社会开放作为道路的，应当符合防洪工程安全和道路交通安全等要求，
规定要求核对
-/
def check_0f3546ea7ea9_13 : Rule := ⟨.provisions, "堤顶需要向社会开放作为道路的，", "符合", "防洪工程安全和道路交通安全等要求", []⟩
theorem rule_0f3546ea7ea9_13 (e : Evidence) :
    review check_0f3546ea7ea9_13 e = .unmet ↔ gap check_0f3546ea7ea9_13 e :=
  gap_iff check_0f3546ea7ea9_13 e
example : tests check_0f3546ea7ea9_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第二十一条（节选）　保护区内的水质应当执行国家标准和省有关规定。
规定要求核对
-/
def check_82c769c05924_21 : Rule := ⟨.provisions, "保护区内的水质", "执行", "国家标准和省有关规定", []⟩
theorem rule_82c769c05924_21 (e : Evidence) :
    review check_82c769c05924_21 e = .unmet ↔ gap check_82c769c05924_21 e :=
  gap_iff check_82c769c05924_21 e
example : tests check_82c769c05924_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
