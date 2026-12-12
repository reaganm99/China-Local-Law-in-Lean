import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十一条（节选）　引导建设单位、业主大会选聘物业服务企业时将物业服务企业信用状况纳入选聘条件。
政策表述与事项
-/
def check_acefd529c497_41 : Rule := ⟨"", [.guide], .none, "建设单位、业主大会选聘物业服务企业时将物业服务企业信用状况纳入选聘条件"⟩
theorem rule_acefd529c497_41 (e : Evidence) (cs : List Claim) :
    review check_acefd529c497_41 e cs = .matchesText ↔ applies check_acefd529c497_41 e cs :=
  matches_iff check_acefd529c497_41 e cs
example : tests check_acefd529c497_41 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第二十六条（节选）　鼓励、支持民营经济组织以独资、合作、联营、参股、特许经营等形式，参与城镇供水、供气、供热、公共交通、污水和垃圾处理等市政公用事业和基础设施投资，以及经济适用房、公共租赁住房等保障性住房建设领域。
政策表述与事项
-/
def check_a9054735f30c_26 : Rule := ⟨"", [.encourage, .support], .none, "民营经济组织以独资、合作、联营、参股、特许经营等形式，参与城镇供水、供气、供热、公共交通、污水和垃圾处理等市政公用事业和基础设施投资，以及经济适用房、公共租赁住房等保障性住房建设领域"⟩
theorem rule_a9054735f30c_26 (e : Evidence) (cs : List Claim) :
    review check_a9054735f30c_26 e cs = .matchesText ↔ applies check_a9054735f30c_26 e cs :=
  matches_iff check_a9054735f30c_26 e cs
example : tests check_a9054735f30c_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第十二条（节选）　倡导家庭按照实际需要采购食物，采用适当方式加工、储藏，减少食物浪费。
政策表述与事项
-/
def check_19c55b744c7d_12 : Rule := ⟨"", [.advocate], .none, "家庭按照实际需要采购食物，采用适当方式加工、储藏，减少食物浪费"⟩
theorem rule_19c55b744c7d_12 (e : Evidence) (cs : List Claim) :
    review check_19c55b744c7d_12 e cs = .matchesText ↔ applies check_19c55b744c7d_12 e cs :=
  matches_iff check_19c55b744c7d_12 e cs
example : tests check_19c55b744c7d_12 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十条（节选）　鼓励学校食堂改进供餐方式，方便学生选择，满足不同学段、不同年龄、不同口味学生的就餐需求，防止因学生年龄、体质等个体差异造成的就餐浪费。
政策表述与事项
-/
def check_19c55b744c7d_20 : Rule := ⟨"", [.encourage], .none, "学校食堂改进供餐方式，方便学生选择，满足不同学段、不同年龄、不同口味学生的就餐需求，防止因学生年龄、体质等个体差异造成的就餐浪费"⟩
theorem rule_19c55b744c7d_20 (e : Evidence) (cs : List Claim) :
    review check_19c55b744c7d_20 e cs = .matchesText ↔ applies check_19c55b744c7d_20 e cs :=
  matches_iff check_19c55b744c7d_20 e cs
example : tests check_19c55b744c7d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十九条（节选）　鼓励使用无线耳机和定向音响设备，避免干扰他人正常生活、工作和学习。
政策表述与事项
-/
def check_c18dfeedc321_29 : Rule := ⟨"", [.encourage], .none, "使用无线耳机和定向音响设备，避免干扰他人正常生活、工作和学习"⟩
theorem rule_c18dfeedc321_29 (e : Evidence) (cs : List Claim) :
    review check_c18dfeedc321_29 e cs = .matchesText ↔ applies check_c18dfeedc321_29 e cs :=
  matches_iff check_c18dfeedc321_29 e cs
