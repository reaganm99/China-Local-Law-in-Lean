import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第九条（节选）　下列规范性文件，应当报送市人大常委会备案：（一）市人民政府规章；（二）市人民政府及其办公厅制定的行政规范性文件；
列举前两项分别核对
-/
def check_0c36f6d1d318_9 : Rule :=
  ⟨"下列规范性文件，应当报送市人大常委会备案", .must, "市人民政府规章", "市人民政府及其办公厅制定的行政规范性文件"⟩
theorem rule_0c36f6d1d318_9 (e : Evidence) (i : Position) :
    review check_0c36f6d1d318_9 e i = .fulfilled ↔
    e.applies check_0c36f6d1d318_9 i (words check_0c36f6d1d318_9 i) = .yes ∧
    e.fact check_0c36f6d1d318_9 i (words check_0c36f6d1d318_9 i) = .yes :=
  positive_iff check_0c36f6d1d318_9 e i
example : tests check_0c36f6d1d318_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十条（节选）　下列规范性文件，应当报送区人大常委会备案：（一）区人民政府及其办公室制定的行政规范性文件；（二）区监察委员会制定的监察规范性文件；
列举前两项分别核对
-/
def check_0c36f6d1d318_10 : Rule :=
  ⟨"下列规范性文件，应当报送区人大常委会备案", .must, "区人民政府及其办公室制定的行政规范性文件", "区监察委员会制定的监察规范性文件"⟩
theorem rule_0c36f6d1d318_10 (e : Evidence) (i : Position) :
    review check_0c36f6d1d318_10 e i = .fulfilled ↔
    e.applies check_0c36f6d1d318_10 i (words check_0c36f6d1d318_10 i) = .yes ∧
    e.fact check_0c36f6d1d318_10 i (words check_0c36f6d1d318_10 i) = .yes :=
  positive_iff check_0c36f6d1d318_10 e i
example : tests check_0c36f6d1d318_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十五条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_0c36f6d1d318_15 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央的重大决策部署和国家重大改革方向", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_0c36f6d1d318_15 (e : Evidence) (i : Position) :
    review check_0c36f6d1d318_15 e i = .fulfilled ↔
    e.applies check_0c36f6d1d318_15 i (words check_0c36f6d1d318_15 i) = .yes ∧
    e.fact check_0c36f6d1d318_15 i (words check_0c36f6d1d318_15 i) = .yes :=
  positive_iff check_0c36f6d1d318_15 e i
example : tests check_0c36f6d1d318_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第四条（节选）　市人大常委会讨论、决定重大事项的范围包括：（一）保证宪法和法律、行政法规，全国人大及其常委会决议、决定在本市遵守和执行的重大措施；（二）中共天津市委提出由市人大常委会讨论、决定的重大事项；
列举前两项归类核对
-/
def check_d4c2df3fc5cd_4 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项的范围包括", .member, "保证宪法和法律、行政法规，全国人大及其常委会决议、决定在本市遵守和执行的重大措施", "中共天津市委提出由市人大常委会讨论、决定的重大事项"⟩
theorem rule_d4c2df3fc5cd_4 (e : Evidence) (i : Position) :
    review check_d4c2df3fc5cd_4 e i = .listed ↔
    e.applies check_d4c2df3fc5cd_4 i (words check_d4c2df3fc5cd_4 i) = .yes ∧
    e.fact check_d4c2df3fc5cd_4 i (words check_d4c2df3fc5cd_4 i) = .yes :=
  positive_iff check_d4c2df3fc5cd_4 e i
example : tests check_d4c2df3fc5cd_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第六条（节选）　村集体资产包括下列范围：（一）法律规定属于村集体所有的土地、森林、山岭、草原、水面和滩涂等自然资源；（二）村集体经济组织所有的建筑物、道路、农业机械、机电设备、交通工具、通讯工具、牲畜、林木、农田水利设施和教育、科技、文化、卫生、体育设施等；
列举前两项归类核对
-/
def check_3983896a840e_6 : Rule :=
  ⟨"村集体资产包括下列范围", .member, "法律规定属于村集体所有的土地、森林、山岭、草原、水面和滩涂等自然资源", "村集体经济组织所有的建筑物、道路、农业机械、机电设备、交通工具、通讯工具、牲畜、林木、农田水利设施和教育、科技、文化、卫生、体育设施等"⟩
