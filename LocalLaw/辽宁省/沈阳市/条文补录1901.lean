import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十二条（节选）　鼓励中小企业自主建立或者合作建立科学技术研究开发机构，开展同行业的共性技术研发，提供技术信息、技术咨询、技术转让服务，提升产业技术创新和扩散能力，促进科技成果产业化。
政策表述与事项
-/
def check_47043b4c55d2_22 : Rule := ⟨"", [.encourage], .none, "中小企业自主建立或者合作建立科学技术研究开发机构，开展同行业的共性技术研发，提供技术信息、技术咨询、技术转让服务，提升产业技术创新和扩散能力，促进科技成果产业化"⟩
theorem rule_47043b4c55d2_22 (e : Evidence) (cs : List Claim) :
    review check_47043b4c55d2_22 e cs = .matchesText ↔ applies check_47043b4c55d2_22 e cs :=
  matches_iff check_47043b4c55d2_22 e cs
example : tests check_47043b4c55d2_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十三条（节选）　鼓励中小企业进行技术改造，加快技术升级。
政策表述与事项
-/
def check_47043b4c55d2_23 : Rule := ⟨"", [.encourage], .none, "中小企业进行技术改造，加快技术升级"⟩
theorem rule_47043b4c55d2_23 (e : Evidence) (cs : List Claim) :
    review check_47043b4c55d2_23 e cs = .matchesText ↔ applies check_47043b4c55d2_23 e cs :=
  matches_iff check_47043b4c55d2_23 e cs
example : tests check_47043b4c55d2_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二十四条（节选）　鼓励和引导中小企业加快产业结构调整。
政策表述与事项
-/
def check_47043b4c55d2_24 : Rule := ⟨"", [.encourage, .guide], .none, "中小企业加快产业结构调整"⟩
theorem rule_47043b4c55d2_24 (e : Evidence) (cs : List Claim) :
    review check_47043b4c55d2_24 e cs = .matchesText ↔ applies check_47043b4c55d2_24 e cs :=
  matches_iff check_47043b4c55d2_24 e cs
example : tests check_47043b4c55d2_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第七条（节选）　鼓励企业事业组织、社会团体和个人参与地铁建设、运营和综合开发，其合法权益受法律保护。
政策表述与事项
-/
def check_7cf88e5d32b3_7 : Rule := ⟨"", [.encourage], .none, "企业事业组织、社会团体和个人参与地铁建设、运营和综合开发，其合法权益受法律保护"⟩
theorem rule_7cf88e5d32b3_7 (e : Evidence) (cs : List Claim) :
    review check_7cf88e5d32b3_7 e cs = .matchesText ↔ applies check_7cf88e5d32b3_7 e cs :=
  matches_iff check_7cf88e5d32b3_7 e cs
example : tests check_7cf88e5d32b3_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十九条（节选）　鼓励轨道交通规划保护区范围内或者与轨道交通相邻的其他城市地下空间建设项目，与轨道交通进行整体开发建设。
政策表述与事项
-/
def check_bb6f50f8b131_19 : Rule := ⟨"", [.encourage], .none, "轨道交通规划保护区范围内或者与轨道交通相邻的其他城市地下空间建设项目，与轨道交通进行整体开发建设"⟩
theorem rule_bb6f50f8b131_19 (e : Evidence) (cs : List Claim) :
    review check_bb6f50f8b131_19 e cs = .matchesText ↔ applies check_bb6f50f8b131_19 e cs :=
  matches_iff check_bb6f50f8b131_19 e cs
example : tests check_bb6f50f8b131_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第六条（节选）　鼓励和支持城市绿化科学研究，推广应用先进技术，选育和引进适应本市自然条件、节水耐旱及兼顾冬季绿化美化效果的植物品种，促进绿化科技成果的转化，提高绿化科学技术和艺术水平。
政策表述与事项
-/
def check_a1efe5e31b9a_6 : Rule := ⟨"", [.encourage, .support], .none, "城市绿化科学研究，推广应用先进技术，选育和引进适应本市自然条件、节水耐旱及兼顾冬季绿化美化效果的植物品种，促进绿化科技成果的转化，提高绿化科学技术和艺术水平"⟩
theorem rule_a1efe5e31b9a_6 (e : Evidence) (cs : List Claim) :
    review check_a1efe5e31b9a_6 e cs = .matchesText ↔ applies check_a1efe5e31b9a_6 e cs :=
  matches_iff check_a1efe5e31b9a_6 e cs
