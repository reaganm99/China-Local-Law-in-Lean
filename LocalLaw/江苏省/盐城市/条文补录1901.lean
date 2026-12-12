import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五条（节选）　鼓励中韩（盐城）产业园、省级以上开发区和高新区、合作园区等功能区加大改革力度，在法治框架内先行先试优化营商环境举措。
政策表述与事项
-/
def check_6933ba02e798_5 : Rule := ⟨"", [.encourage], .none, "中韩（盐城）产业园、省级以上开发区和高新区、合作园区等功能区加大改革力度，在法治框架内先行先试优化营商环境举措"⟩
theorem rule_6933ba02e798_5 (e : Evidence) (cs : List Claim) :
    review check_6933ba02e798_5 e cs = .matchesText ↔ applies check_6933ba02e798_5 e cs :=
  matches_iff check_6933ba02e798_5 e cs
example : tests check_6933ba02e798_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十三条（节选）　引导和支持经营主体在符合国土空间规划的前提下，参与低效用地再开发。
政策表述与事项
-/
def check_6933ba02e798_13 : Rule := ⟨"", [.guide, .support], .none, "经营主体在符合国土空间规划的前提下，参与低效用地再开发"⟩
theorem rule_6933ba02e798_13 (e : Evidence) (cs : List Claim) :
    review check_6933ba02e798_13 e cs = .matchesText ↔ applies check_6933ba02e798_13 e cs :=
  matches_iff check_6933ba02e798_13 e cs
example : tests check_6933ba02e798_13 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十五条（节选）　引导企业加强与高等学校、科研院所开展知识产权转化运用合作，促进知识产权成果转化。
政策表述与事项
-/
def check_6933ba02e798_15 : Rule := ⟨"", [.guide], .none, "企业加强与高等学校、科研院所开展知识产权转化运用合作，促进知识产权成果转化"⟩
theorem rule_6933ba02e798_15 (e : Evidence) (cs : List Claim) :
    review check_6933ba02e798_15 e cs = .matchesText ↔ applies check_6933ba02e798_15 e cs :=
  matches_iff check_6933ba02e798_15 e cs
example : tests check_6933ba02e798_15 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十三条（节选）　鼓励和支持行业协会商会搭建各类产业对接交流平台，举办具有影响力的活动，参与招商引资、人才引进等工作。
政策表述与事项
-/
def check_6933ba02e798_23 : Rule := ⟨"", [.encourage, .support], .none, "行业协会商会搭建各类产业对接交流平台，举办具有影响力的活动，参与招商引资、人才引进等工作"⟩
theorem rule_6933ba02e798_23 (e : Evidence) (cs : List Claim) :
    review check_6933ba02e798_23 e cs = .matchesText ↔ applies check_6933ba02e798_23 e cs :=
  matches_iff check_6933ba02e798_23 e cs
example : tests check_6933ba02e798_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十八条（节选）　鼓励统筹开发区、高新区、园区生活用地指标，合理布局工业邻里中心，集中配备行政办公、商务、生活服务、租赁住房、绿地等公共配套和服务设施。
政策表述与事项
-/
def check_6933ba02e798_48 : Rule := ⟨"", [.encourage], .none, "统筹开发区、高新区、园区生活用地指标，合理布局工业邻里中心，集中配备行政办公、商务、生活服务、租赁住房、绿地等公共配套和服务设施"⟩
theorem rule_6933ba02e798_48 (e : Evidence) (cs : List Claim) :
    review check_6933ba02e798_48 e cs = .matchesText ↔ applies check_6933ba02e798_48 e cs :=
  matches_iff check_6933ba02e798_48 e cs
example : tests check_6933ba02e798_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十二条（节选）　鼓励老年人在自愿和量力的情况下，发挥知识、技能、经验、品德等方面的专长和作用，参与经济、政治、文化和社会建设等相关工作。
政策表述与事项
-/
def check_b2f8fe3a0bd9_12 : Rule := ⟨"", [.encourage], .none, "老年人在自愿和量力的情况下，发挥知识、技能、经验、品德等方面的专长和作用，参与经济、政治、文化和社会建设等相关工作"⟩
theorem rule_b2f8fe3a0bd9_12 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_12 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_12 e cs :=
  matches_iff check_b2f8fe3a0bd9_12 e cs
