import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十九条（节选）　主席团在人民代表大会闭会期间行使下列职权：（一）选择关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告；（二）检查、监督本级人民代表大会决议、决定的执行情况，提出意见和建议；
列举前两项归类核对
-/
def check_4e7888ee4e7a_19 : Rule :=
  ⟨"主席团在人民代表大会闭会期间行使下列职权", .member, "选择关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告", "检查、监督本级人民代表大会决议、决定的执行情况，提出意见和建议"⟩
theorem rule_4e7888ee4e7a_19 (e : Evidence) (i : Position) :
    review check_4e7888ee4e7a_19 e i = .listed ↔
    e.applies check_4e7888ee4e7a_19 i (words check_4e7888ee4e7a_19 i) = .yes ∧
    e.fact check_4e7888ee4e7a_19 i (words check_4e7888ee4e7a_19 i) = .yes :=
  positive_iff check_4e7888ee4e7a_19 e i
example : tests check_4e7888ee4e7a_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十三条（节选）　人民调解委员会的任务包括：（一）调解民间纠纷，促进社会和谐；（二）开展民间纠纷排查，预防民间纠纷发生与纠纷激化；
列举前两项归类核对
-/
def check_b073536c1d8f_13 : Rule :=
  ⟨"人民调解委员会的任务包括", .member, "调解民间纠纷，促进社会和谐", "开展民间纠纷排查，预防民间纠纷发生与纠纷激化"⟩
theorem rule_b073536c1d8f_13 (e : Evidence) (i : Position) :
    review check_b073536c1d8f_13 e i = .listed ↔
    e.applies check_b073536c1d8f_13 i (words check_b073536c1d8f_13 i) = .yes ∧
    e.fact check_b073536c1d8f_13 i (words check_b073536c1d8f_13 i) = .yes :=
  positive_iff check_b073536c1d8f_13 e i
example : tests check_b073536c1d8f_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十二条（节选）　公共图书馆应当免费向社会公众提供下列服务：（一）文献信息查询、借阅；（二）阅览室、自习室等公共空间设施场地开放；
列举前两项分别核对
-/
def check_3b1abaed1961_32 : Rule :=
  ⟨"公共图书馆应当免费向社会公众提供下列服务", .must, "文献信息查询、借阅", "阅览室、自习室等公共空间设施场地开放"⟩
theorem rule_3b1abaed1961_32 (e : Evidence) (i : Position) :
    review check_3b1abaed1961_32 e i = .fulfilled ↔
    e.applies check_3b1abaed1961_32 i (words check_3b1abaed1961_32 i) = .yes ∧
    e.fact check_3b1abaed1961_32 i (words check_3b1abaed1961_32 i) = .yes :=
  positive_iff check_3b1abaed1961_32 e i
example : tests check_3b1abaed1961_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十一条（节选）　居家社区养老服务主要包括下列内容：（一）助餐、助浴、助行、助洁、助急、助购、助医等日常生活服务；（二）健康管理、家庭护理、康复理疗等健康服务；
列举前两项归类核对
-/
def check_452161a4cf5b_31 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .member, "助餐、助浴、助行、助洁、助急、助购、助医等日常生活服务", "健康管理、家庭护理、康复理疗等健康服务"⟩
theorem rule_452161a4cf5b_31 (e : Evidence) (i : Position) :
    review check_452161a4cf5b_31 e i = .listed ↔
    e.applies check_452161a4cf5b_31 i (words check_452161a4cf5b_31 i) = .yes ∧
    e.fact check_452161a4cf5b_31 i (words check_452161a4cf5b_31 i) = .yes :=
  positive_iff check_452161a4cf5b_31 e i
example : tests check_452161a4cf5b_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第八条（节选）　省、市、州农业技术推广机构的主要职责是：（一）参与编制农业技术推广长远规划和年度计划；（二）负责重大科技成果的推广和先进技术的引进，提高科技成果的转化率与覆盖率；
列举前两项归类核对
-/
def check_84fb2e1917f4_8 : Rule :=
  ⟨"省、市、州农业技术推广机构的主要职责是", .member, "参与编制农业技术推广长远规划和年度计划", "负责重大科技成果的推广和先进技术的引进，提高科技成果的转化率与覆盖率"⟩