example : tests check_a1efe5e31b9a_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第六条（节选）　鼓励和支持城市道路科学技术研究，推广先进技术，提高城市道路管理的科学技术水平。
政策表述与事项
-/
def check_986a460e49dd_6 : Rule := ⟨"", [.encourage, .support], .none, "城市道路科学技术研究，推广先进技术，提高城市道路管理的科学技术水平"⟩
theorem rule_986a460e49dd_6 (e : Evidence) (cs : List Claim) :
    review check_986a460e49dd_6 e cs = .matchesText ↔ applies check_986a460e49dd_6 e cs :=
  matches_iff check_986a460e49dd_6 e cs
example : tests check_986a460e49dd_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十条（节选）　鼓励国内外企业和其他组织以及个人按照城市道路的发展规划，投资建设城市道路。
政策表述与事项
-/
def check_986a460e49dd_10 : Rule := ⟨"", [.encourage], .none, "国内外企业和其他组织以及个人按照城市道路的发展规划，投资建设城市道路"⟩
theorem rule_986a460e49dd_10 (e : Evidence) (cs : List Claim) :
    review check_986a460e49dd_10 e cs = .matchesText ↔ applies check_986a460e49dd_10 e cs :=
  matches_iff check_986a460e49dd_10 e cs
example : tests check_986a460e49dd_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十九条（节选）　鼓励幼儿园与家庭、社区居民委员会、村民委员会合作，面向公众开展多种形式的保育和教育知识宣传、指导等服务。
政策表述与事项
-/
def check_7cc8d1f1f843_19 : Rule := ⟨"", [.encourage], .none, "幼儿园与家庭、社区居民委员会、村民委员会合作，面向公众开展多种形式的保育和教育知识宣传、指导等服务"⟩
theorem rule_7cc8d1f1f843_19 (e : Evidence) (cs : List Claim) :
    review check_7cc8d1f1f843_19 e cs = .matchesText ↔ applies check_7cc8d1f1f843_19 e cs :=
  matches_iff check_7cc8d1f1f843_19 e cs
example : tests check_7cc8d1f1f843_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十一条（节选）　鼓励和支持安全生产科学技术研究和安全生产先进技术的推广应用，提高安全生产水平。
政策表述与事项
-/
def check_0d54bd2d8dd6_11 : Rule := ⟨"", [.encourage, .support], .none, "安全生产科学技术研究和安全生产先进技术的推广应用，提高安全生产水平"⟩
theorem rule_0d54bd2d8dd6_11 (e : Evidence) (cs : List Claim) :
    review check_0d54bd2d8dd6_11 e cs = .matchesText ↔ applies check_0d54bd2d8dd6_11 e cs :=
  matches_iff check_0d54bd2d8dd6_11 e cs
example : tests check_0d54bd2d8dd6_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十一条（节选）　倡导国家机关工作人员、企业事业单位职工和在校学生参加居家养老志愿服务活动。
政策表述与事项
-/
def check_cc39fc899056_11 : Rule := ⟨"", [.advocate], .none, "国家机关工作人员、企业事业单位职工和在校学生参加居家养老志愿服务活动"⟩
theorem rule_cc39fc899056_11 (e : Evidence) (cs : List Claim) :
    review check_cc39fc899056_11 e cs = .matchesText ↔ applies check_cc39fc899056_11 e cs :=
  matches_iff check_cc39fc899056_11 e cs
example : tests check_cc39fc899056_11 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十四条（节选）　鼓励和支持有条件的大中专院校和职业培训机构设立与养老服务业相关的专业和培训项目，建立居家养老服务研发和实训基地，完善养老服务专业人才的培养机制。
政策表述与资格
-/
def check_cc39fc899056_24 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "大中专院校和职业培训机构设立与养老服务业相关的专业和培训项目，建立居家养老服务研发和实训基地，完善养老服务专业人才的培养机制"⟩
theorem rule_cc39fc899056_24 (e : Evidence) (cs : List Claim) :
    review check_cc39fc899056_24 e cs = .matchesText ↔ applies check_cc39fc899056_24 e cs :=
  matches_iff check_cc39fc899056_24 e cs