example : tests check_b2f8fe3a0bd9_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十四条（节选）　鼓励、支持国家机关、企业事业单位和社会组织利用本单位场所、设施，为老年人提供就餐、文化、娱乐、健身等服务。
政策表述与事项
-/
def check_b2f8fe3a0bd9_24 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和社会组织利用本单位场所、设施，为老年人提供就餐、文化、娱乐、健身等服务"⟩
theorem rule_b2f8fe3a0bd9_24 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_24 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_24 e cs :=
  matches_iff check_b2f8fe3a0bd9_24 e cs
example : tests check_b2f8fe3a0bd9_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十五条（节选）　鼓励养老服务组织按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_b2f8fe3a0bd9_25 : Rule := ⟨"", [.encourage], .none, "养老服务组织按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务"⟩
theorem rule_b2f8fe3a0bd9_25 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_25 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_25 e cs :=
  matches_iff check_b2f8fe3a0bd9_25 e cs
example : tests check_b2f8fe3a0bd9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十六条（节选）　支持为老年人提供家庭适老化改造、适老性产品安装、康复辅助器具配备和使用指导，以及安装必要的一键呼叫、信息传输和安全监控等智慧养老设备等服务。
政策表述与事项
-/
def check_b2f8fe3a0bd9_26 : Rule := ⟨"", [.support], .none, "为老年人提供家庭适老化改造、适老性产品安装、康复辅助器具配备和使用指导，以及安装必要的一键呼叫、信息传输和安全监控等智慧养老设备等服务"⟩
theorem rule_b2f8fe3a0bd9_26 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_26 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_26 e cs :=
  matches_iff check_b2f8fe3a0bd9_26 e cs
example : tests check_b2f8fe3a0bd9_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三十七条（节选）　鼓励村民委员会、集体经济组织或者村民小组将闲置厂房、公共设施、集体用房等，改建为养老机构、老年活动中心等农村养老服务设施。
政策表述与事项
-/
def check_b2f8fe3a0bd9_37 : Rule := ⟨"", [.encourage], .none, "村民委员会、集体经济组织或者村民小组将闲置厂房、公共设施、集体用房等，改建为养老机构、老年活动中心等农村养老服务设施"⟩
theorem rule_b2f8fe3a0bd9_37 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_37 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_37 e cs :=
  matches_iff check_b2f8fe3a0bd9_37 e cs
example : tests check_b2f8fe3a0bd9_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十条（节选）　鼓励乡村医生、农村养老服务机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导。
政策表述与事项
-/
def check_b2f8fe3a0bd9_40 : Rule := ⟨"", [.encourage], .none, "乡村医生、农村养老服务机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导"⟩
theorem rule_b2f8fe3a0bd9_40 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_40 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_40 e cs :=
  matches_iff check_b2f8fe3a0bd9_40 e cs
example : tests check_b2f8fe3a0bd9_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十九条（节选）　支持中医医疗和预防保健延伸到社区，为居家老年人服务。
政策表述与事项
-/
def check_b2f8fe3a0bd9_49 : Rule := ⟨"", [.support], .none, "中医医疗和预防保健延伸到社区，为居家老年人服务"⟩
theorem rule_b2f8fe3a0bd9_49 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_49 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_49 e cs :=
  matches_iff check_b2f8fe3a0bd9_49 e cs
example : tests check_b2f8fe3a0bd9_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十一条（节选）　支持高等院校、职业学校设置养老服务、康复护理等专业，扩大养老服务专业招生规模。
政策表述与事项
-/
def check_b2f8fe3a0bd9_51 : Rule := ⟨"", [.support], .none, "高等院校、职业学校设置养老服务、康复护理等专业，扩大养老服务专业招生规模"⟩
theorem rule_b2f8fe3a0bd9_51 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_51 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_51 e cs :=
  matches_iff check_b2f8fe3a0bd9_51 e cs