theorem rule_84fb2e1917f4_8 (e : Evidence) (i : Position) :
    review check_84fb2e1917f4_8 e i = .listed ↔
    e.applies check_84fb2e1917f4_8 i (words check_84fb2e1917f4_8 i) = .yes ∧
    e.fact check_84fb2e1917f4_8 i (words check_84fb2e1917f4_8 i) = .yes :=
  positive_iff check_84fb2e1917f4_8 e i
example : tests check_84fb2e1917f4_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第九条（节选）　县级农业技术推广机构的主要职责是：（一）参与制定并实施全县农业技术推广计划；（二）总结推广本地先进经验，引进新技术；
列举前两项归类核对
-/
def check_84fb2e1917f4_9 : Rule :=
  ⟨"县级农业技术推广机构的主要职责是", .member, "参与制定并实施全县农业技术推广计划", "总结推广本地先进经验，引进新技术"⟩
theorem rule_84fb2e1917f4_9 (e : Evidence) (i : Position) :
    review check_84fb2e1917f4_9 e i = .listed ↔
    e.applies check_84fb2e1917f4_9 i (words check_84fb2e1917f4_9 i) = .yes ∧
    e.fact check_84fb2e1917f4_9 i (words check_84fb2e1917f4_9 i) = .yes :=
  positive_iff check_84fb2e1917f4_9 e i
example : tests check_84fb2e1917f4_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第十条（节选）　乡、镇农业技术推广机构的主要职责是：（一）宣传、普及农业技术知识，培训农民技术员、科技示范户；（二）推广科技成果和实用技术；
列举前两项归类核对
-/
def check_84fb2e1917f4_10 : Rule :=
  ⟨"乡、镇农业技术推广机构的主要职责是", .member, "宣传、普及农业技术知识，培训农民技术员、科技示范户", "推广科技成果和实用技术"⟩
theorem rule_84fb2e1917f4_10 (e : Evidence) (i : Position) :
    review check_84fb2e1917f4_10 e i = .listed ↔
    e.applies check_84fb2e1917f4_10 i (words check_84fb2e1917f4_10 i) = .yes ∧
    e.fact check_84fb2e1917f4_10 i (words check_84fb2e1917f4_10 i) = .yes :=
  positive_iff check_84fb2e1917f4_10 e i
example : tests check_84fb2e1917f4_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第六条（节选）　集体资产包括：（一）依法属于集体所有的耕地、园地、林地、牧草地、水面、未利用地等自然资源；（二）集体经济组织投资投劳形成的建筑物、农田水利、电力、乡村道路、机械、交通工具、通讯、文教、卫生、体育等设施；
列举前两项归类核对
-/
def check_32375b969118_6 : Rule :=
  ⟨"集体资产包括", .member, "依法属于集体所有的耕地、园地、林地、牧草地、水面、未利用地等自然资源", "集体经济组织投资投劳形成的建筑物、农田水利、电力、乡村道路、机械、交通工具、通讯、文教、卫生、体育等设施"⟩
theorem rule_32375b969118_6 (e : Evidence) (i : Position) :
    review check_32375b969118_6 e i = .listed ↔
    e.applies check_32375b969118_6 i (words check_32375b969118_6 i) = .yes ∧
    e.fact check_32375b969118_6 i (words check_32375b969118_6 i) = .yes :=
  positive_iff check_32375b969118_6 e i
example : tests check_32375b969118_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十六条（节选）　集体经济组织负责集体资产的日常管理工作，其职责是：（一）组织实施成员大会或者成员代表大会关于集体资产管理的决定；（二）制定和执行集体资产管理制度，保障集体资产保值增值；
列举前两项归类核对
-/
def check_32375b969118_16 : Rule :=
  ⟨"集体经济组织负责集体资产的日常管理工作，其职责是", .member, "组织实施成员大会或者成员代表大会关于集体资产管理的决定", "制定和执行集体资产管理制度，保障集体资产保值增值"⟩
theorem rule_32375b969118_16 (e : Evidence) (i : Position) :
    review check_32375b969118_16 e i = .listed ↔
    e.applies check_32375b969118_16 i (words check_32375b969118_16 i) = .yes ∧
    e.fact check_32375b969118_16 i (words check_32375b969118_16 i) = .yes :=
  positive_iff check_32375b969118_16 e i
