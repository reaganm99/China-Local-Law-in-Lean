import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第六条（节选）　鼓励和支持组织和个人参与精神卫生相关工作，提供精神卫生志愿服务，捐助精神卫生事业，兴建精神卫生公益设施。
政策表述与事项
-/
def check_5022c4c628c6_6 : Rule := ⟨"", [.encourage, .support], .none, "组织和个人参与精神卫生相关工作，提供精神卫生志愿服务，捐助精神卫生事业，兴建精神卫生公益设施"⟩
theorem rule_5022c4c628c6_6 (e : Evidence) (cs : List Claim) :
    review check_5022c4c628c6_6 e cs = .matchesText ↔ applies check_5022c4c628c6_6 e cs :=
  matches_iff check_5022c4c628c6_6 e cs
example : tests check_5022c4c628c6_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第九条（节选）　鼓励精神卫生专家、心理健康工作者采取多种方式和渠道开展心理健康知识讲座，向大众普及和传播心理健康和精神卫生常识。
政策表述与事项
-/
def check_5022c4c628c6_9 : Rule := ⟨"", [.encourage], .none, "精神卫生专家、心理健康工作者采取多种方式和渠道开展心理健康知识讲座，向大众普及和传播心理健康和精神卫生常识"⟩
theorem rule_5022c4c628c6_9 (e : Evidence) (cs : List Claim) :
    review check_5022c4c628c6_9 e cs = .matchesText ↔ applies check_5022c4c628c6_9 e cs :=
  matches_iff check_5022c4c628c6_9 e cs
example : tests check_5022c4c628c6_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十一条（节选）　支持有条件的学校举办老年大学（学校），开展老年教育。
政策表述与资格
-/
def check_ea27cbe79a97_11 : Rule := ⟨"", [.support], .qualification "有条件的", "学校举办老年大学（学校），开展老年教育"⟩
theorem rule_ea27cbe79a97_11 (e : Evidence) (cs : List Claim) :
    review check_ea27cbe79a97_11 e cs = .matchesText ↔ applies check_ea27cbe79a97_11 e cs :=
  matches_iff check_ea27cbe79a97_11 e cs
example : tests check_ea27cbe79a97_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十八条（节选）　支持老年教育机构建设老年教育线上学习平台，开展远程教学活动。
政策表述与事项
-/
def check_ea27cbe79a97_18 : Rule := ⟨"", [.support], .none, "老年教育机构建设老年教育线上学习平台，开展远程教学活动"⟩
theorem rule_ea27cbe79a97_18 (e : Evidence) (cs : List Claim) :
    review check_ea27cbe79a97_18 e cs = .matchesText ↔ applies check_ea27cbe79a97_18 e cs :=
  matches_iff check_ea27cbe79a97_18 e cs
example : tests check_ea27cbe79a97_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十九条（节选）　支持职业学校、职业培训机构与长江经济带、粤港澳大湾区、成渝地区双城经济圈等区域的职业教育机构和企业开展交流合作，依托访问学者计划等开展技术技能人才研修访学。
政策表述与事项
-/
def check_9955a6bf07c3_19 : Rule := ⟨"", [.support], .none, "职业学校、职业培训机构与长江经济带、粤港澳大湾区、成渝地区双城经济圈等区域的职业教育机构和企业开展交流合作，依托访问学者计划等开展技术技能人才研修访学"⟩
theorem rule_9955a6bf07c3_19 (e : Evidence) (cs : List Claim) :
    review check_9955a6bf07c3_19 e cs = .matchesText ↔ applies check_9955a6bf07c3_19 e cs :=
  matches_iff check_9955a6bf07c3_19 e cs
example : tests check_9955a6bf07c3_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十五条（节选）　鼓励职业学校在招生就业、人才培养方案制定、师资队伍建设、专业规划、课程设置、教材开发、教学设计、教学实施、质量评价、科学研究、技术服务、科技成果转化以及技术技能创新平台、实习实训基地建设等方面，与相关行业组织、企业、事业单位等建立合作机制。
政策表述与事项
-/
def check_9955a6bf07c3_35 : Rule := ⟨"", [.encourage], .none, "职业学校在招生就业、人才培养方案制定、师资队伍建设、专业规划、课程设置、教材开发、教学设计、教学实施、质量评价、科学研究、技术服务、科技成果转化以及技术技能创新平台、实习实训基地建设等方面，与相关行业组织、企业、事业单位等建立合作机制"⟩
theorem rule_9955a6bf07c3_35 (e : Evidence) (cs : List Claim) :
    review check_9955a6bf07c3_35 e cs = .matchesText ↔ applies check_9955a6bf07c3_35 e cs :=
  matches_iff check_9955a6bf07c3_35 e cs
