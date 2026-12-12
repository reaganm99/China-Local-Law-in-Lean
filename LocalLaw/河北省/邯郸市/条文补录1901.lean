import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十七条（节选）　鼓励在保护和传承的基础上，对历史文化名城、名镇、名村和传统村落进行合理利用，促进历史文化遗产创造性转化和创新性发展，统筹各类业态，推动具有地方特色的文化产业发展。
政策表述与事项
-/
def check_35a9ae37604f_37 : Rule := ⟨"", [.encourage], .none, "在保护和传承的基础上，对历史文化名城、名镇、名村和传统村落进行合理利用，促进历史文化遗产创造性转化和创新性发展，统筹各类业态，推动具有地方特色的文化产业发展"⟩
theorem rule_35a9ae37604f_37 (e : Evidence) (cs : List Claim) :
    review check_35a9ae37604f_37 e cs = .matchesText ↔ applies check_35a9ae37604f_37 e cs :=
  matches_iff check_35a9ae37604f_37 e cs
example : tests check_35a9ae37604f_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十八条（节选）　鼓励物质文化遗产和非物质文化遗产保护相结合，在历史文化名城、名镇、名村和传统村落等保护范围内，依照有关规定设立民间美术、曲艺、杂技、手工技艺和传统武术等当地非物质文化代表性项目展演、传习场所。
政策表述与事项
-/
def check_35a9ae37604f_38 : Rule := ⟨"", [.encourage], .none, "物质文化遗产和非物质文化遗产保护相结合，在历史文化名城、名镇、名村和传统村落等保护范围内，依照有关规定设立民间美术、曲艺、杂技、手工技艺和传统武术等当地非物质文化代表性项目展演、传习场所"⟩
theorem rule_35a9ae37604f_38 (e : Evidence) (cs : List Claim) :
    review check_35a9ae37604f_38 e cs = .matchesText ↔ applies check_35a9ae37604f_38 e cs :=
  matches_iff check_35a9ae37604f_38 e cs
example : tests check_35a9ae37604f_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三十九条（节选）　鼓励高等院校、科研机构等利用专业优势和资源，通过课题研究、学研结合、设立研究站点或者实习基地等多种方式，参与历史文化名城、名镇、名村和传统村落的保护利用。
政策表述与事项
-/
def check_35a9ae37604f_39 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构等利用专业优势和资源，通过课题研究、学研结合、设立研究站点或者实习基地等多种方式，参与历史文化名城、名镇、名村和传统村落的保护利用"⟩
theorem rule_35a9ae37604f_39 (e : Evidence) (cs : List Claim) :
    review check_35a9ae37604f_39 e cs = .matchesText ↔ applies check_35a9ae37604f_39 e cs :=
  matches_iff check_35a9ae37604f_39 e cs
example : tests check_35a9ae37604f_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第四十条（节选）　鼓励和支持志愿服务组织和志愿者利用自身优势，以多种形式开展历史文化名城、名镇、名村和传统村落保护、利用、宣传、监督等方面的公益活动。
政策表述与事项
-/
def check_35a9ae37604f_40 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务组织和志愿者利用自身优势，以多种形式开展历史文化名城、名镇、名村和传统村落保护、利用、宣传、监督等方面的公益活动"⟩
theorem rule_35a9ae37604f_40 (e : Evidence) (cs : List Claim) :
    review check_35a9ae37604f_40 e cs = .matchesText ↔ applies check_35a9ae37604f_40 e cs :=
  matches_iff check_35a9ae37604f_40 e cs
example : tests check_35a9ae37604f_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第六条（节选）　支持和鼓励运营企业使用新能源汽车，加快新能源供给设施建设。
政策表述与事项
-/
def check_ff77a28c0f33_6 : Rule := ⟨"", [.support, .encourage], .none, "运营企业使用新能源汽车，加快新能源供给设施建设"⟩
theorem rule_ff77a28c0f33_6 (e : Evidence) (cs : List Claim) :
    review check_ff77a28c0f33_6 e cs = .matchesText ↔ applies check_ff77a28c0f33_6 e cs :=
  matches_iff check_ff77a28c0f33_6 e cs