theorem rule_3983896a840e_6 (e : Evidence) (i : Position) :
    review check_3983896a840e_6 e i = .listed ↔
    e.applies check_3983896a840e_6 i (words check_3983896a840e_6 i) = .yes ∧
    e.fact check_3983896a840e_6 i (words check_3983896a840e_6 i) = .yes :=
  positive_iff check_3983896a840e_6 e i
example : tests check_3983896a840e_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十二条（节选）　选区设立选举领导小组，负责本选区的选举工作，其主要职责是：（一）划分选民小组，组织选民学习选举法和有关选举的文件；（二）办理选民登记，分发选民证；
列举前两项归类核对
-/
def check_6c08b68ed8d9_12 : Rule :=
  ⟨"选区设立选举领导小组，负责本选区的选举工作，其主要职责是", .member, "划分选民小组，组织选民学习选举法和有关选举的文件", "办理选民登记，分发选民证"⟩
theorem rule_6c08b68ed8d9_12 (e : Evidence) (i : Position) :
    review check_6c08b68ed8d9_12 e i = .listed ↔
    e.applies check_6c08b68ed8d9_12 i (words check_6c08b68ed8d9_12 i) = .yes ∧
    e.fact check_6c08b68ed8d9_12 i (words check_6c08b68ed8d9_12 i) = .yes :=
  positive_iff check_6c08b68ed8d9_12 e i
example : tests check_6c08b68ed8d9_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第三条（节选）　本条例所称地名包括：（一）市、区、乡、镇、街道办事处行政区划的名称；（二）山、河流、湖泊、洼淀、滩涂、岛屿等自然地理实体名称；
列举前两项归类核对
-/
def check_1deeda4d6617_3 : Rule :=
  ⟨"本条例所称地名包括", .member, "市、区、乡、镇、街道办事处行政区划的名称", "山、河流、湖泊、洼淀、滩涂、岛屿等自然地理实体名称"⟩
theorem rule_1deeda4d6617_3 (e : Evidence) (i : Position) :
    review check_1deeda4d6617_3 e i = .listed ↔
    e.applies check_1deeda4d6617_3 i (words check_1deeda4d6617_3 i) = .yes ∧
    e.fact check_1deeda4d6617_3 i (words check_1deeda4d6617_3 i) = .yes :=
  positive_iff check_1deeda4d6617_3 e i
example : tests check_1deeda4d6617_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第四条（节选）　本市城市更新的主要任务包括：（一）加强既有建筑改造利用；（二）推进城镇老旧小区整治改造；
列举前两项归类核对
-/
def check_b8083ba54a43_4 : Rule :=
  ⟨"本市城市更新的主要任务包括", .member, "加强既有建筑改造利用", "推进城镇老旧小区整治改造"⟩
theorem rule_b8083ba54a43_4 (e : Evidence) (i : Position) :
    review check_b8083ba54a43_4 e i = .listed ↔
    e.applies check_b8083ba54a43_4 i (words check_b8083ba54a43_4 i) = .yes ∧
    e.fact check_b8083ba54a43_4 i (words check_b8083ba54a43_4 i) = .yes :=
  positive_iff check_b8083ba54a43_4 e i
example : tests check_b8083ba54a43_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十五条（节选）　基本养老保险个人账户包括：（一）职工个人缴费的全部；（二）个人账户基金投资运营部分的收益；
列举前两项归类核对
-/
def check_8f06f2d45a09_15 : Rule :=
  ⟨"基本养老保险个人账户包括", .member, "职工个人缴费的全部", "个人账户基金投资运营部分的收益"⟩