example : tests check_c18dfeedc321_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第七条（节选）　引导社会参与，发挥行业组织作用，加强地下管线安全和应急防灾知识的普及教育。
政策表述与事项
-/
def check_7e4dea7042cf_7 : Rule := ⟨"", [.guide], .none, "社会参与，发挥行业组织作用，加强地下管线安全和应急防灾知识的普及教育"⟩
theorem rule_7e4dea7042cf_7 (e : Evidence) (cs : List Claim) :
    review check_7e4dea7042cf_7 e cs = .matchesText ↔ applies check_7e4dea7042cf_7 e cs :=
  matches_iff check_7e4dea7042cf_7 e cs
example : tests check_7e4dea7042cf_7 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十二条（节选）　鼓励探索小区类、院落类、街区类、楼宇类、园区类等不同类型的微网格基层治理模式，推动服务管理延伸覆盖到更小单元。
政策表述与事项
-/
def check_82f0cc302c97_12 : Rule := ⟨"", [.encourage], .none, "探索小区类、院落类、街区类、楼宇类、园区类等不同类型的微网格基层治理模式，推动服务管理延伸覆盖到更小单元"⟩
theorem rule_82f0cc302c97_12 (e : Evidence) (cs : List Claim) :
    review check_82f0cc302c97_12 e cs = .matchesText ↔ applies check_82f0cc302c97_12 e cs :=
  matches_iff check_82f0cc302c97_12 e cs
example : tests check_82f0cc302c97_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十八条（节选）　鼓励支持村民居民、志愿者、社会组织，快递员、外卖配送员等新就业群体和其他社会力量参与网格化服务管理工作。
政策表述与事项
-/
def check_82f0cc302c97_18 : Rule := ⟨"", [.encourage, .support], .none, "村民居民、志愿者、社会组织，快递员、外卖配送员等新就业群体和其他社会力量参与网格化服务管理工作"⟩
theorem rule_82f0cc302c97_18 (e : Evidence) (cs : List Claim) :
    review check_82f0cc302c97_18 e cs = .matchesText ↔ applies check_82f0cc302c97_18 e cs :=
  matches_iff check_82f0cc302c97_18 e cs
example : tests check_82f0cc302c97_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十九条（节选）　鼓励有条件的区域、场所提高供水设施标准，逐步实现直饮水。
政策表述与资格
-/
def check_26073ceee461_19 : Rule := ⟨"", [.encourage], .qualification "有条件的", "区域、场所提高供水设施标准，逐步实现直饮水"⟩
theorem rule_26073ceee461_19 (e : Evidence) (cs : List Claim) :
    review check_26073ceee461_19 e cs = .matchesText ↔ applies check_26073ceee461_19 e cs :=
  matches_iff check_26073ceee461_19 e cs
example : tests check_26073ceee461_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第六条（节选）　鼓励各类投资主体依照有关法律、法规规定，投资集中供热项目的建设和运营。
政策表述与事项
-/
def check_ee7cbd50941c_6 : Rule := ⟨"", [.encourage], .none, "各类投资主体依照有关法律、法规规定，投资集中供热项目的建设和运营"⟩
theorem rule_ee7cbd50941c_6 (e : Evidence) (cs : List Claim) :
    review check_ee7cbd50941c_6 e cs = .matchesText ↔ applies check_ee7cbd50941c_6 e cs :=
  matches_iff check_ee7cbd50941c_6 e cs
example : tests check_ee7cbd50941c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第五条（节选）　鼓励和支持社会力量提供居家养老服务，建立开放、竞争、公平、有序的养老服务市场，发挥社会力量在居家养老服务中的作用。
政策表述与事项
-/
def check_de787ca0874e_5 : Rule := ⟨"", [.encourage, .support], .none, "社会力量提供居家养老服务，建立开放、竞争、公平、有序的养老服务市场，发挥社会力量在居家养老服务中的作用"⟩
theorem rule_de787ca0874e_5 (e : Evidence) (cs : List Claim) :
    review check_de787ca0874e_5 e cs = .matchesText ↔ applies check_de787ca0874e_5 e cs :=
  matches_iff check_de787ca0874e_5 e cs