example : tests check_9955a6bf07c3_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三十八条（节选）　支持产教融合型企业、规模以上企业建设具备实践教学、真实生产、技术服务功能的实习实训基地，接纳学生实习实训。
政策表述与事项
-/
def check_9955a6bf07c3_38 : Rule := ⟨"", [.support], .none, "产教融合型企业、规模以上企业建设具备实践教学、真实生产、技术服务功能的实习实训基地，接纳学生实习实训"⟩
theorem rule_9955a6bf07c3_38 (e : Evidence) (cs : List Claim) :
    review check_9955a6bf07c3_38 e cs = .matchesText ↔ applies check_9955a6bf07c3_38 e cs :=
  matches_iff check_9955a6bf07c3_38 e cs
example : tests check_9955a6bf07c3_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第四十条（节选）　支持企业与职业学校联合招收学生，以工学结合的方式进行学徒培养。
政策表述与事项
-/
def check_9955a6bf07c3_40 : Rule := ⟨"", [.support], .none, "企业与职业学校联合招收学生，以工学结合的方式进行学徒培养"⟩
theorem rule_9955a6bf07c3_40 (e : Evidence) (cs : List Claim) :
    review check_9955a6bf07c3_40 e cs = .matchesText ↔ applies check_9955a6bf07c3_40 e cs :=
  matches_iff check_9955a6bf07c3_40 e cs
example : tests check_9955a6bf07c3_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十五条（节选）　鼓励构建结构合理、布局优化、功能配套、运作高效的现代化道路运输物流网络体系，提高运输效率和车辆实载率，降低空驶率。
政策表述与事项
-/
def check_ff441e9bcb99_25 : Rule := ⟨"", [.encourage], .none, "构建结构合理、布局优化、功能配套、运作高效的现代化道路运输物流网络体系，提高运输效率和车辆实载率，降低空驶率"⟩
theorem rule_ff441e9bcb99_25 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_25 e cs = .matchesText ↔ applies check_ff441e9bcb99_25 e cs :=
  matches_iff check_ff441e9bcb99_25 e cs
example : tests check_ff441e9bcb99_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十六条（节选）　鼓励道路运输企业开发和使用清洁燃料和石油替代燃料车辆，新投入或者更新营运车辆时，优先使用清洁燃料或者石油替代燃料车辆。
政策表述与事项
-/
def check_ff441e9bcb99_26 : Rule := ⟨"", [.encourage], .none, "道路运输企业开发和使用清洁燃料和石油替代燃料车辆，新投入或者更新营运车辆时，优先使用清洁燃料或者石油替代燃料车辆"⟩
theorem rule_ff441e9bcb99_26 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_26 e cs = .matchesText ↔ applies check_ff441e9bcb99_26 e cs :=
  matches_iff check_ff441e9bcb99_26 e cs
example : tests check_ff441e9bcb99_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十七条（节选）　鼓励有条件的城市或者城市之间建设城市轨道交通，合理布局城市公共交通、道路客运交通枢纽，加强与铁路车站、机场之间的有效衔接，提高运输效率。
政策表述与资格
-/
def check_ff441e9bcb99_27 : Rule := ⟨"", [.encourage], .qualification "有条件的", "城市或者城市之间建设城市轨道交通，合理布局城市公共交通、道路客运交通枢纽，加强与铁路车站、机场之间的有效衔接，提高运输效率"⟩
theorem rule_ff441e9bcb99_27 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_27 e cs = .matchesText ↔ applies check_ff441e9bcb99_27 e cs :=
  matches_iff check_ff441e9bcb99_27 e cs
example : tests check_ff441e9bcb99_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十九条（节选）　鼓励和引导农民使用高效节能农业机械产品。
政策表述与事项
-/
def check_ff441e9bcb99_29 : Rule := ⟨"", [.encourage, .guide], .none, "农民使用高效节能农业机械产品"⟩
theorem rule_ff441e9bcb99_29 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_29 e cs = .matchesText ↔ applies check_ff441e9bcb99_29 e cs :=
  matches_iff check_ff441e9bcb99_29 e cs
example : tests check_ff441e9bcb99_29 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十四条（节选）　鼓励企业创新和采用新技术、新工艺、新材料，进行节能技术改造。
政策表述与事项
-/
def check_ff441e9bcb99_44 : Rule := ⟨"", [.encourage], .none, "企业创新和采用新技术、新工艺、新材料，进行节能技术改造"⟩
theorem rule_ff441e9bcb99_44 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_44 e cs = .matchesText ↔ applies check_ff441e9bcb99_44 e cs :=
  matches_iff check_ff441e9bcb99_44 e cs