example : tests check_b2f8fe3a0bd9_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十九条（节选）　支持企业加大研发设计和智能制造力度，开发更多适合老年人需求的康复辅助器具产品；
政策表述与事项
-/
def check_b2f8fe3a0bd9_59 : Rule := ⟨"", [.support], .none, "企业加大研发设计和智能制造力度，开发更多适合老年人需求的康复辅助器具产品"⟩
theorem rule_b2f8fe3a0bd9_59 (e : Evidence) (cs : List Claim) :
    review check_b2f8fe3a0bd9_59 e cs = .matchesText ↔ applies check_b2f8fe3a0bd9_59 e cs :=
  matches_iff check_b2f8fe3a0bd9_59 e cs
example : tests check_b2f8fe3a0bd9_59 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十一条（节选）　鼓励、引导和支持农业经营主体采用秸秆机械化还田。
政策表述与事项
-/
def check_d2944538e56a_11 : Rule := ⟨"", [.encourage, .guide, .support], .none, "农业经营主体采用秸秆机械化还田"⟩
theorem rule_d2944538e56a_11 (e : Evidence) (cs : List Claim) :
    review check_d2944538e56a_11 e cs = .matchesText ↔ applies check_d2944538e56a_11 e cs :=
  matches_iff check_d2944538e56a_11 e cs
example : tests check_d2944538e56a_11 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十二条（节选）　鼓励和引导企业、家庭使用秸秆资源。
政策表述与事项
-/
def check_d2944538e56a_12 : Rule := ⟨"", [.encourage, .guide], .none, "企业、家庭使用秸秆资源"⟩
theorem rule_d2944538e56a_12 (e : Evidence) (cs : List Claim) :
    review check_d2944538e56a_12 e cs = .matchesText ↔ applies check_d2944538e56a_12 e cs :=
  matches_iff check_d2944538e56a_12 e cs
example : tests check_d2944538e56a_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十五条（节选）　鼓励发展以秸秆为原料的建筑材料、包装材料、餐具等产品生产，减少木材使用。
政策表述与事项
-/
def check_d2944538e56a_15 : Rule := ⟨"", [.encourage], .none, "发展以秸秆为原料的建筑材料、包装材料、餐具等产品生产，减少木材使用"⟩
theorem rule_d2944538e56a_15 (e : Evidence) (cs : List Claim) :
    review check_d2944538e56a_15 e cs = .matchesText ↔ applies check_d2944538e56a_15 e cs :=
  matches_iff check_d2944538e56a_15 e cs
example : tests check_d2944538e56a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十二条（节选）　倡导移风易俗、理性消费，抵制铺张浪费、盲目攀比等陋习。
政策表述与事项
-/
def check_fed31ad9f2e7_12 : Rule := ⟨"", [.advocate], .none, "移风易俗、理性消费，抵制铺张浪费、盲目攀比等陋习"⟩
theorem rule_fed31ad9f2e7_12 (e : Evidence) (cs : List Claim) :
    review check_fed31ad9f2e7_12 e cs = .matchesText ↔ applies check_fed31ad9f2e7_12 e cs :=
  matches_iff check_fed31ad9f2e7_12 e cs
example : tests check_fed31ad9f2e7_12 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第八条（节选）　鼓励研究、推广、应用城乡规划先进技术，推进城乡规划标准化、信息化建设，提高城乡规划的科技水平和管理效能。
政策表述与事项
-/
def check_28c886dec12c_8 : Rule := ⟨"", [.encourage], .none, "研究、推广、应用城乡规划先进技术，推进城乡规划标准化、信息化建设，提高城乡规划的科技水平和管理效能"⟩
theorem rule_28c886dec12c_8 (e : Evidence) (cs : List Claim) :
    review check_28c886dec12c_8 e cs = .matchesText ↔ applies check_28c886dec12c_8 e cs :=
  matches_iff check_28c886dec12c_8 e cs
