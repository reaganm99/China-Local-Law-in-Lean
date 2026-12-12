import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十五条（节选）　鼓励各类开发园区与高等院校、科研机构共建研究院所和产业技术创新联盟，共同引进和培养人才，共享科研设备设施。
政策表述与事项
-/
def check_dc288d5eb02b_15 : Rule := ⟨"", [.encourage], .none, "各类开发园区与高等院校、科研机构共建研究院所和产业技术创新联盟，共同引进和培养人才，共享科研设备设施"⟩
theorem rule_dc288d5eb02b_15 (e : Evidence) (cs : List Claim) :
    review check_dc288d5eb02b_15 e cs = .matchesText ↔ applies check_dc288d5eb02b_15 e cs :=
  matches_iff check_dc288d5eb02b_15 e cs
example : tests check_dc288d5eb02b_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十六条（节选）　鼓励社会各方力量参与人才引进，积极培育和引进猎头机构，拓宽人才引进渠道。
政策表述与事项
-/
def check_dc288d5eb02b_16 : Rule := ⟨"", [.encourage], .none, "社会各方力量参与人才引进，积极培育和引进猎头机构，拓宽人才引进渠道"⟩
theorem rule_dc288d5eb02b_16 (e : Evidence) (cs : List Claim) :
    review check_dc288d5eb02b_16 e cs = .matchesText ↔ applies check_dc288d5eb02b_16 e cs :=
  matches_iff check_dc288d5eb02b_16 e cs
example : tests check_dc288d5eb02b_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十八条（节选）　鼓励和支持在通高等院校和职业院校根据本市产业发展需要调整学科专业设置，与企业共同建设创业孵化基地和孵化器、学生实习实训基地，培养实用型技能人才。
政策表述与事项
-/
def check_dc288d5eb02b_18 : Rule := ⟨"", [.encourage, .support], .none, "在通高等院校和职业院校根据本市产业发展需要调整学科专业设置，与企业共同建设创业孵化基地和孵化器、学生实习实训基地，培养实用型技能人才"⟩
theorem rule_dc288d5eb02b_18 (e : Evidence) (cs : List Claim) :
    review check_dc288d5eb02b_18 e cs = .matchesText ↔ applies check_dc288d5eb02b_18 e cs :=
  matches_iff check_dc288d5eb02b_18 e cs
example : tests check_dc288d5eb02b_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十三条（节选）　鼓励高等院校和科研机构的科研人员携带创新成果和项目到科技型企业兼职，并按照规定获得报酬。
政策表述与事项
-/
def check_dc288d5eb02b_23 : Rule := ⟨"", [.encourage], .none, "高等院校和科研机构的科研人员携带创新成果和项目到科技型企业兼职，并按照规定获得报酬"⟩
theorem rule_dc288d5eb02b_23 (e : Evidence) (cs : List Claim) :
    review check_dc288d5eb02b_23 e cs = .matchesText ↔ applies check_dc288d5eb02b_23 e cs :=
  matches_iff check_dc288d5eb02b_23 e cs
example : tests check_dc288d5eb02b_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十四条（节选）　鼓励企业设立首席研究员、首席科学家、首席工程师、首席技师等岗位，并根据其实际贡献给予相应待遇。
政策表述与事项
-/
def check_dc288d5eb02b_24 : Rule := ⟨"", [.encourage], .none, "企业设立首席研究员、首席科学家、首席工程师、首席技师等岗位，并根据其实际贡献给予相应待遇"⟩
theorem rule_dc288d5eb02b_24 (e : Evidence) (cs : List Claim) :
    review check_dc288d5eb02b_24 e cs = .matchesText ↔ applies check_dc288d5eb02b_24 e cs :=
  matches_iff check_dc288d5eb02b_24 e cs