example : tests check_32375b969118_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十六条（节选）　代表资格审查的主要内容：（一）代表候选人的提出、确定是否符合法定程序；（二）代表候选人名额是否符合法定的差额比例；
列举前两项归类核对
-/
def check_e5d95655f0a8_46 : Rule :=
  ⟨"代表资格审查的主要内容", .member, "代表候选人的提出、确定是否符合法定程序", "代表候选人名额是否符合法定的差额比例"⟩
theorem rule_e5d95655f0a8_46 (e : Evidence) (i : Position) :
    review check_e5d95655f0a8_46 e i = .listed ↔
    e.applies check_e5d95655f0a8_46 i (words check_e5d95655f0a8_46 i) = .yes ∧
    e.fact check_e5d95655f0a8_46 i (words check_e5d95655f0a8_46 i) = .yes :=
  positive_iff check_e5d95655f0a8_46 e i
example : tests check_e5d95655f0a8_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第九条（节选）　地质环境影响评价包括：（一）对地质环境特征、主要地质环境问题及其对居民生存影响的评价；（二）对地质环境质量的评价和地质环境问题防治对策。
列举前两项归类核对
-/
def check_fcf593e694bf_9 : Rule :=
  ⟨"地质环境影响评价包括", .member, "对地质环境特征、主要地质环境问题及其对居民生存影响的评价", "对地质环境质量的评价和地质环境问题防治对策"⟩
theorem rule_fcf593e694bf_9 (e : Evidence) (i : Position) :
    review check_fcf593e694bf_9 e i = .listed ↔
    e.applies check_fcf593e694bf_9 i (words check_fcf593e694bf_9 i) = .yes ∧
    e.fact check_fcf593e694bf_9 i (words check_fcf593e694bf_9 i) = .yes :=
  positive_iff check_fcf593e694bf_9 e i
example : tests check_fcf593e694bf_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第四十七条（节选）　扶贫项目主要分为：（一）产业扶贫项目；（二）扶贫对象基本生产生活条件改善项目；
列举前两项归类核对
-/
def check_fbfe4831ebdb_47 : Rule :=
  ⟨"扶贫项目主要分为", .member, "产业扶贫项目", "扶贫对象基本生产生活条件改善项目"⟩
theorem rule_fbfe4831ebdb_47 (e : Evidence) (i : Position) :
    review check_fbfe4831ebdb_47 e i = .listed ↔
    e.applies check_fbfe4831ebdb_47 i (words check_fbfe4831ebdb_47 i) = .yes ∧
    e.fact check_fbfe4831ebdb_47 i (words check_fbfe4831ebdb_47 i) = .yes :=
  positive_iff check_fbfe4831ebdb_47 e i
example : tests check_fbfe4831ebdb_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第十二条（节选）　公共就业服务机构应当免费为劳动者提供以下服务：（一）就业政策法规咨询；（二）职业供求信息、市场工资指导价位信息和职业培训信息发布；
列举前两项分别核对
-/
def check_4517c8e3a9c4_12 : Rule :=
  ⟨"公共就业服务机构应当免费为劳动者提供以下服务", .must, "就业政策法规咨询", "职业供求信息、市场工资指导价位信息和职业培训信息发布"⟩
theorem rule_4517c8e3a9c4_12 (e : Evidence) (i : Position) :
    review check_4517c8e3a9c4_12 e i = .fulfilled ↔
    e.applies check_4517c8e3a9c4_12 i (words check_4517c8e3a9c4_12 i) = .yes ∧
    e.fact check_4517c8e3a9c4_12 i (words check_4517c8e3a9c4_12 i) = .yes :=
  positive_iff check_4517c8e3a9c4_12 e i
example : tests check_4517c8e3a9c4_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第十三条（节选）　公共就业服务机构应当免费为用人单位提供以下服务：（一）招聘指导；（二）代理招聘；
列举前两项分别核对
-/
def check_4517c8e3a9c4_13 : Rule :=
  ⟨"公共就业服务机构应当免费为用人单位提供以下服务", .must, "招聘指导", "代理招聘"⟩
theorem rule_4517c8e3a9c4_13 (e : Evidence) (i : Position) :
    review check_4517c8e3a9c4_13 e i = .fulfilled ↔
    e.applies check_4517c8e3a9c4_13 i (words check_4517c8e3a9c4_13 i) = .yes ∧
    e.fact check_4517c8e3a9c4_13 i (words check_4517c8e3a9c4_13 i) = .yes :=
  positive_iff check_4517c8e3a9c4_13 e i