example : tests check_de787ca0874e_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第十七条（节选）　鼓励开发建设单位按照学校布局规划和建设标准配套建设学校，并与开发或者改造工程同时规划，同时建设，同时交付使用。
政策表述与事项
-/
def check_86919fe9a9e0_17 : Rule := ⟨"", [.encourage], .none, "开发建设单位按照学校布局规划和建设标准配套建设学校，并与开发或者改造工程同时规划，同时建设，同时交付使用"⟩
theorem rule_86919fe9a9e0_17 (e : Evidence) (cs : List Claim) :
    review check_86919fe9a9e0_17 e cs = .matchesText ↔ applies check_86919fe9a9e0_17 e cs :=
  matches_iff check_86919fe9a9e0_17 e cs
example : tests check_86919fe9a9e0_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第八条（节选）　鼓励个人在志愿服务组织登记注册，成为注册志愿者。
政策表述与事项
-/
def check_badc40058ed6_8 : Rule := ⟨"", [.encourage], .none, "个人在志愿服务组织登记注册，成为注册志愿者"⟩
theorem rule_badc40058ed6_8 (e : Evidence) (cs : List Claim) :
    review check_badc40058ed6_8 e cs = .matchesText ↔ applies check_badc40058ed6_8 e cs :=
  matches_iff check_badc40058ed6_8 e cs
example : tests check_badc40058ed6_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十七条（节选）　鼓励社会团体、企业事业单位和其他组织招聘人员以及学校招收学生时，在同等条件下优先录用、聘用、录取有良好志愿服务表现的志愿者。
政策表述与事项
-/
def check_badc40058ed6_27 : Rule := ⟨"", [.encourage], .none, "社会团体、企业事业单位和其他组织招聘人员以及学校招收学生时，在同等条件下优先录用、聘用、录取有良好志愿服务表现的志愿者"⟩
theorem rule_badc40058ed6_27 (e : Evidence) (cs : List Claim) :
    review check_badc40058ed6_27 e cs = .matchesText ↔ applies check_badc40058ed6_27 e cs :=
  matches_iff check_badc40058ed6_27 e cs
example : tests check_badc40058ed6_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十二条（节选）　支持成立技术经理人行业协会，建立技术经理人服务和交流平台，推动形成省市协同的协作网络，开展项目对接、专业培训、跨行业交流、拓宽融资渠道等成果转化服务，加强行业自律自治。
政策表述与事项
-/
def check_efe234ed0d7d_12 : Rule := ⟨"", [.support], .none, "成立技术经理人行业协会，建立技术经理人服务和交流平台，推动形成省市协同的协作网络，开展项目对接、专业培训、跨行业交流、拓宽融资渠道等成果转化服务，加强行业自律自治"⟩
theorem rule_efe234ed0d7d_12 (e : Evidence) (cs : List Claim) :
    review check_efe234ed0d7d_12 e cs = .matchesText ↔ applies check_efe234ed0d7d_12 e cs :=
  matches_iff check_efe234ed0d7d_12 e cs
example : tests check_efe234ed0d7d_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第十六条（节选）　鼓励通过社会捐赠、赞助等方式，筹集拥军优属保障资金，解决优抚对象的特殊困难。
政策表述与方式
-/
def check_2947e2d52673_16 : Rule := ⟨"", [.encourage], .method "通过社会捐赠、赞助等方式", "筹集拥军优属保障资金，解决优抚对象的特殊困难"⟩
theorem rule_2947e2d52673_16 (e : Evidence) (cs : List Claim) :
    review check_2947e2d52673_16 e cs = .matchesText ↔ applies check_2947e2d52673_16 e cs :=
  matches_iff check_2947e2d52673_16 e cs
example : tests check_2947e2d52673_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十八条（节选）　鼓励和支持公民采取合法、适当的方式实施见义勇为行为，并按照有关规定给予表彰和奖励。
政策表述与事项
-/
def check_78a127bf9176_28 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当的方式实施见义勇为行为，并按照有关规定给予表彰和奖励"⟩
theorem rule_78a127bf9176_28 (e : Evidence) (cs : List Claim) :
    review check_78a127bf9176_28 e cs = .matchesText ↔ applies check_78a127bf9176_28 e cs :=
  matches_iff check_78a127bf9176_28 e cs