example : tests check_ff77a28c0f33_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第七条（节选）　鼓励推广应用新技术、新能源、新装备，逐步淘汰高污染、高能耗、高排放的运营车辆和设施。
政策表述与事项
-/
def check_ff77a28c0f33_7 : Rule := ⟨"", [.encourage], .none, "推广应用新技术、新能源、新装备，逐步淘汰高污染、高能耗、高排放的运营车辆和设施"⟩
theorem rule_ff77a28c0f33_7 (e : Evidence) (cs : List Claim) :
    review check_ff77a28c0f33_7 e cs = .matchesText ↔ applies check_ff77a28c0f33_7 e cs :=
  matches_iff check_ff77a28c0f33_7 e cs
example : tests check_ff77a28c0f33_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十三条（节选）　鼓励国有企业整合资源、盘活资产，参与实施城市更新项目，加强与社会资本合作，建立健全城市更新基金。
政策表述与事项
-/
def check_6e7ba13f4f1d_43 : Rule := ⟨"", [.encourage], .none, "国有企业整合资源、盘活资产，参与实施城市更新项目，加强与社会资本合作，建立健全城市更新基金"⟩
theorem rule_6e7ba13f4f1d_43 (e : Evidence) (cs : List Claim) :
    review check_6e7ba13f4f1d_43 e cs = .matchesText ↔ applies check_6e7ba13f4f1d_43 e cs :=
  matches_iff check_6e7ba13f4f1d_43 e cs
example : tests check_6e7ba13f4f1d_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第十二条（节选）　鼓励利用庭院、空地种植花草树木，提倡发展垂直绿化、阳台绿化、屋顶绿化。
政策表述与事项
-/
def check_1639ddf492bc_12 : Rule := ⟨"", [.encourage], .none, "利用庭院、空地种植花草树木，提倡发展垂直绿化、阳台绿化、屋顶绿化"⟩
theorem rule_1639ddf492bc_12 (e : Evidence) (cs : List Claim) :
    review check_1639ddf492bc_12 e cs = .matchesText ↔ applies check_1639ddf492bc_12 e cs :=
  matches_iff check_1639ddf492bc_12 e cs
example : tests check_1639ddf492bc_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十条（节选）　鼓励教育、科技、文化旅游、卫生健康、农业农村、交通运输、社会保障、生态环境等机关、团体、企业事业单位、社会组织和医院、学校、文化馆、科技馆等公共服务机构利用专业优势成立专业志愿服务组织，进行专业培训，开展专业志愿服务活动。
政策表述与事项
-/
def check_b4b6f1ff7d0c_10 : Rule := ⟨"", [.encourage], .none, "教育、科技、文化旅游、卫生健康、农业农村、交通运输、社会保障、生态环境等机关、团体、企业事业单位、社会组织和医院、学校、文化馆、科技馆等公共服务机构利用专业优势成立专业志愿服务组织，进行专业培训，开展专业志愿服务活动"⟩
theorem rule_b4b6f1ff7d0c_10 (e : Evidence) (cs : List Claim) :
    review check_b4b6f1ff7d0c_10 e cs = .matchesText ↔ applies check_b4b6f1ff7d0c_10 e cs :=
  matches_iff check_b4b6f1ff7d0c_10 e cs
example : tests check_b4b6f1ff7d0c_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第十九条（节选）　鼓励志愿者将其身份信息、服务技能、服务时间、联系方式等个人基本信息，通过志愿服务管理平台登记注册，成为注册志愿者。
政策表述与事项
-/
def check_b4b6f1ff7d0c_19 : Rule := ⟨"", [.encourage], .none, "志愿者将其身份信息、服务技能、服务时间、联系方式等个人基本信息，通过志愿服务管理平台登记注册，成为注册志愿者"⟩
theorem rule_b4b6f1ff7d0c_19 (e : Evidence) (cs : List Claim) :
    review check_b4b6f1ff7d0c_19 e cs = .matchesText ↔ applies check_b4b6f1ff7d0c_19 e cs :=
  matches_iff check_b4b6f1ff7d0c_19 e cs
example : tests check_b4b6f1ff7d0c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第二十一条（节选）　鼓励和支持老党员、老干部、老模范、老教师、老战士等发挥自身优势，积极开展、参与志愿服务活动。
政策表述与事项
-/
def check_b4b6f1ff7d0c_21 : Rule := ⟨"", [.encourage, .support], .none, "老党员、老干部、老模范、老教师、老战士等发挥自身优势，积极开展、参与志愿服务活动"⟩
theorem rule_b4b6f1ff7d0c_21 (e : Evidence) (cs : List Claim) :
    review check_b4b6f1ff7d0c_21 e cs = .matchesText ↔ applies check_b4b6f1ff7d0c_21 e cs :=
  matches_iff check_b4b6f1ff7d0c_21 e cs