example : tests check_28c886dec12c_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第八条（节选）　鼓励和支持生产经营单位推广应用安全生产新工艺、新技术、新材料、新装备，运用互联网、物联网等现代科学技术提高安全生产技术水平，培育和发展安全评估认证、安全检验检测监控、安全设施设备等安全产业。
政策表述与事项
-/
def check_0919c8706069_8 : Rule := ⟨"", [.encourage, .support], .none, "生产经营单位推广应用安全生产新工艺、新技术、新材料、新装备，运用互联网、物联网等现代科学技术提高安全生产技术水平，培育和发展安全评估认证、安全检验检测监控、安全设施设备等安全产业"⟩
theorem rule_0919c8706069_8 (e : Evidence) (cs : List Claim) :
    review check_0919c8706069_8 e cs = .matchesText ↔ applies check_0919c8706069_8 e cs :=
  matches_iff check_0919c8706069_8 e cs
example : tests check_0919c8706069_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第七条（节选）　鼓励和支持排水科学技术研究，推广应用新技术、新工艺、新设备和新材料，促进污水的再生利用和污泥、雨水的资源化利用，提高排水和污水处理能力。
政策表述与事项
-/
def check_3f62efd9da1e_7 : Rule := ⟨"", [.encourage, .support], .none, "排水科学技术研究，推广应用新技术、新工艺、新设备和新材料，促进污水的再生利用和污泥、雨水的资源化利用，提高排水和污水处理能力"⟩
theorem rule_3f62efd9da1e_7 (e : Evidence) (cs : List Claim) :
    review check_3f62efd9da1e_7 e cs = .matchesText ↔ applies check_3f62efd9da1e_7 e cs :=
  matches_iff check_3f62efd9da1e_7 e cs
example : tests check_3f62efd9da1e_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十三条（节选）　鼓励、倡导见义勇为，依法保护见义勇为人员合法权益。
政策表述与事项
-/
def check_cee220edd7db_23 : Rule := ⟨"", [.encourage, .advocate], .none, "见义勇为，依法保护见义勇为人员合法权益"⟩
theorem rule_cee220edd7db_23 (e : Evidence) (cs : List Claim) :
    review check_cee220edd7db_23 e cs = .matchesText ↔ applies check_cee220edd7db_23 e cs :=
  matches_iff check_cee220edd7db_23 e cs
example : tests check_cee220edd7db_23 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十五条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_cee220edd7db_25 : Rule := ⟨"", [.encourage, .support], .none, "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_cee220edd7db_25 (e : Evidence) (cs : List Claim) :
    review check_cee220edd7db_25 e cs = .matchesText ↔ applies check_cee220edd7db_25 e cs :=
  matches_iff check_cee220edd7db_25 e cs
example : tests check_cee220edd7db_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十九条（节选）　鼓励和支持国家机关、企业事业单位和社会组织利用本单位场所、设施设立公益服务点，为环卫工人、快递从业人员和其他需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_cee220edd7db_29 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和社会组织利用本单位场所、设施设立公益服务点，为环卫工人、快递从业人员和其他需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_cee220edd7db_29 (e : Evidence) (cs : List Claim) :
    review check_cee220edd7db_29 e cs = .matchesText ↔ applies check_cee220edd7db_29 e cs :=
  matches_iff check_cee220edd7db_29 e cs
example : tests check_cee220edd7db_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十三条（节选）　鼓励发展汽车租赁业务，开发自驾旅游产品。
政策表述与事项
-/
def check_823df23ae0bf_23 : Rule := ⟨"", [.encourage], .none, "发展汽车租赁业务，开发自驾旅游产品"⟩
theorem rule_823df23ae0bf_23 (e : Evidence) (cs : List Claim) :
    review check_823df23ae0bf_23 e cs = .matchesText ↔ applies check_823df23ae0bf_23 e cs :=
  matches_iff check_823df23ae0bf_23 e cs