example : tests check_4517c8e3a9c4_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第八条（节选）　县级以上人民政府广播电视行政管理部门的主要职责是：（一）组织实施有关广播电视的法律、法规；（二）制定并组织实施本行政区域内广播电视覆盖网发展规划；
列举前两项归类核对
-/
def check_375899f30040_8 : Rule :=
  ⟨"县级以上人民政府广播电视行政管理部门的主要职责是", .member, "组织实施有关广播电视的法律、法规", "制定并组织实施本行政区域内广播电视覆盖网发展规划"⟩
theorem rule_375899f30040_8 (e : Evidence) (i : Position) :
    review check_375899f30040_8 e i = .listed ↔
    e.applies check_375899f30040_8 i (words check_375899f30040_8 i) = .yes ∧
    e.fact check_375899f30040_8 i (words check_375899f30040_8 i) = .yes :=
  positive_iff check_375899f30040_8 e i
example : tests check_375899f30040_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十四条（节选）　公民、法人或者其他组织需要使用有条件开放的政府数据的，应当通过政府数据开放平台向数据提供部门提出申请，申请内容包括：（一）申请人的姓名或者名称、身份证明、联系方式；（二）申请开放政府数据的名称、类型、内容或者便于数据提供部门查询的其他特征性描述；
列举前两项归类核对
-/
def check_edf5d9e01731_24 : Rule :=
  ⟨"公民、法人或者其他组织需要使用有条件开放的政府数据的，应当通过政府数据开放平台向数据提供部门提出申请，申请内容包括", .member, "申请人的姓名或者名称、身份证明、联系方式", "申请开放政府数据的名称、类型、内容或者便于数据提供部门查询的其他特征性描述"⟩
theorem rule_edf5d9e01731_24 (e : Evidence) (i : Position) :
    review check_edf5d9e01731_24 e i = .listed ↔
    e.applies check_edf5d9e01731_24 i (words check_edf5d9e01731_24 i) = .yes ∧
    e.fact check_edf5d9e01731_24 i (words check_edf5d9e01731_24 i) = .yes :=
  positive_iff check_edf5d9e01731_24 e i
example : tests check_edf5d9e01731_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当履行下列监护职责：（一）为未成年人提供生活、健康、安全等方面的保障；（二）关注未成年人的生理、心理状况和情感需求，对进入青春期的未成年子女正确地给予生理上、心理上的教育和指导；
列举前两项分别核对
-/
def check_89d8fa268aac_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当履行下列监护职责", .must, "为未成年人提供生活、健康、安全等方面的保障", "关注未成年人的生理、心理状况和情感需求，对进入青春期的未成年子女正确地给予生理上、心理上的教育和指导"⟩
theorem rule_89d8fa268aac_11 (e : Evidence) (i : Position) :
    review check_89d8fa268aac_11 e i = .fulfilled ↔
    e.applies check_89d8fa268aac_11 i (words check_89d8fa268aac_11 i) = .yes ∧
    e.fact check_89d8fa268aac_11 i (words check_89d8fa268aac_11 i) = .yes :=
  positive_iff check_89d8fa268aac_11 e i
example : tests check_89d8fa268aac_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第九条（节选）　从事经营性的殡葬服务业的，应当具备以下条件：（一）符合城乡规划布局；（二）有固定的场所；
列举前两项分别核对
-/
def check_d2ece5196b79_9 : Rule :=
  ⟨"从事经营性的殡葬服务业的，应当具备以下条件", .must, "符合城乡规划布局", "有固定的场所"⟩
theorem rule_d2ece5196b79_9 (e : Evidence) (i : Position) :
    review check_d2ece5196b79_9 e i = .fulfilled ↔
    e.applies check_d2ece5196b79_9 i (words check_d2ece5196b79_9 i) = .yes ∧
    e.fact check_d2ece5196b79_9 i (words check_d2ece5196b79_9 i) = .yes :=
  positive_iff check_d2ece5196b79_9 e i