example : tests check_dc288d5eb02b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十七条（节选）　鼓励开发区、创新区、高新区、工业园区、保税区、科创带等区域、平台，结合项目特点提供多种形式的专班指导服务。
政策表述与事项
-/
def check_2def7840c361_27 : Rule := ⟨"", [.encourage], .none, "开发区、创新区、高新区、工业园区、保税区、科创带等区域、平台，结合项目特点提供多种形式的专班指导服务"⟩
theorem rule_2def7840c361_27 (e : Evidence) (cs : List Claim) :
    review check_2def7840c361_27 e cs = .matchesText ↔ applies check_2def7840c361_27 e cs :=
  matches_iff check_2def7840c361_27 e cs
example : tests check_2def7840c361_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十二条（节选）　鼓励和支持行业协会商会搭建各类产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作，建立行业性纠纷调解组织。
政策表述与事项
-/
def check_2def7840c361_52 : Rule := ⟨"", [.encourage, .support], .none, "行业协会商会搭建各类产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作，建立行业性纠纷调解组织"⟩
theorem rule_2def7840c361_52 (e : Evidence) (cs : List Claim) :
    review check_2def7840c361_52 e cs = .matchesText ↔ applies check_2def7840c361_52 e cs :=
  matches_iff check_2def7840c361_52 e cs
example : tests check_2def7840c361_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第八条（节选）　鼓励和支持有关部门、行业组织、市场主体加强与国际旅游机构等合作，吸引重点客源地旅游者入境旅游。
政策表述与事项
-/
def check_b5ae21e98051_8 : Rule := ⟨"", [.encourage, .support], .none, "有关部门、行业组织、市场主体加强与国际旅游机构等合作，吸引重点客源地旅游者入境旅游"⟩
theorem rule_b5ae21e98051_8 (e : Evidence) (cs : List Claim) :
    review check_b5ae21e98051_8 e cs = .matchesText ↔ applies check_b5ae21e98051_8 e cs :=
  matches_iff check_b5ae21e98051_8 e cs
example : tests check_b5ae21e98051_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十二条（节选）　鼓励和支持有条件的景区、公共文化场馆等开放夜间旅游，延长营业时间，丰富夜间旅游产品供给。
政策表述与资格
-/
def check_b5ae21e98051_32 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "景区、公共文化场馆等开放夜间旅游，延长营业时间，丰富夜间旅游产品供给"⟩
theorem rule_b5ae21e98051_32 (e : Evidence) (cs : List Claim) :
    review check_b5ae21e98051_32 e cs = .matchesText ↔ applies check_b5ae21e98051_32 e cs :=
  matches_iff check_b5ae21e98051_32 e cs
example : tests check_b5ae21e98051_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第三十五条（节选）　鼓励优秀文艺作品创作，推动文学、艺术、影视等领域的精品转化为优质旅游产品。
政策表述与事项
-/
def check_b5ae21e98051_35 : Rule := ⟨"", [.encourage], .none, "优秀文艺作品创作，推动文学、艺术、影视等领域的精品转化为优质旅游产品"⟩
theorem rule_b5ae21e98051_35 (e : Evidence) (cs : List Claim) :
    review check_b5ae21e98051_35 e cs = .matchesText ↔ applies check_b5ae21e98051_35 e cs :=
  matches_iff check_b5ae21e98051_35 e cs
example : tests check_b5ae21e98051_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十一条（节选）　鼓励打造智慧景区、智慧酒店、智慧文旅创客基地，发展数字艺术、数字娱乐、网络视听等新业态。
政策表述与事项
-/
def check_b5ae21e98051_41 : Rule := ⟨"", [.encourage], .none, "打造智慧景区、智慧酒店、智慧文旅创客基地，发展数字艺术、数字娱乐、网络视听等新业态"⟩
theorem rule_b5ae21e98051_41 (e : Evidence) (cs : List Claim) :
    review check_b5ae21e98051_41 e cs = .matchesText ↔ applies check_b5ae21e98051_41 e cs :=
  matches_iff check_b5ae21e98051_41 e cs