example : tests check_823df23ae0bf_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十一条（节选）　支持发展旅游职业教育，推动高等院校、中等职业学校、职业培训机构与旅游经营者合作，开展旅游从业人员职业培训，培养适应全域旅游发展要求的专业人才。
政策表述与事项
-/
def check_823df23ae0bf_31 : Rule := ⟨"", [.support], .none, "发展旅游职业教育，推动高等院校、中等职业学校、职业培训机构与旅游经营者合作，开展旅游从业人员职业培训，培养适应全域旅游发展要求的专业人才"⟩
theorem rule_823df23ae0bf_31 (e : Evidence) (cs : List Claim) :
    review check_823df23ae0bf_31 e cs = .matchesText ↔ applies check_823df23ae0bf_31 e cs :=
  matches_iff check_823df23ae0bf_31 e cs
example : tests check_823df23ae0bf_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第八条（节选）　鼓励发展助残志愿服务队伍，培育青年助残志愿者，推动助残志愿服务专业化，为残疾人提供精准服务。
政策表述与事项
-/
def check_2b8fd40a3316_8 : Rule := ⟨"", [.encourage], .none, "发展助残志愿服务队伍，培育青年助残志愿者，推动助残志愿服务专业化，为残疾人提供精准服务"⟩
theorem rule_2b8fd40a3316_8 (e : Evidence) (cs : List Claim) :
    review check_2b8fd40a3316_8 e cs = .matchesText ↔ applies check_2b8fd40a3316_8 e cs :=
  matches_iff check_2b8fd40a3316_8 e cs
example : tests check_2b8fd40a3316_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十六条（节选）　鼓励支持特殊教育学校开展职业教育和培训，加强专业建设，提升办学层次，发挥示范辐射作用，促进全市残疾人职业教育高质量发展。
政策表述与事项
-/
def check_2b8fd40a3316_26 : Rule := ⟨"", [.encourage, .support], .none, "特殊教育学校开展职业教育和培训，加强专业建设，提升办学层次，发挥示范辐射作用，促进全市残疾人职业教育高质量发展"⟩
theorem rule_2b8fd40a3316_26 (e : Evidence) (cs : List Claim) :
    review check_2b8fd40a3316_26 e cs = .matchesText ↔ applies check_2b8fd40a3316_26 e cs :=
  matches_iff check_2b8fd40a3316_26 e cs
example : tests check_2b8fd40a3316_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第二十七条（节选）　支持驻盐高等院校完善海洋学科体系，建设海洋优势学科和新兴、交叉学科。
政策表述与事项
-/
def check_a50627bafb6b_27 : Rule := ⟨"", [.support], .none, "驻盐高等院校完善海洋学科体系，建设海洋优势学科和新兴、交叉学科"⟩
theorem rule_a50627bafb6b_27 (e : Evidence) (cs : List Claim) :
    review check_a50627bafb6b_27 e cs = .matchesText ↔ applies check_a50627bafb6b_27 e cs :=
  matches_iff check_a50627bafb6b_27 e cs
example : tests check_a50627bafb6b_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十条（节选）　鼓励和支持淮剧代表性传承人以及名家设立淮剧传习所、工作室，开展带徒授艺等传习活动。
政策表述与事项
-/
def check_d3e36e1a80fc_20 : Rule := ⟨"", [.encourage, .support], .none, "淮剧代表性传承人以及名家设立淮剧传习所、工作室，开展带徒授艺等传习活动"⟩
theorem rule_d3e36e1a80fc_20 (e : Evidence) (cs : List Claim) :
    review check_d3e36e1a80fc_20 e cs = .matchesText ↔ applies check_d3e36e1a80fc_20 e cs :=
  matches_iff check_d3e36e1a80fc_20 e cs
example : tests check_d3e36e1a80fc_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十三条（节选）　鼓励公民、法人和其他组织在有效保护的基础上，合理利用淮剧资源，开发具有淮剧特色的传统文化产品和旅游服务项目。
政策表述与事项
-/
def check_d3e36e1a80fc_33 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织在有效保护的基础上，合理利用淮剧资源，开发具有淮剧特色的传统文化产品和旅游服务项目"⟩
theorem rule_d3e36e1a80fc_33 (e : Evidence) (cs : List Claim) :
    review check_d3e36e1a80fc_33 e cs = .matchesText ↔ applies check_d3e36e1a80fc_33 e cs :=
  matches_iff check_d3e36e1a80fc_33 e cs