theorem rule_8f06f2d45a09_15 (e : Evidence) (i : Position) :
    review check_8f06f2d45a09_15 e i = .listed ↔
    e.applies check_8f06f2d45a09_15 i (words check_8f06f2d45a09_15 i) = .yes ∧
    e.fact check_8f06f2d45a09_15 i (words check_8f06f2d45a09_15 i) = .yes :=
  positive_iff check_8f06f2d45a09_15 e i
example : tests check_8f06f2d45a09_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第十四条（节选）　本市就业困难人员的范围包括：（一）零就业家庭的成员；（二）残疾人；
列举前两项归类核对
-/
def check_afe5a4bb5fd6_14 : Rule :=
  ⟨"本市就业困难人员的范围包括", .member, "零就业家庭的成员", "残疾人"⟩
theorem rule_afe5a4bb5fd6_14 (e : Evidence) (i : Position) :
    review check_afe5a4bb5fd6_14 e i = .listed ↔
    e.applies check_afe5a4bb5fd6_14 i (words check_afe5a4bb5fd6_14 i) = .yes ∧
    e.fact check_afe5a4bb5fd6_14 i (words check_afe5a4bb5fd6_14 i) = .yes :=
  positive_iff check_afe5a4bb5fd6_14 e i
example : tests check_afe5a4bb5fd6_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十五条（节选）　市场监督管理部门应当按照法律、行政法规和国家有关规定开展市场主体登记、备案事项监督检查信息公示工作，还应当通过信用信息公示系统向社会公示以下信息：（一）人民法院或者市场监督管理部门依法认定市场主体名称应当停止使用的；（二）人民法院依据生效法律文书要求办理住所或者主要经营场所变更，或者市场监督管理部门依法认定市场主体在住所或者主要经营场所登记、多址信息申报中作出虚假承诺的；
列举前两项分别核对
-/
def check_7ca75783b055_15 : Rule :=
  ⟨"市场监督管理部门应当按照法律、行政法规和国家有关规定开展市场主体登记、备案事项监督检查信息公示工作，还应当通过信用信息公示系统向社会公示以下信息", .must, "人民法院或者市场监督管理部门依法认定市场主体名称应当停止使用的", "人民法院依据生效法律文书要求办理住所或者主要经营场所变更，或者市场监督管理部门依法认定市场主体在住所或者主要经营场所登记、多址信息申报中作出虚假承诺的"⟩
theorem rule_7ca75783b055_15 (e : Evidence) (i : Position) :
    review check_7ca75783b055_15 e i = .fulfilled ↔
    e.applies check_7ca75783b055_15 i (words check_7ca75783b055_15 i) = .yes ∧
    e.fact check_7ca75783b055_15 i (words check_7ca75783b055_15 i) = .yes :=
  positive_iff check_7ca75783b055_15 e i
example : tests check_7ca75783b055_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十条（节选）　下列项目必须公开招标：（一）全部使用国有资金投资、国有资金投资控股或者占主导地位的；（二）使用国家融资的；
列举前两项分别核对
-/
def check_ace1addfd1ec_10 : Rule :=
  ⟨"下列项目必须公开招标", .must, "全部使用国有资金投资、国有资金投资控股或者占主导地位的", "使用国家融资的"⟩
theorem rule_ace1addfd1ec_10 (e : Evidence) (i : Position) :
    review check_ace1addfd1ec_10 e i = .fulfilled ↔
    e.applies check_ace1addfd1ec_10 i (words check_ace1addfd1ec_10 i) = .yes ∧
    e.fact check_ace1addfd1ec_10 i (words check_ace1addfd1ec_10 i) = .yes :=
  positive_iff check_ace1addfd1ec_10 e i
example : tests check_ace1addfd1ec_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第二条（节选）　本市对法律、法规规定范围的各级各类教育实施教育督导，包括以下内容：（一）市、区人民政府对下级人民政府落实教育法律、法规、规章和国家教育方针、政策的督导；（二）市、区人民政府对本行政区域内的学校和其他教育机构（以下统称学校）教育工作的督导；
列举前两项归类核对
-/
def check_3335d2aa1361_2 : Rule :=
  ⟨"本市对法律、法规规定范围的各级各类教育实施教育督导，包括以下内容", .member, "市、区人民政府对下级人民政府落实教育法律、法规、规章和国家教育方针、政策的督导", "市、区人民政府对本行政区域内的学校和其他教育机构（以下统称学校）教育工作的督导"⟩
