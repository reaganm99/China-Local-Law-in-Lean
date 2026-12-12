import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十三条（节选）　地质灾害属于生产经营（含工程建设）等人为活动引发的，按照谁引发、谁治理的原则，
并列原则分项复核
-/
def check_e1a445aef35f_33 : Rule :=
  ⟨"地质灾害属于生产经营（含工程建设）等人为活动引发的，", "按照", "谁引发", "谁治理", []⟩
theorem rule_e1a445aef35f_33 (e : Evidence) :
    review check_e1a445aef35f_33 e = .met ↔ confirmed check_e1a445aef35f_33 e :=
  met_iff check_e1a445aef35f_33 e
example : tests check_e1a445aef35f_33 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十一条（节选）　编制基本生态控制线范围内的控制性详细规划，应当遵循保护生态要素、突出地方特色、促进绿色发展的原则，
多项原则分项复核
-/
def check_2d0221cc7fc0_21 : Rule :=
  ⟨"编制基本生态控制线范围内的控制性详细规划，应当", "遵循", "保护生态要素", "突出地方特色", ["促进绿色发展"]⟩
theorem rule_2d0221cc7fc0_21 (e : Evidence) :
    review check_2d0221cc7fc0_21 e = .met ↔ confirmed check_2d0221cc7fc0_21 e :=
  met_iff check_2d0221cc7fc0_21 e
example : tests check_2d0221cc7fc0_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第三十一条（节选）　对基本生态控制线范围内既有项目，应当按照尊重历史、实事求是、依法处理、逐步解决的原则，
多项原则分项复核
-/
def check_2d0221cc7fc0_31 : Rule :=
  ⟨"对基本生态控制线范围内既有项目，应当", "按照", "尊重历史", "实事求是", ["依法处理", "逐步解决"]⟩
theorem rule_2d0221cc7fc0_31 (e : Evidence) :
    review check_2d0221cc7fc0_31 e = .met ↔ confirmed check_2d0221cc7fc0_31 e :=
  met_iff check_2d0221cc7fc0_31 e
example : tests check_2d0221cc7fc0_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第十一条（节选）　新增车辆经营权由交通运输主管部门按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_4def67cc9945_11 : Rule :=
  ⟨"新增车辆经营权由交通运输主管部门", "按照", "公开", "公平", ["公正"]⟩
theorem rule_4def67cc9945_11 (e : Evidence) :
    review check_4def67cc9945_11 e = .met ↔ confirmed check_4def67cc9945_11 e :=
  met_iff check_4def67cc9945_11 e
example : tests check_4def67cc9945_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第三条（节选）　本市控制吸烟工作遵循政府主导、单位负责、个人自律、社会监督、综合治理的原则。
多项原则分项复核
-/
def check_a55396d5dbd2_3 : Rule :=
  ⟨"本市控制吸烟工作", "遵循", "政府主导", "单位负责", ["个人自律", "社会监督", "综合治理"]⟩
theorem rule_a55396d5dbd2_3 (e : Evidence) :
    review check_a55396d5dbd2_3 e = .met ↔ confirmed check_a55396d5dbd2_3 e :=
  met_iff check_a55396d5dbd2_3 e
example : tests check_a55396d5dbd2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三条（节选）　本市发展智能网联汽车遵循市场主导、政府引导、创新驱动、开放协同、包容审慎、安全有序、公平竞争的原则。
多项原则分项复核
-/
def check_b436d893e56e_3 : Rule :=
  ⟨"本市发展智能网联汽车", "遵循", "市场主导", "政府引导", ["创新驱动", "开放协同", "包容审慎", "安全有序", "公平竞争"]⟩
theorem rule_b436d893e56e_3 (e : Evidence) :
    review check_b436d893e56e_3 e = .met ↔ confirmed check_b436d893e56e_3 e :=
  met_iff check_b436d893e56e_3 e
example : tests check_b436d893e56e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三条（节选）　气象灾害防御应当遵循以人为本、预防为主、科学防御、统筹协调的原则，
多项原则分项复核
-/
def check_319b0441d5e1_3 : Rule :=
  ⟨"气象灾害防御应当", "遵循", "以人为本", "预防为主", ["科学防御", "统筹协调"]⟩
theorem rule_319b0441d5e1_3 (e : Evidence) :
    review check_319b0441d5e1_3 e = .met ↔ confirmed check_319b0441d5e1_3 e :=
  met_iff check_319b0441d5e1_3 e
example : tests check_319b0441d5e1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当严格水资源管理，建立水资源保护决策协调机制，落实用水总量控制、水域纳污总量控制和用水效率控制，按照有利于保护水资源、改善水生态系统、实现水资源可持续利用的原则，
多项原则分项复核
-/
def check_41e768e84e07_3 : Rule :=
  ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当严格水资源管理，建立水资源保护决策协调机制，落实用水总量控制、水域纳污总量控制和用水效率控制，", "按照", "有利于保护水资源", "改善水生态系统", ["实现水资源可持续利用"]⟩
theorem rule_41e768e84e07_3 (e : Evidence) :
    review check_41e768e84e07_3 e = .met ↔ confirmed check_41e768e84e07_3 e :=
  met_iff check_41e768e84e07_3 e
example : tests check_41e768e84e07_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第四条（节选）　汉剧保护传承应当坚持以社会主义核心价值观为引领，遵循保护为主、抢救第一、合理利用、传承发展的原则，
多项原则分项复核
-/
def check_2113465f2545_4 : Rule :=
  ⟨"汉剧保护传承应当坚持以社会主义核心价值观为引领，", "遵循", "保护为主", "抢救第一", ["合理利用", "传承发展"]⟩
theorem rule_2113465f2545_4 (e : Evidence) :
    review check_2113465f2545_4 e = .met ↔ confirmed check_2113465f2545_4 e :=
  met_iff check_2113465f2545_4 e
example : tests check_2113465f2545_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三条（节选）　精神卫生工作坚持预防为主、防治结合、重点干预、广泛覆盖、依法管理的原则。
多项原则分项复核
-/
def check_61745e5b11f8_3 : Rule :=
  ⟨"精神卫生工作", "坚持", "预防为主", "防治结合", ["重点干预", "广泛覆盖", "依法管理"]⟩
theorem rule_61745e5b11f8_3 (e : Evidence) :
    review check_61745e5b11f8_3 e = .met ↔ confirmed check_61745e5b11f8_3 e :=
  met_iff check_61745e5b11f8_3 e
example : tests check_61745e5b11f8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