example : tests check_cc39fc899056_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十四条（节选）　鼓励高等学校、科研院所等专业机构开展志愿服务人才培养和相关理论研究，挖掘志愿服务文化内涵，探索志愿服务文化传播路径，增进志愿服务文化认同。
政策表述与事项
-/
def check_f4a13763b3db_34 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所等专业机构开展志愿服务人才培养和相关理论研究，挖掘志愿服务文化内涵，探索志愿服务文化传播路径，增进志愿服务文化认同"⟩
theorem rule_f4a13763b3db_34 (e : Evidence) (cs : List Claim) :
    review check_f4a13763b3db_34 e cs = .matchesText ↔ applies check_f4a13763b3db_34 e cs :=
  matches_iff check_f4a13763b3db_34 e cs
example : tests check_f4a13763b3db_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第三十八条（节选）　鼓励保险机构开发符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供保险服务。
政策表述与事项
-/
def check_f4a13763b3db_38 : Rule := ⟨"", [.encourage], .none, "保险机构开发符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供保险服务"⟩
theorem rule_f4a13763b3db_38 (e : Evidence) (cs : List Claim) :
    review check_f4a13763b3db_38 e cs = .matchesText ↔ applies check_f4a13763b3db_38 e cs :=
  matches_iff check_f4a13763b3db_38 e cs
example : tests check_f4a13763b3db_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第九条（节选）　鼓励科技计划项目采取公开招标，科技项目实行招标的应通过技术市场进行。
政策表述与事项
-/
def check_9eb3f11d76c3_9 : Rule := ⟨"", [.encourage], .none, "科技计划项目采取公开招标，科技项目实行招标的应通过技术市场进行"⟩
theorem rule_9eb3f11d76c3_9 (e : Evidence) (cs : List Claim) :
    review check_9eb3f11d76c3_9 e cs = .matchesText ↔ applies check_9eb3f11d76c3_9 e cs :=
  matches_iff check_9eb3f11d76c3_9 e cs
example : tests check_9eb3f11d76c3_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第六条（节选）　鼓励控制吸烟协会、控制吸烟志愿者等社会组织和个人通过各种形式，依法参与控制吸烟工作。
政策表述与事项
-/
def check_2b3a1814a6e5_6 : Rule := ⟨"", [.encourage], .none, "控制吸烟协会、控制吸烟志愿者等社会组织和个人通过各种形式，依法参与控制吸烟工作"⟩
theorem rule_2b3a1814a6e5_6 (e : Evidence) (cs : List Claim) :
    review check_2b3a1814a6e5_6 e cs = .matchesText ↔ applies check_2b3a1814a6e5_6 e cs :=
  matches_iff check_2b3a1814a6e5_6 e cs
example : tests check_2b3a1814a6e5_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十三条（节选）　鼓励医疗卫生机构设立戒烟门诊，为吸烟者提供专业的戒烟咨询、诊疗服务。
政策表述与事项
-/
def check_2b3a1814a6e5_13 : Rule := ⟨"", [.encourage], .none, "医疗卫生机构设立戒烟门诊，为吸烟者提供专业的戒烟咨询、诊疗服务"⟩
theorem rule_2b3a1814a6e5_13 (e : Evidence) (cs : List Claim) :
    review check_2b3a1814a6e5_13 e cs = .matchesText ↔ applies check_2b3a1814a6e5_13 e cs :=
  matches_iff check_2b3a1814a6e5_13 e cs
example : tests check_2b3a1814a6e5_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十条（节选）　鼓励研发具有自主知识产权沈阳首版次软件产品，推进软件产品迭代、适配测试和产业化应用。
政策表述与事项
-/
def check_290cf068bc0e_20 : Rule := ⟨"", [.encourage], .none, "研发具有自主知识产权沈阳首版次软件产品，推进软件产品迭代、适配测试和产业化应用"⟩
theorem rule_290cf068bc0e_20 (e : Evidence) (cs : List Claim) :
    review check_290cf068bc0e_20 e cs = .matchesText ↔ applies check_290cf068bc0e_20 e cs :=
  matches_iff check_290cf068bc0e_20 e cs