example : tests check_d2ece5196b79_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第四十八条（节选）　县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当主动公开下列政府生态环境信息：（一）生态环境保护法律、法规、规章和规范性文件；（二）各类生态功能区区划、生态保护红线的区域范围及管控措施；
列举前两项分别核对
-/
def check_99ecb89ee271_48 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当主动公开下列政府生态环境信息", .must, "生态环境保护法律、法规、规章和规范性文件", "各类生态功能区区划、生态保护红线的区域范围及管控措施"⟩
theorem rule_99ecb89ee271_48 (e : Evidence) (i : Position) :
    review check_99ecb89ee271_48 e i = .fulfilled ↔
    e.applies check_99ecb89ee271_48 i (words check_99ecb89ee271_48 i) = .yes ∧
    e.fact check_99ecb89ee271_48 i (words check_99ecb89ee271_48 i) = .yes :=
  positive_iff check_99ecb89ee271_48 e i
example : tests check_99ecb89ee271_48 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第七十六条（节选）　本条例所称严重事故隐患，包括以下情形：（一）非法生产或者利用废旧零部件拼装的电梯；（二）主要部件、安全保护装置失效或者缺失的电梯；
列举前两项归类核对
-/
def check_66b9ba44518c_76 : Rule :=
  ⟨"本条例所称严重事故隐患，包括以下情形", .member, "非法生产或者利用废旧零部件拼装的电梯", "主要部件、安全保护装置失效或者缺失的电梯"⟩
theorem rule_66b9ba44518c_76 (e : Evidence) (i : Position) :
    review check_66b9ba44518c_76 e i = .listed ↔
    e.applies check_66b9ba44518c_76 i (words check_66b9ba44518c_76 i) = .yes ∧
    e.fact check_66b9ba44518c_76 i (words check_66b9ba44518c_76 i) = .yes :=
  positive_iff check_66b9ba44518c_76 e i
example : tests check_66b9ba44518c_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十三条（节选）　矛盾纠纷化解途径包括：（一）协商和解；（二）人民调解、行业性专业性调解、商事调解组织或者其他具有调解职能的组织和个人调解；
列举前两项归类核对
-/
def check_5c30ecbae853_23 : Rule :=
  ⟨"矛盾纠纷化解途径包括", .member, "协商和解", "人民调解、行业性专业性调解、商事调解组织或者其他具有调解职能的组织和个人调解"⟩
theorem rule_5c30ecbae853_23 (e : Evidence) (i : Position) :
    review check_5c30ecbae853_23 e i = .listed ↔
    e.applies check_5c30ecbae853_23 i (words check_5c30ecbae853_23 i) = .yes ∧
    e.fact check_5c30ecbae853_23 i (words check_5c30ecbae853_23 i) = .yes :=
  positive_iff check_5c30ecbae853_23 e i
example : tests check_5c30ecbae853_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十条（节选）　科协基层组织包括：（一）乡镇、街道、村、社区设立的科学技术相关协会；（二）科学技术研究开发机构、企业、学校、医院等单位设立的科学技术相关协会；
列举前两项归类核对
-/
def check_bd5939e331e1_10 : Rule :=
  ⟨"科协基层组织包括", .member, "乡镇、街道、村、社区设立的科学技术相关协会", "科学技术研究开发机构、企业、学校、医院等单位设立的科学技术相关协会"⟩
theorem rule_bd5939e331e1_10 (e : Evidence) (i : Position) :
    review check_bd5939e331e1_10 e i = .listed ↔
    e.applies check_bd5939e331e1_10 i (words check_bd5939e331e1_10 i) = .yes ∧
    e.fact check_bd5939e331e1_10 i (words check_bd5939e331e1_10 i) = .yes :=
  positive_iff check_bd5939e331e1_10 e i
example : tests check_bd5939e331e1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十八条（节选）　行政首长负责制的主要内容：（一）贯彻实施国家有关防洪的法律、法规和政策，组织制定有关防洪规划和措施；（二）建立健全防汛指挥机构及其办事机构；
列举前两项归类核对
-/
def check_a817a50ad380_18 : Rule :=
  ⟨"行政首长负责制的主要内容", .member, "贯彻实施国家有关防洪的法律、法规和政策，组织制定有关防洪规划和措施", "建立健全防汛指挥机构及其办事机构"⟩
theorem rule_a817a50ad380_18 (e : Evidence) (i : Position) :
    review check_a817a50ad380_18 e i = .listed ↔
    e.applies check_a817a50ad380_18 i (words check_a817a50ad380_18 i) = .yes ∧
    e.fact check_a817a50ad380_18 i (words check_a817a50ad380_18 i) = .yes :=
  positive_iff check_a817a50ad380_18 e i