theorem rule_3335d2aa1361_2 (e : Evidence) (i : Position) :
    review check_3335d2aa1361_2 e i = .listed ↔
    e.applies check_3335d2aa1361_2 i (words check_3335d2aa1361_2 i) = .yes ∧
    e.fact check_3335d2aa1361_2 i (words check_3335d2aa1361_2 i) = .yes :=
  positive_iff check_3335d2aa1361_2 e i
example : tests check_3335d2aa1361_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十二条（节选）　未成年人的父母或者其他监护人的监护职责主要包括：（一）为未成年人提供生活、健康、安全等方面的保障；（二）关注未成年人的生理、心理状况和情感需求；
列举前两项归类核对
-/
def check_e3984df81cb9_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人的监护职责主要包括", .member, "为未成年人提供生活、健康、安全等方面的保障", "关注未成年人的生理、心理状况和情感需求"⟩
theorem rule_e3984df81cb9_12 (e : Evidence) (i : Position) :
    review check_e3984df81cb9_12 e i = .listed ↔
    e.applies check_e3984df81cb9_12 i (words check_e3984df81cb9_12 i) = .yes ∧
    e.fact check_e3984df81cb9_12 i (words check_e3984df81cb9_12 i) = .yes :=
  positive_iff check_e3984df81cb9_12 e i
example : tests check_e3984df81cb9_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第六十三条（节选）　未成年人保护工作协调机制主要承担以下职责：（一）贯彻未成年人保护的决策部署和工作要求，保障未成年人保护相关法律、法规和政策措施的实施；（二）统筹协调未成年人保护工作，研究解决未成年人保护工作中的重大问题，协调推进未成年人保护规划的制定和实施，推动完善未成年人保护工作的政策、措施、标准和制度；
列举前两项归类核对
-/
def check_e3984df81cb9_63 : Rule :=
  ⟨"未成年人保护工作协调机制主要承担以下职责", .member, "贯彻未成年人保护的决策部署和工作要求，保障未成年人保护相关法律、法规和政策措施的实施", "统筹协调未成年人保护工作，研究解决未成年人保护工作中的重大问题，协调推进未成年人保护规划的制定和实施，推动完善未成年人保护工作的政策、措施、标准和制度"⟩
theorem rule_e3984df81cb9_63 (e : Evidence) (i : Position) :
    review check_e3984df81cb9_63 e i = .listed ↔
    e.applies check_e3984df81cb9_63 i (words check_e3984df81cb9_63 i) = .yes ∧
    e.fact check_e3984df81cb9_63 i (words check_e3984df81cb9_63 i) = .yes :=
  positive_iff check_e3984df81cb9_63 e i
example : tests check_e3984df81cb9_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第六条（节选）　市和区、县人民政府残疾人工作委员会负责本行政区域内有关残疾人事业的组织、协调、指导、督促工作，其主要职责是：（一）宣传保障残疾人的法律、法规和规章，并对其实施情况进行监督检查；（二）建立残疾人工作考核机制，每年对委员会各成员单位履行残疾人工作职责情况进行考核评估；
列举前两项归类核对
-/
def check_f1feda06fcc4_6 : Rule :=
  ⟨"市和区、县人民政府残疾人工作委员会负责本行政区域内有关残疾人事业的组织、协调、指导、督促工作，其主要职责是", .member, "宣传保障残疾人的法律、法规和规章，并对其实施情况进行监督检查", "建立残疾人工作考核机制，每年对委员会各成员单位履行残疾人工作职责情况进行考核评估"⟩
theorem rule_f1feda06fcc4_6 (e : Evidence) (i : Position) :
    review check_f1feda06fcc4_6 e i = .listed ↔
    e.applies check_f1feda06fcc4_6 i (words check_f1feda06fcc4_6 i) = .yes ∧
    e.fact check_f1feda06fcc4_6 i (words check_f1feda06fcc4_6 i) = .yes :=
  positive_iff check_f1feda06fcc4_6 e i