example : tests check_b5ae21e98051_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十三条（节选）　鼓励集体经济组织、村民委员会或者村民小组利用闲置的厂房、村办学校、公共设施、集体用房等，设置或者改造为养老服务设施。
政策表述与事项
-/
def check_0b0128ef2a8e_13 : Rule := ⟨"", [.encourage], .none, "集体经济组织、村民委员会或者村民小组利用闲置的厂房、村办学校、公共设施、集体用房等，设置或者改造为养老服务设施"⟩
theorem rule_0b0128ef2a8e_13 (e : Evidence) (cs : List Claim) :
    review check_0b0128ef2a8e_13 e cs = .matchesText ↔ applies check_0b0128ef2a8e_13 e cs :=
  matches_iff check_0b0128ef2a8e_13 e cs
example : tests check_0b0128ef2a8e_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十四条（节选）　鼓励从事家政、物业等服务的市场主体发挥自身贴近居民生活的优势，运用远程监控、紧急呼叫等信息化手段创新养老服务模式，为老年人提供多样化养老服务。
政策表述与事项
-/
def check_0b0128ef2a8e_24 : Rule := ⟨"", [.encourage], .none, "从事家政、物业等服务的市场主体发挥自身贴近居民生活的优势，运用远程监控、紧急呼叫等信息化手段创新养老服务模式，为老年人提供多样化养老服务"⟩
theorem rule_0b0128ef2a8e_24 (e : Evidence) (cs : List Claim) :
    review check_0b0128ef2a8e_24 e cs = .matchesText ↔ applies check_0b0128ef2a8e_24 e cs :=
  matches_iff check_0b0128ef2a8e_24 e cs
example : tests check_0b0128ef2a8e_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十五条（节选）　鼓励养老服务组织在失能老年人家中设置家庭养老床位，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_0b0128ef2a8e_25 : Rule := ⟨"", [.encourage], .none, "养老服务组织在失能老年人家中设置家庭养老床位，提供规范化、专业化养老服务"⟩
theorem rule_0b0128ef2a8e_25 (e : Evidence) (cs : List Claim) :
    review check_0b0128ef2a8e_25 e cs = .matchesText ↔ applies check_0b0128ef2a8e_25 e cs :=
  matches_iff check_0b0128ef2a8e_25 e cs
example : tests check_0b0128ef2a8e_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十六条（节选）　鼓励、支持社会力量通过公建民营、公办民营、委托经营等方式，运营、管理政府投资兴办的养老机构。
政策表述与事项
-/
def check_0b0128ef2a8e_26 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过公建民营、公办民营、委托经营等方式，运营、管理政府投资兴办的养老机构"⟩
theorem rule_0b0128ef2a8e_26 (e : Evidence) (cs : List Claim) :
    review check_0b0128ef2a8e_26 e cs = .matchesText ↔ applies check_0b0128ef2a8e_26 e cs :=
  matches_iff check_0b0128ef2a8e_26 e cs
example : tests check_0b0128ef2a8e_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十八条（节选）　鼓励有条件的村将集体资产经营过程中按照规定计提的公益金，通过法定程序，按照一定比例用于本集体经济组织老年人的养老服务。
政策表述与资格
-/
def check_0b0128ef2a8e_38 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村将集体资产经营过程中按照规定计提的公益金，通过法定程序，按照一定比例用于本集体经济组织老年人的养老服务"⟩
theorem rule_0b0128ef2a8e_38 (e : Evidence) (cs : List Claim) :
    review check_0b0128ef2a8e_38 e cs = .matchesText ↔ applies check_0b0128ef2a8e_38 e cs :=
  matches_iff check_0b0128ef2a8e_38 e cs
example : tests check_0b0128ef2a8e_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十三条（节选）　支持发展养老服务志愿组织，加强养老服务志愿者队伍管理。
政策表述与事项
-/
def check_0b0128ef2a8e_43 : Rule := ⟨"", [.support], .none, "发展养老服务志愿组织，加强养老服务志愿者队伍管理"⟩
theorem rule_0b0128ef2a8e_43 (e : Evidence) (cs : List Claim) :
    review check_0b0128ef2a8e_43 e cs = .matchesText ↔ applies check_0b0128ef2a8e_43 e cs :=
  matches_iff check_0b0128ef2a8e_43 e cs