example : tests check_a817a50ad380_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十条（节选）　县级以上人民政府防汛指挥机构的主要职责：（一）指挥防汛抗洪抢险工作，组织协调处理有关问题；（二）负责实施汛前检查和清障，督促有关部门及时处理影响安全度汛的有关问题；
列举前两项归类核对
-/
def check_a817a50ad380_20 : Rule :=
  ⟨"县级以上人民政府防汛指挥机构的主要职责", .member, "指挥防汛抗洪抢险工作，组织协调处理有关问题", "负责实施汛前检查和清障，督促有关部门及时处理影响安全度汛的有关问题"⟩
theorem rule_a817a50ad380_20 (e : Evidence) (i : Position) :
    review check_a817a50ad380_20 e i = .listed ↔
    e.applies check_a817a50ad380_20 i (words check_a817a50ad380_20 i) = .yes ∧
    e.fact check_a817a50ad380_20 i (words check_a817a50ad380_20 i) = .yes :=
  positive_iff check_a817a50ad380_20 e i
example : tests check_a817a50ad380_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十七条（节选）　县级以上人民政府文化主管部门应当采取下列措施支持非物质文化遗产代表性项目的代表性传承人和保护责任单位开展传承活动：（一）记录、整理、出版有关技艺资料；（二）提供必要的传承活动场所；
列举前两项分别核对
-/
def check_7fb59c48724e_27 : Rule :=
  ⟨"县级以上人民政府文化主管部门应当采取下列措施支持非物质文化遗产代表性项目的代表性传承人和保护责任单位开展传承活动", .must, "记录、整理、出版有关技艺资料", "提供必要的传承活动场所"⟩
theorem rule_7fb59c48724e_27 (e : Evidence) (i : Position) :
    review check_7fb59c48724e_27 e i = .fulfilled ↔
    e.applies check_7fb59c48724e_27 i (words check_7fb59c48724e_27 i) = .yes ∧
    e.fact check_7fb59c48724e_27 i (words check_7fb59c48724e_27 i) = .yes :=
  positive_iff check_7fb59c48724e_27 e i
example : tests check_7fb59c48724e_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十条（节选）　黔中水利枢纽工程管理范围包括：（一）依法征收征用的土地和水域；（二）水库工程校核洪水位以下区域；
列举前两项归类核对
-/
def check_707974229dac_10 : Rule :=
  ⟨"黔中水利枢纽工程管理范围包括", .member, "依法征收征用的土地和水域", "水库工程校核洪水位以下区域"⟩
theorem rule_707974229dac_10 (e : Evidence) (i : Position) :
    review check_707974229dac_10 e i = .listed ↔
    e.applies check_707974229dac_10 i (words check_707974229dac_10 i) = .yes ∧
    e.fact check_707974229dac_10 i (words check_707974229dac_10 i) = .yes :=
  positive_iff check_707974229dac_10 e i
example : tests check_707974229dac_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十一条（节选）　黔中水利枢纽工程保护范围包括：（一）坝址以上、库区两岸（包括干、支流）管理范围以上至第一道分水岭脊线之间的陆地；（二）大坝、溢洪道及泄洪放空洞、发电引水隧洞、灌溉及供水隧洞、电站厂房、变电站工程管理范围边界两侧外延二百米之间区域；
列举前两项归类核对
-/
def check_707974229dac_11 : Rule :=
  ⟨"黔中水利枢纽工程保护范围包括", .member, "坝址以上、库区两岸（包括干、支流）管理范围以上至第一道分水岭脊线之间的陆地", "大坝、溢洪道及泄洪放空洞、发电引水隧洞、灌溉及供水隧洞、电站厂房、变电站工程管理范围边界两侧外延二百米之间区域"⟩
theorem rule_707974229dac_11 (e : Evidence) (i : Position) :
    review check_707974229dac_11 e i = .listed ↔
    e.applies check_707974229dac_11 i (words check_707974229dac_11 i) = .yes ∧
    e.fact check_707974229dac_11 i (words check_707974229dac_11 i) = .yes :=
  positive_iff check_707974229dac_11 e i
example : tests check_707974229dac_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