example : tests check_78a127bf9176_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第二十九条（节选）　鼓励和支持国家机关、企业事业单位、社会团体、学校和基层群众性自治组织利用本单位场所、设施设立爱心服务区，向社会开放停车场、文化体育设施和内部卫生设施。
政策表述与事项
-/
def check_78a127bf9176_29 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会团体、学校和基层群众性自治组织利用本单位场所、设施设立爱心服务区，向社会开放停车场、文化体育设施和内部卫生设施"⟩
theorem rule_78a127bf9176_29 (e : Evidence) (cs : List Claim) :
    review check_78a127bf9176_29 e cs = .matchesText ↔ applies check_78a127bf9176_29 e cs :=
  matches_iff check_78a127bf9176_29 e cs
example : tests check_78a127bf9176_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三十条（节选）　鼓励开展文明城市、文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动，并按照有关规定给予表彰。
政策表述与事项
-/
def check_78a127bf9176_30 : Rule := ⟨"", [.encourage], .none, "开展文明城市、文明村镇、文明单位、文明校园、文明家庭等精神文明创建活动，并按照有关规定给予表彰"⟩
theorem rule_78a127bf9176_30 (e : Evidence) (cs : List Claim) :
    review check_78a127bf9176_30 e cs = .matchesText ↔ applies check_78a127bf9176_30 e cs :=
  matches_iff check_78a127bf9176_30 e cs
example : tests check_78a127bf9176_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十三条（节选）　鼓励教育机构利用文物资源开展教育活动，建立中小学校素质教育基地，传播优秀传统文化。
政策表述与事项
-/
def check_c88ce677dfa7_33 : Rule := ⟨"", [.encourage], .none, "教育机构利用文物资源开展教育活动，建立中小学校素质教育基地，传播优秀传统文化"⟩
theorem rule_c88ce677dfa7_33 (e : Evidence) (cs : List Claim) :
    review check_c88ce677dfa7_33 e cs = .matchesText ↔ applies check_c88ce677dfa7_33 e cs :=
  matches_iff check_c88ce677dfa7_33 e cs
example : tests check_c88ce677dfa7_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第十二条（节选）　鼓励建设机械式智能化的立体停车场，并在项目申报、规划办理、用地保障等方面简化有关手续。
政策表述与事项
-/
def check_f48c7f0b6012_12 : Rule := ⟨"", [.encourage], .none, "建设机械式智能化的立体停车场，并在项目申报、规划办理、用地保障等方面简化有关手续"⟩
theorem rule_f48c7f0b6012_12 (e : Evidence) (cs : List Claim) :
    review check_f48c7f0b6012_12 e cs = .matchesText ↔ applies check_f48c7f0b6012_12 e cs :=
  matches_iff check_f48c7f0b6012_12 e cs
example : tests check_f48c7f0b6012_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十一条（节选）　鼓励政府投资建设的机动车公共停车场和路内停车泊位实行特许经营，通过招标等竞争性方式，公开选择运营主体。
政策表述与事项
-/
def check_f48c7f0b6012_21 : Rule := ⟨"", [.encourage], .none, "政府投资建设的机动车公共停车场和路内停车泊位实行特许经营，通过招标等竞争性方式，公开选择运营主体"⟩
theorem rule_f48c7f0b6012_21 (e : Evidence) (cs : List Claim) :
    review check_f48c7f0b6012_21 e cs = .matchesText ↔ applies check_f48c7f0b6012_21 e cs :=
  matches_iff check_f48c7f0b6012_21 e cs
example : tests check_f48c7f0b6012_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第八条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保和智能化的燃气新技术、新工艺和新产品。
政策表述与事项
-/
def check_4025f028eb97_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保和智能化的燃气新技术、新工艺和新产品"⟩
theorem rule_4025f028eb97_8 (e : Evidence) (cs : List Claim) :
    review check_4025f028eb97_8 e cs = .matchesText ↔ applies check_4025f028eb97_8 e cs :=
  matches_iff check_4025f028eb97_8 e cs