example : tests check_f1feda06fcc4_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十五条（节选）　统计检查员由市统计行政管理部门委任，其职责是：（一）宣传贯彻统计法律、法规，并检查其实施情况；（二）督促本地区、本部门所属单位建立健全统计工作的规章制度，并检查其执行情况；
列举前两项归类核对
-/
def check_4f213ae6c14b_25 : Rule :=
  ⟨"统计检查员由市统计行政管理部门委任，其职责是", .member, "宣传贯彻统计法律、法规，并检查其实施情况", "督促本地区、本部门所属单位建立健全统计工作的规章制度，并检查其执行情况"⟩
theorem rule_4f213ae6c14b_25 (e : Evidence) (i : Position) :
    review check_4f213ae6c14b_25 e i = .listed ↔
    e.applies check_4f213ae6c14b_25 i (words check_4f213ae6c14b_25 i) = .yes ∧
    e.fact check_4f213ae6c14b_25 i (words check_4f213ae6c14b_25 i) = .yes :=
  positive_iff check_4f213ae6c14b_25 e i
example : tests check_4f213ae6c14b_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三十一条（节选）　用能单位应当建立健全以下节能制度和措施：（一）节能目标责任制和节能奖惩制度；（二）节能计划和节能技术措施；
列举前两项分别核对
-/
def check_bd5974a5473a_31 : Rule :=
  ⟨"用能单位应当建立健全以下节能制度和措施", .must, "节能目标责任制和节能奖惩制度", "节能计划和节能技术措施"⟩
theorem rule_bd5974a5473a_31 (e : Evidence) (i : Position) :
    review check_bd5974a5473a_31 e i = .fulfilled ↔
    e.applies check_bd5974a5473a_31 i (words check_bd5974a5473a_31 i) = .yes ∧
    e.fact check_bd5974a5473a_31 i (words check_bd5974a5473a_31 i) = .yes :=
  positive_iff check_bd5974a5473a_31 e i
example : tests check_bd5974a5473a_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十八条（节选）　见义勇为人员奖励和保护经费来源包括：（一）市和区人民政府财政拨款；（二）自然人、法人和非法人组织的捐赠；
列举前两项归类核对
-/
def check_43572fc1f7f1_28 : Rule :=
  ⟨"见义勇为人员奖励和保护经费来源包括", .member, "市和区人民政府财政拨款", "自然人、法人和非法人组织的捐赠"⟩
theorem rule_43572fc1f7f1_28 (e : Evidence) (i : Position) :
    review check_43572fc1f7f1_28 e i = .listed ↔
    e.applies check_43572fc1f7f1_28 i (words check_43572fc1f7f1_28 i) = .yes ∧
    e.fact check_43572fc1f7f1_28 i (words check_43572fc1f7f1_28 i) = .yes :=
  positive_iff check_43572fc1f7f1_28 e i
example : tests check_43572fc1f7f1_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十二条（节选）　园区管委会的职责是：（一）贯彻实施国家和本市发展高新技术产业的法律、法规和有关规定，为高新技术产业的发展创造良好环境；（二）制订园区高新技术产业发展规划，经市人民政府批准后，组织实施；
列举前两项归类核对
-/
def check_680d457bf860_12 : Rule :=
  ⟨"园区管委会的职责是", .member, "贯彻实施国家和本市发展高新技术产业的法律、法规和有关规定，为高新技术产业的发展创造良好环境", "制订园区高新技术产业发展规划，经市人民政府批准后，组织实施"⟩
theorem rule_680d457bf860_12 (e : Evidence) (i : Position) :
    review check_680d457bf860_12 e i = .listed ↔
    e.applies check_680d457bf860_12 i (words check_680d457bf860_12 i) = .yes ∧
    e.fact check_680d457bf860_12 i (words check_680d457bf860_12 i) = .yes :=
  positive_iff check_680d457bf860_12 e i
example : tests check_680d457bf860_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