example : tests check_d3e36e1a80fc_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十四条（节选）　市人民政府支持淮剧数字化保护项目建设，利用淮剧大数据资源，构建淮剧数据共享平台，促进剧目生产和传播现代化，满足群众多层次多样化文化需求。
政策表述与事项
-/
def check_d3e36e1a80fc_34 : Rule := ⟨"市人民政府", [.support], .none, "淮剧数字化保护项目建设，利用淮剧大数据资源，构建淮剧数据共享平台，促进剧目生产和传播现代化，满足群众多层次多样化文化需求"⟩
theorem rule_d3e36e1a80fc_34 (e : Evidence) (cs : List Claim) :
    review check_d3e36e1a80fc_34 e cs = .matchesText ↔ applies check_d3e36e1a80fc_34 e cs :=
  matches_iff check_d3e36e1a80fc_34 e cs
example : tests check_d3e36e1a80fc_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第五条（节选）　鼓励和支持电梯生产、使用、维护保养等单位和检验、检测机构采用信息技术和科学管理手段，提高电梯安全性能和安全管理水平，增强事故防范能力和应急处置能力。
政策表述与事项
-/
def check_47ce0af61449_5 : Rule := ⟨"", [.encourage, .support], .none, "电梯生产、使用、维护保养等单位和检验、检测机构采用信息技术和科学管理手段，提高电梯安全性能和安全管理水平，增强事故防范能力和应急处置能力"⟩
theorem rule_47ce0af61449_5 (e : Evidence) (cs : List Claim) :
    review check_47ce0af61449_5 e cs = .matchesText ↔ applies check_47ce0af61449_5 e cs :=
  matches_iff check_47ce0af61449_5 e cs
example : tests check_47ce0af61449_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第三十二条（节选）　鼓励电梯维护保养单位采用信息化技术，建立无纸化维护保养记录系统，对电梯维护保养行为和维护保养质量实施过程监控。
政策表述与事项
-/
def check_47ce0af61449_32 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位采用信息化技术，建立无纸化维护保养记录系统，对电梯维护保养行为和维护保养质量实施过程监控"⟩
theorem rule_47ce0af61449_32 (e : Evidence) (cs : List Claim) :
    review check_47ce0af61449_32 e cs = .matchesText ↔ applies check_47ce0af61449_32 e cs :=
  matches_iff check_47ce0af61449_32 e cs
example : tests check_47ce0af61449_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十二条（节选）　鼓励和支持研究、推广、应用先进技术和装备，提高畜禽养殖污染防治以及畜禽养殖废弃物无害化处理和综合利用的水平。
政策表述与事项
-/
def check_7429da386683_12 : Rule := ⟨"", [.encourage, .support], .none, "研究、推广、应用先进技术和装备，提高畜禽养殖污染防治以及畜禽养殖废弃物无害化处理和综合利用的水平"⟩
theorem rule_7429da386683_12 (e : Evidence) (cs : List Claim) :
    review check_7429da386683_12 e cs = .matchesText ↔ applies check_7429da386683_12 e cs :=
  matches_iff check_7429da386683_12 e cs
example : tests check_7429da386683_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十一条（节选）　鼓励和支持采取粪肥处理还田、制取清洁能源、制造有机肥等方法，对畜禽养殖废弃物进行综合利用。
政策表述与事项
-/
def check_7429da386683_21 : Rule := ⟨"", [.encourage, .support], .none, "采取粪肥处理还田、制取清洁能源、制造有机肥等方法，对畜禽养殖废弃物进行综合利用"⟩
theorem rule_7429da386683_21 (e : Evidence) (cs : List Claim) :
    review check_7429da386683_21 e cs = .matchesText ↔ applies check_7429da386683_21 e cs :=
  matches_iff check_7429da386683_21 e cs
example : tests check_7429da386683_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