example : tests check_4025f028eb97_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第九条（节选）　鼓励、支持生活垃圾处理科技创新，促进新技术、新工艺的研发和应用，提高生活垃圾处理的智能化水平。
政策表述与事项
-/
def check_e29b95f24a95_9 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处理科技创新，促进新技术、新工艺的研发和应用，提高生活垃圾处理的智能化水平"⟩
theorem rule_e29b95f24a95_9 (e : Evidence) (cs : List Claim) :
    review check_e29b95f24a95_9 e cs = .matchesText ↔ applies check_e29b95f24a95_9 e cs :=
  matches_iff check_e29b95f24a95_9 e cs
example : tests check_e29b95f24a95_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十二条（节选）　鼓励建立知识产权保护志愿者服务队伍，组织学校、企业事业单位、科研机构、行业组织等社会力量参与知识产权保护工作。
政策表述与事项
-/
def check_f5d3abf38a96_22 : Rule := ⟨"", [.encourage], .none, "建立知识产权保护志愿者服务队伍，组织学校、企业事业单位、科研机构、行业组织等社会力量参与知识产权保护工作"⟩
theorem rule_f5d3abf38a96_22 (e : Evidence) (cs : List Claim) :
    review check_f5d3abf38a96_22 e cs = .matchesText ↔ applies check_f5d3abf38a96_22 e cs :=
  matches_iff check_f5d3abf38a96_22 e cs
example : tests check_f5d3abf38a96_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十九条（节选）　鼓励、支持高等院校、科研机构、企业事业单位建立产业知识产权联盟、建设运营重点产业专利池，推动知识产权与产业发展深度融合。
政策表述与事项
-/
def check_f5d3abf38a96_29 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构、企业事业单位建立产业知识产权联盟、建设运营重点产业专利池，推动知识产权与产业发展深度融合"⟩
theorem rule_f5d3abf38a96_29 (e : Evidence) (cs : List Claim) :
    review check_f5d3abf38a96_29 e cs = .matchesText ↔ applies check_f5d3abf38a96_29 e cs :=
  matches_iff check_f5d3abf38a96_29 e cs
example : tests check_f5d3abf38a96_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十九条（节选）　鼓励和支持专利代理机构拓展服务领域，开发信息服务产品，加大标准化数据供给，提供集成化专利转化运用解决方案。
政策表述与事项
-/
def check_f5d3abf38a96_39 : Rule := ⟨"", [.encourage, .support], .none, "专利代理机构拓展服务领域，开发信息服务产品，加大标准化数据供给，提供集成化专利转化运用解决方案"⟩
theorem rule_f5d3abf38a96_39 (e : Evidence) (cs : List Claim) :
    review check_f5d3abf38a96_39 e cs = .matchesText ↔ applies check_f5d3abf38a96_39 e cs :=
  matches_iff check_f5d3abf38a96_39 e cs
example : tests check_f5d3abf38a96_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十一条（节选）　鼓励高等学校、科研机构等利用自身设施设备和实验环境等科技资源，通过设立公众开放日、开发科普旅游项目等方式开展科普活动，与企业合作开发科普产品。
政策表述与事项
-/
def check_b98b59b26b32_21 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构等利用自身设施设备和实验环境等科技资源，通过设立公众开放日、开发科普旅游项目等方式开展科普活动，与企业合作开发科普产品"⟩
theorem rule_b98b59b26b32_21 (e : Evidence) (cs : List Claim) :
    review check_b98b59b26b32_21 e cs = .matchesText ↔ applies check_b98b59b26b32_21 e cs :=
  matches_iff check_b98b59b26b32_21 e cs
example : tests check_b98b59b26b32_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十三条（节选）　鼓励社会资本依法设立创业投资基金、并购投资基金、产业投资基金等股权投资基金，开展创业、产业投资。
政策表述与事项
-/
def check_9f4cb42d018c_33 : Rule := ⟨"", [.encourage], .none, "社会资本依法设立创业投资基金、并购投资基金、产业投资基金等股权投资基金，开展创业、产业投资"⟩
theorem rule_9f4cb42d018c_33 (e : Evidence) (cs : List Claim) :
    review check_9f4cb42d018c_33 e cs = .matchesText ↔ applies check_9f4cb42d018c_33 e cs :=
  matches_iff check_9f4cb42d018c_33 e cs