example : tests check_ff441e9bcb99_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十六条（节选）　鼓励企业参与节能量交易和碳交易，推进节能市场化。
政策表述与事项
-/
def check_ff441e9bcb99_46 : Rule := ⟨"", [.encourage], .none, "企业参与节能量交易和碳交易，推进节能市场化"⟩
theorem rule_ff441e9bcb99_46 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_46 e cs = .matchesText ↔ applies check_ff441e9bcb99_46 e cs :=
  matches_iff check_ff441e9bcb99_46 e cs
example : tests check_ff441e9bcb99_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十九条（节选）　鼓励、支持单位和个人购买和使用能源效率等级较高或者有节能认证标志的用能产品，采用高效照明、高效电机、蓄能设备等节能技术和产品，提高能源利用效率。
政策表述与事项
-/
def check_ff441e9bcb99_49 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人购买和使用能源效率等级较高或者有节能认证标志的用能产品，采用高效照明、高效电机、蓄能设备等节能技术和产品，提高能源利用效率"⟩
theorem rule_ff441e9bcb99_49 (e : Evidence) (cs : List Claim) :
    review check_ff441e9bcb99_49 e cs = .matchesText ↔ applies check_ff441e9bcb99_49 e cs :=
  matches_iff check_ff441e9bcb99_49 e cs
example : tests check_ff441e9bcb99_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十五条（节选）　鼓励茶叶企业开发适销对路的品牌茶系列产品，创新品牌营销方式，拓宽品牌流通渠道，建设品牌忠诚消费群体。
政策表述与事项
-/
def check_4d625032bfb3_35 : Rule := ⟨"", [.encourage], .none, "茶叶企业开发适销对路的品牌茶系列产品，创新品牌营销方式，拓宽品牌流通渠道，建设品牌忠诚消费群体"⟩
theorem rule_4d625032bfb3_35 (e : Evidence) (cs : List Claim) :
    review check_4d625032bfb3_35 e cs = .matchesText ↔ applies check_4d625032bfb3_35 e cs :=
  matches_iff check_4d625032bfb3_35 e cs
example : tests check_4d625032bfb3_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十七条（节选）　鼓励深入挖掘茶叶的生产、生活、生态和文化等价值，促进茶产业发展与非物质文化遗产、民间技艺、乡风民俗、美丽乡村建设深度融合，加强老工艺、老字号、老品种的保护与传承，培育具有文化底蕴的茶产业品牌。
政策表述与事项
-/
def check_4d625032bfb3_37 : Rule := ⟨"", [.encourage], .none, "深入挖掘茶叶的生产、生活、生态和文化等价值，促进茶产业发展与非物质文化遗产、民间技艺、乡风民俗、美丽乡村建设深度融合，加强老工艺、老字号、老品种的保护与传承，培育具有文化底蕴的茶产业品牌"⟩
theorem rule_4d625032bfb3_37 (e : Evidence) (cs : List Claim) :
    review check_4d625032bfb3_37 e cs = .matchesText ↔ applies check_4d625032bfb3_37 e cs :=
  matches_iff check_4d625032bfb3_37 e cs
example : tests check_4d625032bfb3_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第四十二条（节选）　鼓励和支持高等院校、中等职业院校依法开设茶学专业，培育茶产业相关专业人才，促进茶产业人才队伍建设。
政策表述与事项
-/
def check_4d625032bfb3_42 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、中等职业院校依法开设茶学专业，培育茶产业相关专业人才，促进茶产业人才队伍建设"⟩
theorem rule_4d625032bfb3_42 (e : Evidence) (cs : List Claim) :
    review check_4d625032bfb3_42 e cs = .matchesText ↔ applies check_4d625032bfb3_42 e cs :=
  matches_iff check_4d625032bfb3_42 e cs
example : tests check_4d625032bfb3_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第四十三条（节选）　鼓励和支持科研机构、高等院校、中等职业院校和茶叶生产加工经营者联合建立科技创新与成果转化机制，开展茶树种植、产品加工的先进技术、设备的研发和推广。
政策表述与事项
-/
def check_4d625032bfb3_43 : Rule := ⟨"", [.encourage, .support], .none, "科研机构、高等院校、中等职业院校和茶叶生产加工经营者联合建立科技创新与成果转化机制，开展茶树种植、产品加工的先进技术、设备的研发和推广"⟩
theorem rule_4d625032bfb3_43 (e : Evidence) (cs : List Claim) :
    review check_4d625032bfb3_43 e cs = .matchesText ↔ applies check_4d625032bfb3_43 e cs :=
  matches_iff check_4d625032bfb3_43 e cs