example : tests check_290cf068bc0e_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十二条（节选）　鼓励第三方机构开展战略咨询、项目策划、股改上市等服务，助力数字产业发展壮大。
政策表述与事项
-/
def check_290cf068bc0e_22 : Rule := ⟨"", [.encourage], .none, "第三方机构开展战略咨询、项目策划、股改上市等服务，助力数字产业发展壮大"⟩
theorem rule_290cf068bc0e_22 (e : Evidence) (cs : List Claim) :
    review check_290cf068bc0e_22 e cs = .matchesText ↔ applies check_290cf068bc0e_22 e cs :=
  matches_iff check_290cf068bc0e_22 e cs
example : tests check_290cf068bc0e_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十三条（节选）　倡导和鼓励公民采取环保低碳的生活方式，节约水、电、气等资源和能源。
政策表述与事项
-/
def check_4d4d502c67ce_13 : Rule := ⟨"", [.advocate, .encourage], .none, "公民采取环保低碳的生活方式，节约水、电、气等资源和能源"⟩
theorem rule_4d4d502c67ce_13 (e : Evidence) (cs : List Claim) :
    review check_4d4d502c67ce_13 e cs = .matchesText ↔ applies check_4d4d502c67ce_13 e cs :=
  matches_iff check_4d4d502c67ce_13 e cs
example : tests check_4d4d502c67ce_13 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十四条（节选）　倡导和鼓励公民适量点餐，文明用餐。
政策表述与事项
-/
def check_4d4d502c67ce_14 : Rule := ⟨"", [.advocate, .encourage], .none, "公民适量点餐，文明用餐"⟩
theorem rule_4d4d502c67ce_14 (e : Evidence) (cs : List Claim) :
    review check_4d4d502c67ce_14 e cs = .matchesText ↔ applies check_4d4d502c67ce_14 e cs :=
  matches_iff check_4d4d502c67ce_14 e cs
example : tests check_4d4d502c67ce_14 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十五条（节选）　倡导和鼓励公民积极参与全民阅读等活动，提高思想道德素质和科学文化素质。
政策表述与事项
-/
def check_4d4d502c67ce_15 : Rule := ⟨"", [.advocate, .encourage], .none, "公民积极参与全民阅读等活动，提高思想道德素质和科学文化素质"⟩
theorem rule_4d4d502c67ce_15 (e : Evidence) (cs : List Claim) :
    review check_4d4d502c67ce_15 e cs = .matchesText ↔ applies check_4d4d502c67ce_15 e cs :=
  matches_iff check_4d4d502c67ce_15 e cs
example : tests check_4d4d502c67ce_15 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十六条（节选）　倡导和鼓励公民采取合法、适当的方式实施见义勇为。
政策表述与事项
-/
def check_4d4d502c67ce_16 : Rule := ⟨"", [.advocate, .encourage], .none, "公民采取合法、适当的方式实施见义勇为"⟩
theorem rule_4d4d502c67ce_16 (e : Evidence) (cs : List Claim) :
    review check_4d4d502c67ce_16 e cs = .matchesText ↔ applies check_4d4d502c67ce_16 e cs :=
  matches_iff check_4d4d502c67ce_16 e cs
example : tests check_4d4d502c67ce_16 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第十七条（节选）　倡导和鼓励公民参加扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善活动。
政策表述与事项
-/
def check_4d4d502c67ce_17 : Rule := ⟨"", [.advocate, .encourage], .none, "公民参加扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善活动"⟩
theorem rule_4d4d502c67ce_17 (e : Evidence) (cs : List Claim) :
    review check_4d4d502c67ce_17 e cs = .matchesText ↔ applies check_4d4d502c67ce_17 e cs :=
  matches_iff check_4d4d502c67ce_17 e cs
example : tests check_4d4d502c67ce_17 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第二十条（节选）　倡导和鼓励公民参加自然灾害、事故灾难或者公共卫生事件发生后的应急救援和处置工作，为需要救助的人员提供必要的帮助。
政策表述与事项
-/
def check_4d4d502c67ce_20 : Rule := ⟨"", [.advocate, .encourage], .none, "公民参加自然灾害、事故灾难或者公共卫生事件发生后的应急救援和处置工作，为需要救助的人员提供必要的帮助"⟩
theorem rule_4d4d502c67ce_20 (e : Evidence) (cs : List Claim) :
    review check_4d4d502c67ce_20 e cs = .matchesText ↔ applies check_4d4d502c67ce_20 e cs :=
  matches_iff check_4d4d502c67ce_20 e cs