example : tests check_0b0128ef2a8e_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第三条（节选）　鼓励发展新型建造方式，推广绿色建筑设计、绿色建材选用、绿色施工和装配式建筑，提高新建住宅全装修比例。
政策表述与事项
-/
def check_3024b1473153_3 : Rule := ⟨"", [.encourage], .none, "发展新型建造方式，推广绿色建筑设计、绿色建材选用、绿色施工和装配式建筑，提高新建住宅全装修比例"⟩
theorem rule_3024b1473153_3 (e : Evidence) (cs : List Claim) :
    review check_3024b1473153_3 e cs = .matchesText ↔ applies check_3024b1473153_3 e cs :=
  matches_iff check_3024b1473153_3 e cs
example : tests check_3024b1473153_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十一条（节选）　鼓励见义勇为行为。
政策表述与事项
-/
def check_1aff33edb91e_11 : Rule := ⟨"", [.encourage], .none, "见义勇为行为"⟩
theorem rule_1aff33edb91e_11 (e : Evidence) (cs : List Claim) :
    review check_1aff33edb91e_11 e cs = .matchesText ↔ applies check_1aff33edb91e_11 e cs :=
  matches_iff check_1aff33edb91e_11 e cs
example : tests check_1aff33edb91e_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十七条（节选）　倡导简约适度、绿色低碳的生活方式。
政策表述与事项
-/
def check_1aff33edb91e_17 : Rule := ⟨"", [.advocate], .none, "简约适度、绿色低碳的生活方式"⟩
theorem rule_1aff33edb91e_17 (e : Evidence) (cs : List Claim) :
    review check_1aff33edb91e_17 e cs = .matchesText ↔ applies check_1aff33edb91e_17 e cs :=
  matches_iff check_1aff33edb91e_17 e cs
example : tests check_1aff33edb91e_17 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十二条（节选）　鼓励和支持国家机关、企业事业单位和临街宾馆、饭店、营业网点等其他组织利用本单位场所和设施设立爱心服务点、公益阅读点，为环卫工人等户外劳动者提供饮用水、餐食加热、遮风避雨、看书读报、如厕等便利服务。
政策表述与事项
-/
def check_1aff33edb91e_32 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和临街宾馆、饭店、营业网点等其他组织利用本单位场所和设施设立爱心服务点、公益阅读点，为环卫工人等户外劳动者提供饮用水、餐食加热、遮风避雨、看书读报、如厕等便利服务"⟩
theorem rule_1aff33edb91e_32 (e : Evidence) (cs : List Claim) :
    review check_1aff33edb91e_32 e cs = .matchesText ↔ applies check_1aff33edb91e_32 e cs :=
  matches_iff check_1aff33edb91e_32 e cs
example : tests check_1aff33edb91e_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十条（节选）　鼓励各类市场主体参与停车场投资建设、运营管理，推进停车服务专业化、市场化和规范化。
政策表述与事项
-/
def check_ce0b4a0c23b1_10 : Rule := ⟨"", [.encourage], .none, "各类市场主体参与停车场投资建设、运营管理，推进停车服务专业化、市场化和规范化"⟩
theorem rule_ce0b4a0c23b1_10 (e : Evidence) (cs : List Claim) :
    review check_ce0b4a0c23b1_10 e cs = .matchesText ↔ applies check_ce0b4a0c23b1_10 e cs :=
  matches_iff check_ce0b4a0c23b1_10 e cs
example : tests check_ce0b4a0c23b1_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十一条（节选）　鼓励中小学校利用地下空间、空闲场地设置校内临时停靠通道和泊位，为接送学生车辆提供便利。
政策表述与事项
-/
def check_ce0b4a0c23b1_21 : Rule := ⟨"", [.encourage], .none, "中小学校利用地下空间、空闲场地设置校内临时停靠通道和泊位，为接送学生车辆提供便利"⟩
theorem rule_ce0b4a0c23b1_21 (e : Evidence) (cs : List Claim) :
    review check_ce0b4a0c23b1_21 e cs = .matchesText ↔ applies check_ce0b4a0c23b1_21 e cs :=
  matches_iff check_ce0b4a0c23b1_21 e cs