example : tests check_b4b6f1ff7d0c_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十五条（节选）　引导、鼓励村民建设使用电能、太阳能、天然气、沼气等清洁能源的炊事和取暖设施，推广使用环保炉具。
政策表述与事项
-/
def check_77217e2e99d3_25 : Rule := ⟨"", [.guide, .encourage], .none, "村民建设使用电能、太阳能、天然气、沼气等清洁能源的炊事和取暖设施，推广使用环保炉具"⟩
theorem rule_77217e2e99d3_25 (e : Evidence) (cs : List Claim) :
    review check_77217e2e99d3_25 e cs = .matchesText ↔ applies check_77217e2e99d3_25 e cs :=
  matches_iff check_77217e2e99d3_25 e cs
example : tests check_77217e2e99d3_25 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十六条（节选）　鼓励和支持农民个人、联户、专业队、企业事业单位等采取承包、入股、租赁或按有关规定购买荒山、荒沟、荒坡、荒滩、荒沙使用权等多种形式，治理水土流失。
政策表述与事项
-/
def check_77b68d9072af_16 : Rule := ⟨"", [.encourage, .support], .none, "农民个人、联户、专业队、企业事业单位等采取承包、入股、租赁或按有关规定购买荒山、荒沟、荒坡、荒滩、荒沙使用权等多种形式，治理水土流失"⟩
theorem rule_77b68d9072af_16 (e : Evidence) (cs : List Claim) :
    review check_77b68d9072af_16 e cs = .matchesText ↔ applies check_77b68d9072af_16 e cs :=
  matches_iff check_77b68d9072af_16 e cs
example : tests check_77b68d9072af_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十二条（节选）　鼓励一水多用，提倡分质供水。
政策表述与事项
-/
def check_f0d16e0372f3_22 : Rule := ⟨"", [.encourage], .none, "一水多用，提倡分质供水"⟩
theorem rule_f0d16e0372f3_22 (e : Evidence) (cs : List Claim) :
    review check_f0d16e0372f3_22 e cs = .matchesText ↔ applies check_f0d16e0372f3_22 e cs :=
  matches_iff check_f0d16e0372f3_22 e cs
example : tests check_f0d16e0372f3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第七条（节选）　鼓励电梯行业协会等社会组织参与电梯安全监督管理工作，建立行业自律机制，开展自我声明和服务质量公开承诺，提供电梯安全培训、宣传教育、咨询等服务。
政策表述与事项
-/
def check_27b225a0a9f6_7 : Rule := ⟨"", [.encourage], .none, "电梯行业协会等社会组织参与电梯安全监督管理工作，建立行业自律机制，开展自我声明和服务质量公开承诺，提供电梯安全培训、宣传教育、咨询等服务"⟩
theorem rule_27b225a0a9f6_7 (e : Evidence) (cs : List Claim) :
    review check_27b225a0a9f6_7 e cs = .matchesText ↔ applies check_27b225a0a9f6_7 e cs :=
  matches_iff check_27b225a0a9f6_7 e cs
example : tests check_27b225a0a9f6_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第二十六条（节选）　鼓励和支持磁州窑陶瓷文创产品的研发和创意设计，加强各类工艺、美术、设计等相关专业人才与陶瓷企业的产学研联合，通过融合现代技术、现代设计和其他工艺美术技艺等方法，促进地方特色历史文化和科技、时尚等现代元素融入陶瓷产品，丰富磁州窑传统工艺和烧制技艺。
政策表述与事项
-/
def check_d3dc80683c58_26 : Rule := ⟨"", [.encourage, .support], .none, "磁州窑陶瓷文创产品的研发和创意设计，加强各类工艺、美术、设计等相关专业人才与陶瓷企业的产学研联合，通过融合现代技术、现代设计和其他工艺美术技艺等方法，促进地方特色历史文化和科技、时尚等现代元素融入陶瓷产品，丰富磁州窑传统工艺和烧制技艺"⟩
theorem rule_d3dc80683c58_26 (e : Evidence) (cs : List Claim) :
    review check_d3dc80683c58_26 e cs = .matchesText ↔ applies check_d3dc80683c58_26 e cs :=
  matches_iff check_d3dc80683c58_26 e cs
example : tests check_d3dc80683c58_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