example : tests check_4d4d502c67ce_20 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十五条（节选）　倡导社会组织和志愿者为残疾人家庭提供无偿服务。
政策表述与事项
-/
def check_b8507bae058c_25 : Rule := ⟨"", [.advocate], .none, "社会组织和志愿者为残疾人家庭提供无偿服务"⟩
theorem rule_b8507bae058c_25 (e : Evidence) (cs : List Claim) :
    review check_b8507bae058c_25 e cs = .matchesText ↔ applies check_b8507bae058c_25 e cs :=
  matches_iff check_b8507bae058c_25 e cs
example : tests check_b8507bae058c_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第三十八条（节选）　鼓励广播、电视、报纸、电信、网络等媒体播发或者刊登气象防灾减灾公益广告和科普宣传栏目，宣传气象灾害防御法律、法规、规章和科学知识。
政策表述与事项
-/
def check_2fdd046dfc54_38 : Rule := ⟨"", [.encourage], .none, "广播、电视、报纸、电信、网络等媒体播发或者刊登气象防灾减灾公益广告和科普宣传栏目，宣传气象灾害防御法律、法规、规章和科学知识"⟩
theorem rule_2fdd046dfc54_38 (e : Evidence) (cs : List Claim) :
    review check_2fdd046dfc54_38 e cs = .matchesText ↔ applies check_2fdd046dfc54_38 e cs :=
  matches_iff check_2fdd046dfc54_38 e cs
example : tests check_2fdd046dfc54_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第八条（节选）　鼓励和支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品。
政策表述与事项
-/
def check_0c4013472330_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品"⟩
theorem rule_0c4013472330_8 (e : Evidence) (cs : List Claim) :
    review check_0c4013472330_8 e cs = .matchesText ↔ applies check_0c4013472330_8 e cs :=
  matches_iff check_0c4013472330_8 e cs
example : tests check_0c4013472330_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第六条（节选）　鼓励生活垃圾处理先进技术的应用和研发，综合运用焚烧处理、卫生填埋、生化处理、土壤修复等方法处理生活垃圾。
政策表述与事项
-/
def check_06c0477e609c_6 : Rule := ⟨"", [.encourage], .none, "生活垃圾处理先进技术的应用和研发，综合运用焚烧处理、卫生填埋、生化处理、土壤修复等方法处理生活垃圾"⟩
theorem rule_06c0477e609c_6 (e : Evidence) (cs : List Claim) :
    review check_06c0477e609c_6 e cs = .matchesText ↔ applies check_06c0477e609c_6 e cs :=
  matches_iff check_06c0477e609c_6 e cs
example : tests check_06c0477e609c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第九条（节选）　鼓励和支持产业园区按照国家和省授权，在知识产权保护和促进的体制机制、政策措施、公共服务、信用评价等方面进行探索创新，发挥引领示范作用。
政策表述与事项
-/
def check_e39de1ad2ede_9 : Rule := ⟨"", [.encourage, .support], .none, "产业园区按照国家和省授权，在知识产权保护和促进的体制机制、政策措施、公共服务、信用评价等方面进行探索创新，发挥引领示范作用"⟩
theorem rule_e39de1ad2ede_9 (e : Evidence) (cs : List Claim) :
    review check_e39de1ad2ede_9 e cs = .matchesText ↔ applies check_e39de1ad2ede_9 e cs :=
  matches_iff check_e39de1ad2ede_9 e cs
example : tests check_e39de1ad2ede_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十二条（节选）　鼓励企业、高等院校、科研机构和其他社会组织参与标准制定，将自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准和团体标准，促进知识产权与标准融合创新。
政策表述与事项
-/
def check_e39de1ad2ede_32 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构和其他社会组织参与标准制定，将自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准和团体标准，促进知识产权与标准融合创新"⟩
theorem rule_e39de1ad2ede_32 (e : Evidence) (cs : List Claim) :
    review check_e39de1ad2ede_32 e cs = .matchesText ↔ applies check_e39de1ad2ede_32 e cs :=
  matches_iff check_e39de1ad2ede_32 e cs