example : tests check_ce0b4a0c23b1_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十三条（节选）　鼓励和支持机关、企业、事业单位、住宅小区的专用停车场，在具备安全和管理条件、满足自身停车需求的前提下向社会开放，实行错时共享停车。
政策表述与事项
-/
def check_ce0b4a0c23b1_43 : Rule := ⟨"", [.encourage, .support], .none, "机关、企业、事业单位、住宅小区的专用停车场，在具备安全和管理条件、满足自身停车需求的前提下向社会开放，实行错时共享停车"⟩
theorem rule_ce0b4a0c23b1_43 (e : Evidence) (cs : List Claim) :
    review check_ce0b4a0c23b1_43 e cs = .matchesText ↔ applies check_ce0b4a0c23b1_43 e cs :=
  matches_iff check_ce0b4a0c23b1_43 e cs
example : tests check_ce0b4a0c23b1_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十五条（节选）　鼓励将医院职工的停车需求向周边空余停车场疏解，将医院车位提供给就诊车辆。
政策表述与事项
-/
def check_ce0b4a0c23b1_45 : Rule := ⟨"", [.encourage], .none, "将医院职工的停车需求向周边空余停车场疏解，将医院车位提供给就诊车辆"⟩
theorem rule_ce0b4a0c23b1_45 (e : Evidence) (cs : List Claim) :
    review check_ce0b4a0c23b1_45 e cs = .matchesText ↔ applies check_ce0b4a0c23b1_45 e cs :=
  matches_iff check_ce0b4a0c23b1_45 e cs
example : tests check_ce0b4a0c23b1_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第五条（节选）　鼓励探索多样化的水利工程管理模式，逐步推行水利工程社会化、市场化管理。
政策表述与事项
-/
def check_39f3af7ad3ce_5 : Rule := ⟨"", [.encourage], .none, "探索多样化的水利工程管理模式，逐步推行水利工程社会化、市场化管理"⟩
theorem rule_39f3af7ad3ce_5 (e : Evidence) (cs : List Claim) :
    review check_39f3af7ad3ce_5 e cs = .matchesText ↔ applies check_39f3af7ad3ce_5 e cs :=
  matches_iff check_39f3af7ad3ce_5 e cs
example : tests check_39f3af7ad3ce_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第十一条（节选）　鼓励和支持畜禽养殖专业户、畜禽散养户采用先进适用技术，对畜禽粪便进行综合利用。
政策表述与事项
-/
def check_e4888f7058ec_11 : Rule := ⟨"", [.encourage, .support], .none, "畜禽养殖专业户、畜禽散养户采用先进适用技术，对畜禽粪便进行综合利用"⟩
theorem rule_e4888f7058ec_11 (e : Evidence) (cs : List Claim) :
    review check_e4888f7058ec_11 e cs = .matchesText ↔ applies check_e4888f7058ec_11 e cs :=
  matches_iff check_e4888f7058ec_11 e cs
example : tests check_e4888f7058ec_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第七条（节选）　引导和鼓励在通科研机构、高等学校等优化研发投入结构，提高基础研究投入比重。
政策表述与事项
-/
def check_84f95c50e780_7 : Rule := ⟨"", [.guide, .encourage], .none, "在通科研机构、高等学校等优化研发投入结构，提高基础研究投入比重"⟩
theorem rule_84f95c50e780_7 (e : Evidence) (cs : List Claim) :
    review check_84f95c50e780_7 e cs = .matchesText ↔ applies check_84f95c50e780_7 e cs :=
  matches_iff check_84f95c50e780_7 e cs