example : tests check_4d625032bfb3_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五十三条（节选）　支持培育茶业联合体，采取订单生产、股权合作等方式，建立企业、农业专业合作经济组织、家庭农场、个体种植户等利益联结机制。
政策表述与事项
-/
def check_4d625032bfb3_53 : Rule := ⟨"", [.support], .none, "培育茶业联合体，采取订单生产、股权合作等方式，建立企业、农业专业合作经济组织、家庭农场、个体种植户等利益联结机制"⟩
theorem rule_4d625032bfb3_53 (e : Evidence) (cs : List Claim) :
    review check_4d625032bfb3_53 e cs = .matchesText ↔ applies check_4d625032bfb3_53 e cs :=
  matches_iff check_4d625032bfb3_53 e cs
example : tests check_4d625032bfb3_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第二十四条（节选）　鼓励企业采用新材料、新工艺、新技术，改造和提升传统产业，开展废物处理与资源综合利用。
政策表述与事项
-/
def check_346715be7abf_24 : Rule := ⟨"", [.encourage], .none, "企业采用新材料、新工艺、新技术，改造和提升传统产业，开展废物处理与资源综合利用"⟩
theorem rule_346715be7abf_24 (e : Evidence) (cs : List Claim) :
    review check_346715be7abf_24 e cs = .matchesText ↔ applies check_346715be7abf_24 e cs :=
  matches_iff check_346715be7abf_24 e cs
example : tests check_346715be7abf_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第六十六条（节选）　鼓励建立赤水河流域范围内的市场化生态补偿机制，推动赤水河流域受益主体参与流域生态环境保护。
政策表述与事项
-/
def check_346715be7abf_66 : Rule := ⟨"", [.encourage], .none, "建立赤水河流域范围内的市场化生态补偿机制，推动赤水河流域受益主体参与流域生态环境保护"⟩
theorem rule_346715be7abf_66 (e : Evidence) (cs : List Claim) :
    review check_346715be7abf_66 e cs = .matchesText ↔ applies check_346715be7abf_66 e cs :=
  matches_iff check_346715be7abf_66 e cs
example : tests check_346715be7abf_66 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十二条（节选）　鼓励机关、企业事业单位、学校、住宅区、较大的商业区、旅游景区等通过设置快件集中服务点、自助服务终端等形式，为快件收寄和投递提供便利和安全保障。
政策表述与事项
-/
def check_9f258ebe6e1e_42 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位、学校、住宅区、较大的商业区、旅游景区等通过设置快件集中服务点、自助服务终端等形式，为快件收寄和投递提供便利和安全保障"⟩
theorem rule_9f258ebe6e1e_42 (e : Evidence) (cs : List Claim) :
    review check_9f258ebe6e1e_42 e cs = .matchesText ↔ applies check_9f258ebe6e1e_42 e cs :=
  matches_iff check_9f258ebe6e1e_42 e cs
example : tests check_9f258ebe6e1e_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十三条（节选）　鼓励单位和个人在文化生态保护区建立非物质文化遗产馆和传习所，开展对非物质文化遗产研究，展示非物质文化遗产项目。
政策表述与事项
-/
def check_7fb59c48724e_33 : Rule := ⟨"", [.encourage], .none, "单位和个人在文化生态保护区建立非物质文化遗产馆和传习所，开展对非物质文化遗产研究，展示非物质文化遗产项目"⟩
theorem rule_7fb59c48724e_33 (e : Evidence) (cs : List Claim) :
    review check_7fb59c48724e_33 e cs = .matchesText ↔ applies check_7fb59c48724e_33 e cs :=
  matches_iff check_7fb59c48724e_33 e cs
example : tests check_7fb59c48724e_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十七条（节选）　鼓励、支持单位和个人结合节庆、当地民间习俗等，开展非物质文化遗产代表性项目的展示、展演等活动。
政策表述与事项
-/
def check_7fb59c48724e_37 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人结合节庆、当地民间习俗等，开展非物质文化遗产代表性项目的展示、展演等活动"⟩
theorem rule_7fb59c48724e_37 (e : Evidence) (cs : List Claim) :
    review check_7fb59c48724e_37 e cs = .matchesText ↔ applies check_7fb59c48724e_37 e cs :=
  matches_iff check_7fb59c48724e_37 e cs
example : tests check_7fb59c48724e_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