example : tests check_e39de1ad2ede_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第三十九条（节选）　鼓励企业设立首席知识产权官，全面负责本单位知识产权战略规划、制度建设、风险防控和运营转化工作，协调处理重大知识产权纠纷，并直接参与企业重大经营决策，发挥知识产权在创新发展中的核心保障作用。
政策表述与事项
-/
def check_e39de1ad2ede_39 : Rule := ⟨"", [.encourage], .none, "企业设立首席知识产权官，全面负责本单位知识产权战略规划、制度建设、风险防控和运营转化工作，协调处理重大知识产权纠纷，并直接参与企业重大经营决策，发挥知识产权在创新发展中的核心保障作用"⟩
theorem rule_e39de1ad2ede_39 (e : Evidence) (cs : List Claim) :
    review check_e39de1ad2ede_39 e cs = .matchesText ↔ applies check_e39de1ad2ede_39 e cs :=
  matches_iff check_e39de1ad2ede_39 e cs
example : tests check_e39de1ad2ede_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第二十条（节选）　鼓励市场信用信息提供或者采集单位按照约定向公共信用信息共享平台提供市场信用信息，并对其提供的市场信用信息的合法性、真实性、准确性负责。
政策表述与事项
-/
def check_7964b1f8de6f_20 : Rule := ⟨"", [.encourage], .none, "市场信用信息提供或者采集单位按照约定向公共信用信息共享平台提供市场信用信息，并对其提供的市场信用信息的合法性、真实性、准确性负责"⟩
theorem rule_7964b1f8de6f_20 (e : Evidence) (cs : List Claim) :
    review check_7964b1f8de6f_20 e cs = .matchesText ↔ applies check_7964b1f8de6f_20 e cs :=
  matches_iff check_7964b1f8de6f_20 e cs
example : tests check_7964b1f8de6f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第三十三条（节选）　鼓励行业协会、商会加强行业信用建设，依据组织章程等实施守信激励和失信惩戒措施。
政策表述与事项
-/
def check_7964b1f8de6f_33 : Rule := ⟨"", [.encourage], .none, "行业协会、商会加强行业信用建设，依据组织章程等实施守信激励和失信惩戒措施"⟩
theorem rule_7964b1f8de6f_33 (e : Evidence) (cs : List Claim) :
    review check_7964b1f8de6f_33 e cs = .matchesText ↔ applies check_7964b1f8de6f_33 e cs :=
  matches_iff check_7964b1f8de6f_33 e cs
example : tests check_7964b1f8de6f_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十四条（节选）　鼓励科技、教育工作者从事科普作品创作，宣传科学知识，传授科学技术与方法，担任中小学专题研究活动的指导教师。
政策表述与事项
-/
def check_8911e70accc4_24 : Rule := ⟨"", [.encourage], .none, "科技、教育工作者从事科普作品创作，宣传科学知识，传授科学技术与方法，担任中小学专题研究活动的指导教师"⟩
theorem rule_8911e70accc4_24 (e : Evidence) (cs : List Claim) :
    review check_8911e70accc4_24 e cs = .matchesText ↔ applies check_8911e70accc4_24 e cs :=
  matches_iff check_8911e70accc4_24 e cs
example : tests check_8911e70accc4_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第三十二条（节选）　各级人民政府鼓励国内外组织和个人兴建、联建科普设施，捐助资金，发展科普事业。
政策表述与事项
-/
def check_8911e70accc4_32 : Rule := ⟨"各级人民政府", [.encourage], .none, "国内外组织和个人兴建、联建科普设施，捐助资金，发展科普事业"⟩
theorem rule_8911e70accc4_32 (e : Evidence) (cs : List Claim) :
    review check_8911e70accc4_32 e cs = .matchesText ↔ applies check_8911e70accc4_32 e cs :=
  matches_iff check_8911e70accc4_32 e cs
example : tests check_8911e70accc4_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四条（节选）　鼓励科学技术研究开发，推动应用科学技术改造提升传统产业、发展高新技术产业和社会事业，支撑实现碳达峰碳中和目标，催生新发展动能，实现高质量发展。
政策表述与事项
-/
def check_c66ead70a2b7_4 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发，推动应用科学技术改造提升传统产业、发展高新技术产业和社会事业，支撑实现碳达峰碳中和目标，催生新发展动能，实现高质量发展"⟩
theorem rule_c66ead70a2b7_4 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_4 e cs = .matchesText ↔ applies check_c66ead70a2b7_4 e cs :=
  matches_iff check_c66ead70a2b7_4 e cs