example : tests check_84f95c50e780_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第十八条（节选）　鼓励和引导农业科学技术服务机构、科技特派员和农村群众性科学技术组织为种植业、林业、畜牧业、渔业等的发展提供科学技术服务，为农民提供科学技术培训和指导。
政策表述与事项
-/
def check_84f95c50e780_18 : Rule := ⟨"", [.encourage, .guide], .none, "农业科学技术服务机构、科技特派员和农村群众性科学技术组织为种植业、林业、畜牧业、渔业等的发展提供科学技术服务，为农民提供科学技术培训和指导"⟩
theorem rule_84f95c50e780_18 (e : Evidence) (cs : List Claim) :
    review check_84f95c50e780_18 e cs = .matchesText ↔ applies check_84f95c50e780_18 e cs :=
  matches_iff check_84f95c50e780_18 e cs
example : tests check_84f95c50e780_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十三条（节选）　鼓励用人单位以创新价值、能力、贡献为导向，完善人才评价要素和评价标准，根据基础研究、应用基础研究、技术创新以及科技成果转化等活动的不同特点，进行人才分类评价。
政策表述与事项
-/
def check_84f95c50e780_23 : Rule := ⟨"", [.encourage], .none, "用人单位以创新价值、能力、贡献为导向，完善人才评价要素和评价标准，根据基础研究、应用基础研究、技术创新以及科技成果转化等活动的不同特点，进行人才分类评价"⟩
theorem rule_84f95c50e780_23 (e : Evidence) (cs : List Claim) :
    review check_84f95c50e780_23 e cs = .matchesText ↔ applies check_84f95c50e780_23 e cs :=
  matches_iff check_84f95c50e780_23 e cs
example : tests check_84f95c50e780_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十五条（节选）　鼓励留学回国和在国外工作的科学技术人员来本市创新创业，完善外籍人才融入本市科技创新的体制机制，吸引外籍人才来本市从事科技创新工作。
政策表述与事项
-/
def check_84f95c50e780_25 : Rule := ⟨"", [.encourage], .none, "留学回国和在国外工作的科学技术人员来本市创新创业，完善外籍人才融入本市科技创新的体制机制，吸引外籍人才来本市从事科技创新工作"⟩
theorem rule_84f95c50e780_25 (e : Evidence) (cs : List Claim) :
    review check_84f95c50e780_25 e cs = .matchesText ↔ applies check_84f95c50e780_25 e cs :=
  matches_iff check_84f95c50e780_25 e cs
example : tests check_84f95c50e780_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十条（节选）　鼓励企业、科研机构、高等学校、科技创新服务机构以及其他组织设立投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化，与地方产业相匹配的新型研发机构，完善新型研发机构的评价方式。
政策表述与事项
-/
def check_84f95c50e780_30 : Rule := ⟨"", [.encourage], .none, "企业、科研机构、高等学校、科技创新服务机构以及其他组织设立投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化，与地方产业相匹配的新型研发机构，完善新型研发机构的评价方式"⟩
theorem rule_84f95c50e780_30 (e : Evidence) (cs : List Claim) :
    review check_84f95c50e780_30 e cs = .matchesText ↔ applies check_84f95c50e780_30 e cs :=
  matches_iff check_84f95c50e780_30 e cs
example : tests check_84f95c50e780_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十一条（节选）　鼓励和支持金融机构创新科技金融产品和服务，扩大融资规模。
政策表述与事项
-/
def check_84f95c50e780_41 : Rule := ⟨"", [.encourage, .support], .none, "金融机构创新科技金融产品和服务，扩大融资规模"⟩
theorem rule_84f95c50e780_41 (e : Evidence) (cs : List Claim) :
    review check_84f95c50e780_41 e cs = .matchesText ↔ applies check_84f95c50e780_41 e cs :=
  matches_iff check_84f95c50e780_41 e cs
example : tests check_84f95c50e780_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第七条（节选）　鼓励和引导公众、消费者组织等参与质量政策制定、质量监督、公益调查等活动。
政策表述与事项
-/
def check_e331550be6ae_7 : Rule := ⟨"", [.encourage, .guide], .none, "公众、消费者组织等参与质量政策制定、质量监督、公益调查等活动"⟩
theorem rule_e331550be6ae_7 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_7 e cs = .matchesText ↔ applies check_e331550be6ae_7 e cs :=
  matches_iff check_e331550be6ae_7 e cs