example : tests check_9f4cb42d018c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十九条（节选）　鼓励既有民用建筑节能改造时采用绿色建筑技术措施，设计安装太阳能、浅层地热能、空气能等可再生能源利用系统，对屋顶、外墙面等部位实施立体绿化。
政策表述与事项
-/
def check_70211215ceab_29 : Rule := ⟨"", [.encourage], .none, "既有民用建筑节能改造时采用绿色建筑技术措施，设计安装太阳能、浅层地热能、空气能等可再生能源利用系统，对屋顶、外墙面等部位实施立体绿化"⟩
theorem rule_70211215ceab_29 (e : Evidence) (cs : List Claim) :
    review check_70211215ceab_29 e cs = .matchesText ↔ applies check_70211215ceab_29 e cs :=
  matches_iff check_70211215ceab_29 e cs
example : tests check_70211215ceab_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十六条（节选）　引导和鼓励农村民用建筑采用乡土材料和传统工艺，推广应用建筑墙体保温、节能门窗、节水器具、节能型家电和太阳能光热、光伏等绿色建筑技术和材料。
政策表述与事项
-/
def check_70211215ceab_36 : Rule := ⟨"", [.guide, .encourage], .none, "农村民用建筑采用乡土材料和传统工艺，推广应用建筑墙体保温、节能门窗、节水器具、节能型家电和太阳能光热、光伏等绿色建筑技术和材料"⟩
theorem rule_70211215ceab_36 (e : Evidence) (cs : List Claim) :
    review check_70211215ceab_36 e cs = .matchesText ↔ applies check_70211215ceab_36 e cs :=
  matches_iff check_70211215ceab_36 e cs
example : tests check_70211215ceab_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十九条（节选）　鼓励绿色生态示范城区、新区开发、重点功能区等区域按照绿色生态城区标准实施规划建设，健全绿色生态城区管理制度，保障绿色生态城区运营。
政策表述与事项
-/
def check_70211215ceab_39 : Rule := ⟨"", [.encourage], .none, "绿色生态示范城区、新区开发、重点功能区等区域按照绿色生态城区标准实施规划建设，健全绿色生态城区管理制度，保障绿色生态城区运营"⟩
theorem rule_70211215ceab_39 (e : Evidence) (cs : List Claim) :
    review check_70211215ceab_39 e cs = .matchesText ↔ applies check_70211215ceab_39 e cs :=
  matches_iff check_70211215ceab_39 e cs
example : tests check_70211215ceab_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十三条（节选）　鼓励全装修住房设计与施工一体化、土建与内装一体化，推进适用材料及部品的应用，推广内装工业化生产方式，提高全装修住宅整体质量。
政策表述与事项
-/
def check_70211215ceab_43 : Rule := ⟨"", [.encourage], .none, "全装修住房设计与施工一体化、土建与内装一体化，推进适用材料及部品的应用，推广内装工业化生产方式，提高全装修住宅整体质量"⟩
theorem rule_70211215ceab_43 (e : Evidence) (cs : List Claim) :
    review check_70211215ceab_43 e cs = .matchesText ↔ applies check_70211215ceab_43 e cs :=
  matches_iff check_70211215ceab_43 e cs
example : tests check_70211215ceab_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五条（节选）　鼓励单位和个人进行道路交通安全志愿服务，协助交通警察维护道路交通秩序，宣传道路交通安全法律、法规。
政策表述与事项
-/
def check_c8b59d605363_5 : Rule := ⟨"", [.encourage], .none, "单位和个人进行道路交通安全志愿服务，协助交通警察维护道路交通秩序，宣传道路交通安全法律、法规"⟩
theorem rule_c8b59d605363_5 (e : Evidence) (cs : List Claim) :
    review check_c8b59d605363_5 e cs = .matchesText ↔ applies check_c8b59d605363_5 e cs :=
  matches_iff check_c8b59d605363_5 e cs
example : tests check_c8b59d605363_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