example : tests check_c66ead70a2b7_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第二十一条（节选）　鼓励和引导科学技术研究开发机构、高等学校按照先使用后付费方式将科技成果许可给中小微企业使用。
政策表述与事项
-/
def check_c66ead70a2b7_21 : Rule := ⟨"", [.encourage, .guide], .none, "科学技术研究开发机构、高等学校按照先使用后付费方式将科技成果许可给中小微企业使用"⟩
theorem rule_c66ead70a2b7_21 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_21 e cs = .matchesText ↔ applies check_c66ead70a2b7_21 e cs :=
  matches_iff check_c66ead70a2b7_21 e cs
example : tests check_c66ead70a2b7_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十条（节选）　鼓励多元投资设立的新型研发机构制定现代化管理制度，实行理事会、董事会决策制和院长、所长、总经理负责制，根据法律法规和出资方协议制定章程，依照章程管理运行。
政策表述与事项
-/
def check_c66ead70a2b7_30 : Rule := ⟨"", [.encourage], .none, "多元投资设立的新型研发机构制定现代化管理制度，实行理事会、董事会决策制和院长、所长、总经理负责制，根据法律法规和出资方协议制定章程，依照章程管理运行"⟩
theorem rule_c66ead70a2b7_30 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_30 e cs = .matchesText ↔ applies check_c66ead70a2b7_30 e cs :=
  matches_iff check_c66ead70a2b7_30 e cs
example : tests check_c66ead70a2b7_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十四条（节选）　支持用人单位结合实际制定培养拔尖青年创新人才具体措施，完善青年科技人才培养计划，全面提升青年科技人才队伍的科技创新能力。
政策表述与事项
-/
def check_c66ead70a2b7_34 : Rule := ⟨"", [.support], .none, "用人单位结合实际制定培养拔尖青年创新人才具体措施，完善青年科技人才培养计划，全面提升青年科技人才队伍的科技创新能力"⟩
theorem rule_c66ead70a2b7_34 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_34 e cs = .matchesText ↔ applies check_c66ead70a2b7_34 e cs :=
  matches_iff check_c66ead70a2b7_34 e cs
example : tests check_c66ead70a2b7_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第三十五条（节选）　鼓励在国外工作的科学技术人员回本市创新创业，吸引外籍人才来本市从事科技创新工作。
政策表述与事项
-/
def check_c66ead70a2b7_35 : Rule := ⟨"", [.encourage], .none, "在国外工作的科学技术人员回本市创新创业，吸引外籍人才来本市从事科技创新工作"⟩
theorem rule_c66ead70a2b7_35 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_35 e cs = .matchesText ↔ applies check_c66ead70a2b7_35 e cs :=
  matches_iff check_c66ead70a2b7_35 e cs
example : tests check_c66ead70a2b7_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十二条（节选）　鼓励科学技术研究开发机构、高等学校、科学技术社会团体、企业和科学技术人员等通过参与和发起国际科技交流活动、共建研究开发和技术服务机构、承担政府间国际科技合作重点项目和国际援助项目等方式参与全球科技创新合作。
政策表述与事项
-/
def check_c66ead70a2b7_42 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、科学技术社会团体、企业和科学技术人员等通过参与和发起国际科技交流活动、共建研究开发和技术服务机构、承担政府间国际科技合作重点项目和国际援助项目等方式参与全球科技创新合作"⟩
theorem rule_c66ead70a2b7_42 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_42 e cs = .matchesText ↔ applies check_c66ead70a2b7_42 e cs :=
  matches_iff check_c66ead70a2b7_42 e cs
example : tests check_c66ead70a2b7_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十六条（节选）　鼓励金融机构开展创新积分贷款、信用贷款、知识产权质押贷款、股权质押贷款、投贷联动等业务，服务企业技术创新。
政策表述与事项
-/
def check_c66ead70a2b7_46 : Rule := ⟨"", [.encourage], .none, "金融机构开展创新积分贷款、信用贷款、知识产权质押贷款、股权质押贷款、投贷联动等业务，服务企业技术创新"⟩
theorem rule_c66ead70a2b7_46 (e : Evidence) (cs : List Claim) :
    review check_c66ead70a2b7_46 e cs = .matchesText ↔ applies check_c66ead70a2b7_46 e cs :=
  matches_iff check_c66ead70a2b7_46 e cs
example : tests check_c66ead70a2b7_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