example : tests check_e331550be6ae_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第九条（节选）　鼓励和引导企业保障质量攻关项目研发经费的有效投入，实施重点产品质量比对分析，解决关键质量问题。
政策表述与事项
-/
def check_e331550be6ae_9 : Rule := ⟨"", [.encourage, .guide], .none, "企业保障质量攻关项目研发经费的有效投入，实施重点产品质量比对分析，解决关键质量问题"⟩
theorem rule_e331550be6ae_9 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_9 e cs = .matchesText ↔ applies check_e331550be6ae_9 e cs :=
  matches_iff check_e331550be6ae_9 e cs
example : tests check_e331550be6ae_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十二条（节选）　鼓励发展消费新产业、新业态、新模式，扶持智能制造、绿色制造、柔性制造、电商微供、消费者体验等相关产业发展。
政策表述与事项
-/
def check_e331550be6ae_12 : Rule := ⟨"", [.encourage], .none, "发展消费新产业、新业态、新模式，扶持智能制造、绿色制造、柔性制造、电商微供、消费者体验等相关产业发展"⟩
theorem rule_e331550be6ae_12 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_12 e cs = .matchesText ↔ applies check_e331550be6ae_12 e cs :=
  matches_iff check_e331550be6ae_12 e cs
example : tests check_e331550be6ae_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第十六条（节选）　鼓励和支持建设单位采用建筑业新技术、新工法，推广二星级以上绿色建筑、绿色建材应用。
政策表述与事项
-/
def check_e331550be6ae_16 : Rule := ⟨"", [.encourage, .support], .none, "建设单位采用建筑业新技术、新工法，推广二星级以上绿色建筑、绿色建材应用"⟩
theorem rule_e331550be6ae_16 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_16 e cs = .matchesText ↔ applies check_e331550be6ae_16 e cs :=
  matches_iff check_e331550be6ae_16 e cs
example : tests check_e331550be6ae_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十一条（节选）　支持家政企业在社区设置服务网点，推广使用家政服务合同示范文本，建立家政服务人员持证上门制度，完善消费者评价机制。
政策表述与事项
-/
def check_e331550be6ae_21 : Rule := ⟨"", [.support], .none, "家政企业在社区设置服务网点，推广使用家政服务合同示范文本，建立家政服务人员持证上门制度，完善消费者评价机制"⟩
theorem rule_e331550be6ae_21 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_21 e cs = .matchesText ↔ applies check_e331550be6ae_21 e cs :=
  matches_iff check_e331550be6ae_21 e cs
example : tests check_e331550be6ae_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第二十二条（节选）　支持发展工业设计、科创孵化、检验检测认证等科技服务业，提升专业科技服务和综合服务质量。
政策表述与事项
-/
def check_e331550be6ae_22 : Rule := ⟨"", [.support], .none, "发展工业设计、科创孵化、检验检测认证等科技服务业，提升专业科技服务和综合服务质量"⟩
theorem rule_e331550be6ae_22 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_22 e cs = .matchesText ↔ applies check_e331550be6ae_22 e cs :=
  matches_iff check_e331550be6ae_22 e cs
example : tests check_e331550be6ae_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十三条（节选）　鼓励企业建立质量研究创新中心，自主开展质量革新、合作共享活动。
政策表述与事项
-/
def check_e331550be6ae_33 : Rule := ⟨"", [.encourage], .none, "企业建立质量研究创新中心，自主开展质量革新、合作共享活动"⟩
theorem rule_e331550be6ae_33 (e : Evidence) (cs : List Claim) :
    review check_e331550be6ae_33 e cs = .matchesText ↔ applies check_e331550be6ae_33 e cs :=
  matches_iff check_e331550be6ae_33 e cs
example : tests check_e331550be6ae_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
