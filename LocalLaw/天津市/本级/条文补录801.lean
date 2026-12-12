import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第六条（节选）　教育、经济、科技、卫生、劳动、财政、物价等部门应当按照各自职责做好继续教育以及相关工作。
职责分工事项
-/
def check_3045d1dfb912_6 : Rule := ⟨.allocated, "教育、经济、科技、卫生、劳动、财政、物价等部门", "做好继续教育以及相关工作"⟩
theorem rule_3045d1dfb912_6 (x : Record) :
    assess check_3045d1dfb912_6 x = .missing ↔
      x.inScope check_3045d1dfb912_6.office check_3045d1dfb912_6.matter = .yes ∧
      allocation check_3045d1dfb912_6 x = .yes ∧ x.performed check_3045d1dfb912_6.office check_3045d1dfb912_6.matter = .no :=
  missing_iff _ _
example : tests check_3045d1dfb912_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第四条（节选）　发展改革、教育、科技、工业和信息化、财政、人力资源和社会保障、商务、卫生健康、地方金融管理等部门应当按照各自职责做好专利促进相关工作。
职责分工事项
-/
def check_2e1a026705c4_4 : Rule := ⟨.allocated, "发展改革、教育、科技、工业和信息化、财政、人力资源和社会保障、商务、卫生健康、地方金融管理等部门", "做好专利促进相关工作"⟩
theorem rule_2e1a026705c4_4 (x : Record) :
    assess check_2e1a026705c4_4 x = .missing ↔
      x.inScope check_2e1a026705c4_4.office check_2e1a026705c4_4.matter = .yes ∧
      allocation check_2e1a026705c4_4 x = .yes ∧ x.performed check_2e1a026705c4_4.office check_2e1a026705c4_4.matter = .no :=
  missing_iff _ _
example : tests check_2e1a026705c4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第六条（节选）　市和区中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_fe8bfe3d2452_6 : Rule := ⟨.direct, "市和区中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_fe8bfe3d2452_6 (x : Record) :
    assess check_fe8bfe3d2452_6 x = .missing ↔
      x.inScope check_fe8bfe3d2452_6.office check_fe8bfe3d2452_6.matter = .yes ∧
      allocation check_fe8bfe3d2452_6 x = .yes ∧ x.performed check_fe8bfe3d2452_6.office check_fe8bfe3d2452_6.matter = .no :=
  missing_iff _ _
example : tests check_fe8bfe3d2452_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第八条（节选）　市和区、县人民政府义务植树主管部门负责组织、协调、指导、监督本地区义务植树和城乡绿化造林工作。
直接负责事项
-/
def check_89eb8488d368_8 : Rule := ⟨.direct, "市和区、县人民政府义务植树主管部门", "组织、协调、指导、监督本地区义务植树和城乡绿化造林工作"⟩
theorem rule_89eb8488d368_8 (x : Record) :
    assess check_89eb8488d368_8 x = .missing ↔
      x.inScope check_89eb8488d368_8.office check_89eb8488d368_8.matter = .yes ∧
      allocation check_89eb8488d368_8 x = .yes ∧ x.performed check_89eb8488d368_8.office check_89eb8488d368_8.matter = .no :=
  missing_iff _ _
example : tests check_89eb8488d368_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六条（节选）　市和相关区农业农村部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查。
直接负责事项
-/
def check_a8975c7c9aa4_6 : Rule := ⟨.direct, "市和相关区农业农村部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_a8975c7c9aa4_6 (x : Record) :
    assess check_a8975c7c9aa4_6 x = .missing ↔
      x.inScope check_a8975c7c9aa4_6.office check_a8975c7c9aa4_6.matter = .yes ∧
      allocation check_a8975c7c9aa4_6 x = .yes ∧ x.performed check_a8975c7c9aa4_6.office check_a8975c7c9aa4_6.matter = .no :=
  missing_iff _ _
example : tests check_a8975c7c9aa4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第四条（节选）　市市场监督管理部门设置的执法机构负责产品质量监督执法工作。
直接负责事项
-/
def check_c412e2e5f2d1_4 : Rule := ⟨.direct, "市市场监督管理部门设置的执法机构", "产品质量监督执法工作"⟩
theorem rule_c412e2e5f2d1_4 (x : Record) :
    assess check_c412e2e5f2d1_4 x = .missing ↔
      x.inScope check_c412e2e5f2d1_4.office check_c412e2e5f2d1_4.matter = .yes ∧
      allocation check_c412e2e5f2d1_4 x = .yes ∧ x.performed check_c412e2e5f2d1_4.office check_c412e2e5f2d1_4.matter = .no :=
  missing_iff _ _
example : tests check_c412e2e5f2d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第四条（节选）　市和区人民政府卫生健康主管部门负责本行政区域内的人口与计划生育工作。
直接负责事项
-/
def check_a0fc0b3c2f55_4 : Rule := ⟨.direct, "市和区人民政府卫生健康主管部门", "本行政区域内的人口与计划生育工作"⟩
theorem rule_a0fc0b3c2f55_4 (x : Record) :
    assess check_a0fc0b3c2f55_4 x = .missing ↔
      x.inScope check_a0fc0b3c2f55_4.office check_a0fc0b3c2f55_4.matter = .yes ∧
      allocation check_a0fc0b3c2f55_4 x = .yes ∧ x.performed check_a0fc0b3c2f55_4.office check_a0fc0b3c2f55_4.matter = .no :=
  missing_iff _ _
example : tests check_a0fc0b3c2f55_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十三条（节选）　药监部门、卫生健康主管部门及其他有关部门应当按照各自的职责，对计划生育避孕药具的质量进行监督管理。
职责分工事项
-/
def check_a0fc0b3c2f55_33 : Rule := ⟨.allocated, "药监部门、卫生健康主管部门及其他有关部门", "对计划生育避孕药具的质量进行监督管理"⟩
theorem rule_a0fc0b3c2f55_33 (x : Record) :
    assess check_a0fc0b3c2f55_33 x = .missing ↔
      x.inScope check_a0fc0b3c2f55_33.office check_a0fc0b3c2f55_33.matter = .yes ∧
      allocation check_a0fc0b3c2f55_33 x = .yes ∧ x.performed check_a0fc0b3c2f55_33.office check_a0fc0b3c2f55_33.matter = .no :=
  missing_iff _ _
example : tests check_a0fc0b3c2f55_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第五条（节选）　市和区人大常委会法制工作委员会负责对报送备案的规范性文件的审查研究、意见汇总、综合协调等工作。
直接负责事项
-/
def check_0c36f6d1d318_5 : Rule := ⟨.direct, "市和区人大常委会法制工作委员会", "对报送备案的规范性文件的审查研究、意见汇总、综合协调等工作"⟩
theorem rule_0c36f6d1d318_5 (x : Record) :
    assess check_0c36f6d1d318_5 x = .missing ↔
      x.inScope check_0c36f6d1d318_5.office check_0c36f6d1d318_5.matter = .yes ∧
      allocation check_0c36f6d1d318_5 x = .yes ∧ x.performed check_0c36f6d1d318_5.office check_0c36f6d1d318_5.matter = .no :=
  missing_iff _ _
example : tests check_0c36f6d1d318_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第二条（节选）　常务委员会代表工作委员会负责常务委员会联系代表的日常工作。
直接负责事项
-/
def check_a6680a482672_2 : Rule := ⟨.direct, "常务委员会代表工作委员会", "常务委员会联系代表的日常工作"⟩
theorem rule_a6680a482672_2 (x : Record) :
    assess check_a6680a482672_2 x = .missing ↔
      x.inScope check_a6680a482672_2.office check_a6680a482672_2.matter = .yes ∧
      allocation check_a6680a482672_2 x = .yes ∧ x.performed check_a6680a482672_2.office check_a6680a482672_2.matter = .no :=
  missing_iff _ _
example : tests check_a6680a482672_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第九条（节选）　市发展改革、国土房管、人力社保、市场监管、民政、建设、公安等行政管理部门应当按照各自职责，配合做好住房公积金相关管理工作。
职责分工事项
-/
def check_545467a8a381_9 : Rule := ⟨.allocated, "市发展改革、国土房管、人力社保、市场监管、民政、建设、公安等行政管理部门", "配合做好住房公积金相关管理工作"⟩
theorem rule_545467a8a381_9 (x : Record) :
    assess check_545467a8a381_9 x = .missing ↔
      x.inScope check_545467a8a381_9.office check_545467a8a381_9.matter = .yes ∧
      allocation check_545467a8a381_9 x = .yes ∧ x.performed check_545467a8a381_9.office check_545467a8a381_9.matter = .no :=
  missing_iff _ _
example : tests check_545467a8a381_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三条（节选）　发展改革、规划和自然资源、生态环境、工业和信息化、水务、财政、市场监管等行政管理部门按照各自的职责，做好与供热相关的管理工作。
职责分工事项
-/
def check_0ce0f903c0b2_3 : Rule := ⟨.allocated, "发展改革、规划和自然资源、生态环境、工业和信息化、水务、财政、市场监管等行政管理部门", "做好与供热相关的管理工作"⟩
theorem rule_0ce0f903c0b2_3 (x : Record) :
    assess check_0ce0f903c0b2_3 x = .missing ↔
      x.inScope check_0ce0f903c0b2_3.office check_0ce0f903c0b2_3.matter = .yes ∧
      allocation check_0ce0f903c0b2_3 x = .yes ∧ x.performed check_0ce0f903c0b2_3.office check_0ce0f903c0b2_3.matter = .no :=
  missing_iff _ _
example : tests check_0ce0f903c0b2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三条（节选）　市电力行政主管部门负责本市行政区域内电力供应和使用的监督管理工作。
直接负责事项
-/
def check_1932c9dd51bc_3 : Rule := ⟨.direct, "市电力行政主管部门", "本市行政区域内电力供应和使用的监督管理工作"⟩
theorem rule_1932c9dd51bc_3 (x : Record) :
    assess check_1932c9dd51bc_3 x = .missing ↔
      x.inScope check_1932c9dd51bc_3.office check_1932c9dd51bc_3.matter = .yes ∧
      allocation check_1932c9dd51bc_3 x = .yes ∧ x.performed check_1932c9dd51bc_3.office check_1932c9dd51bc_3.matter = .no :=
  missing_iff _ _
example : tests check_1932c9dd51bc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第五条（节选）　市会展工作部门负责全市会展业的统筹规划、综合协调、引导促进、服务保障和规范管理等工作。
直接负责事项
-/
def check_cadd6af4b158_5 : Rule := ⟨.direct, "市会展工作部门", "全市会展业的统筹规划、综合协调、引导促进、服务保障和规范管理等工作"⟩
theorem rule_cadd6af4b158_5 (x : Record) :
    assess check_cadd6af4b158_5 x = .missing ↔
      x.inScope check_cadd6af4b158_5.office check_cadd6af4b158_5.matter = .yes ∧
      allocation check_cadd6af4b158_5 x = .yes ∧ x.performed check_cadd6af4b158_5.office check_cadd6af4b158_5.matter = .no :=
  missing_iff _ _
example : tests check_cadd6af4b158_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第四条（节选）　发展改革、财政、税务、规划、国土房管、建设交通、市容园林、工商、公安、文化、旅游等部门依照各自职责，积极做好促进商业发展相关工作。
职责分工事项
-/
def check_40171d116b14_4 : Rule := ⟨.allocated, "发展改革、财政、税务、规划、国土房管、建设交通、市容园林、工商、公安、文化、旅游等部门", "积极做好促进商业发展相关工作"⟩
theorem rule_40171d116b14_4 (x : Record) :
    assess check_40171d116b14_4 x = .missing ↔
      x.inScope check_40171d116b14_4.office check_40171d116b14_4.matter = .yes ∧
      allocation check_40171d116b14_4 x = .yes ∧ x.performed check_40171d116b14_4.office check_40171d116b14_4.matter = .no :=
  missing_iff _ _
example : tests check_40171d116b14_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十八条（节选）　市人民政府有关部门应当依照各自职责，推进电子商务管理制度和标准规范的实施。
职责分工事项
-/
def check_40171d116b14_18 : Rule := ⟨.allocated, "市人民政府有关部门", "推进电子商务管理制度和标准规范的实施"⟩
theorem rule_40171d116b14_18 (x : Record) :
    assess check_40171d116b14_18 x = .missing ↔
      x.inScope check_40171d116b14_18.office check_40171d116b14_18.matter = .yes ∧
      allocation check_40171d116b14_18 x = .yes ∧ x.performed check_40171d116b14_18.office check_40171d116b14_18.matter = .no :=
  missing_iff _ _
example : tests check_40171d116b14_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第五条（节选）　发展改革、科技、网信、财政、教育、人力资源社会保障、市场监管等部门应当按照各自职责，做好促进智能制造发展的相关工作。
职责分工事项
-/
def check_e318fffd971c_5 : Rule := ⟨.allocated, "发展改革、科技、网信、财政、教育、人力资源社会保障、市场监管等部门", "做好促进智能制造发展的相关工作"⟩
theorem rule_e318fffd971c_5 (x : Record) :
    assess check_e318fffd971c_5 x = .missing ↔
      x.inScope check_e318fffd971c_5.office check_e318fffd971c_5.matter = .yes ∧
      allocation check_e318fffd971c_5 x = .yes ∧ x.performed check_e318fffd971c_5.office check_e318fffd971c_5.matter = .no :=
  missing_iff _ _
example : tests check_e318fffd971c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第五条（节选）　市工业和信息化部门负责智能网联汽车产业促进和道路测试、示范应用活动管理等工作。
直接负责事项
-/
def check_2deb94a4c7e5_5 : Rule := ⟨.direct, "市工业和信息化部门", "智能网联汽车产业促进和道路测试、示范应用活动管理等工作"⟩
theorem rule_2deb94a4c7e5_5 (x : Record) :
    assess check_2deb94a4c7e5_5 x = .missing ↔
      x.inScope check_2deb94a4c7e5_5.office check_2deb94a4c7e5_5.matter = .yes ∧
      allocation check_2deb94a4c7e5_5 x = .yes ∧ x.performed check_2deb94a4c7e5_5.office check_2deb94a4c7e5_5.matter = .no :=
  missing_iff _ _
example : tests check_2deb94a4c7e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第五条（节选）　市和相关区水务部门负责将海水淡化水纳入水资源统一配置并列入年度供水计划。
直接负责事项
-/
def check_7dd19bbaff8f_5 : Rule := ⟨.direct, "市和相关区水务部门", "将海水淡化水纳入水资源统一配置并列入年度供水计划"⟩
theorem rule_7dd19bbaff8f_5 (x : Record) :
    assess check_7dd19bbaff8f_5 x = .missing ↔
      x.inScope check_7dd19bbaff8f_5.office check_7dd19bbaff8f_5.matter = .yes ∧
      allocation check_7dd19bbaff8f_5 x = .yes ∧ x.performed check_7dd19bbaff8f_5.office check_7dd19bbaff8f_5.matter = .no :=
  missing_iff _ _
example : tests check_7dd19bbaff8f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第五条（节选）　教育、公安、财政、人力资源和社会保障、规划资源、住房城乡建设、农业农村、文化和旅游、卫生健康等有关部门应当按照各自职责，做好与全民健身有关的工作。
职责分工事项
-/
def check_ccea61a72eec_5 : Rule := ⟨.allocated, "教育、公安、财政、人力资源和社会保障、规划资源、住房城乡建设、农业农村、文化和旅游、卫生健康等有关部门", "做好与全民健身有关的工作"⟩
theorem rule_ccea61a72eec_5 (x : Record) :
    assess check_ccea61a72eec_5 x = .missing ↔
      x.inScope check_ccea61a72eec_5.office check_ccea61a72eec_5.matter = .yes ∧
      allocation check_ccea61a72eec_5 x = .yes ∧ x.performed check_ccea61a72eec_5.office check_ccea61a72eec_5.matter = .no :=
  missing_iff _ _
example : tests check_ccea61a72eec_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第三条（节选）　交通、建设、市政、市容、工商、物价等行政管理部门应当按照各自的职责，做好公共交通的治安管理工作。
职责分工事项
-/
def check_3e00f0a7cfa9_3 : Rule := ⟨.allocated, "交通、建设、市政、市容、工商、物价等行政管理部门", "做好公共交通的治安管理工作"⟩
theorem rule_3e00f0a7cfa9_3 (x : Record) :
    assess check_3e00f0a7cfa9_3 x = .missing ↔
      x.inScope check_3e00f0a7cfa9_3.office check_3e00f0a7cfa9_3.matter = .yes ∧
      allocation check_3e00f0a7cfa9_3 x = .yes ∧ x.performed check_3e00f0a7cfa9_3.office check_3e00f0a7cfa9_3.matter = .no :=
  missing_iff _ _
example : tests check_3e00f0a7cfa9_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第七条（节选）　市和区文化主管部门、新闻出版主管部门负责本行政区域内的公共文化服务工作。
直接负责事项
-/
def check_41fc1e2ce7db_7 : Rule := ⟨.direct, "市和区文化主管部门、新闻出版主管部门", "本行政区域内的公共文化服务工作"⟩
theorem rule_41fc1e2ce7db_7 (x : Record) :
    assess check_41fc1e2ce7db_7 x = .missing ↔
      x.inScope check_41fc1e2ce7db_7.office check_41fc1e2ce7db_7.matter = .yes ∧
      allocation check_41fc1e2ce7db_7 x = .yes ∧ x.performed check_41fc1e2ce7db_7.office check_41fc1e2ce7db_7.matter = .no :=
  missing_iff _ _
example : tests check_41fc1e2ce7db_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十二条（节选）　村民委员会、居民委员会负责村（社区）基层综合性文化服务中心的管理及日常运营工作。
直接负责事项
-/
def check_41fc1e2ce7db_22 : Rule := ⟨.direct, "村民委员会、居民委员会", "村（社区）基层综合性文化服务中心的管理及日常运营工作"⟩
theorem rule_41fc1e2ce7db_22 (x : Record) :
    assess check_41fc1e2ce7db_22 x = .missing ↔
      x.inScope check_41fc1e2ce7db_22.office check_41fc1e2ce7db_22.matter = .yes ∧
      allocation check_41fc1e2ce7db_22 x = .yes ∧ x.performed check_41fc1e2ce7db_22.office check_41fc1e2ce7db_22.matter = .no :=
  missing_iff _ _
example : tests check_41fc1e2ce7db_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第二十一条（节选）　水务部门负责指导监督市政消火栓的维护保养等工作。
直接负责事项
-/
def check_dfe24e93943f_21 : Rule := ⟨.direct, "水务部门", "指导监督市政消火栓的维护保养等工作"⟩
theorem rule_dfe24e93943f_21 (x : Record) :
    assess check_dfe24e93943f_21 x = .missing ↔
      x.inScope check_dfe24e93943f_21.office check_dfe24e93943f_21.matter = .yes ∧
      allocation check_dfe24e93943f_21 x = .yes ∧ x.performed check_dfe24e93943f_21.office check_dfe24e93943f_21.matter = .no :=
  missing_iff _ _
example : tests check_dfe24e93943f_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第五条（节选）　市电信管理部门负责本市行政区域内公共电信基础设施建设与保护的组织协调和监督管理工作。
直接负责事项
-/
def check_ee90328799ee_5 : Rule := ⟨.direct, "市电信管理部门", "本市行政区域内公共电信基础设施建设与保护的组织协调和监督管理工作"⟩
theorem rule_ee90328799ee_5 (x : Record) :
    assess check_ee90328799ee_5 x = .missing ↔
      x.inScope check_ee90328799ee_5.office check_ee90328799ee_5.matter = .yes ∧
      allocation check_ee90328799ee_5 x = .yes ∧ x.performed check_ee90328799ee_5.office check_ee90328799ee_5.matter = .no :=
  missing_iff _ _
example : tests check_ee90328799ee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文节选
第五条（节选）　市和区公安机关负责警务辅助人员的招聘使用、管理、监督和保障。
直接负责事项
-/
def check_46b7a8148646_5 : Rule := ⟨.direct, "市和区公安机关", "警务辅助人员的招聘使用、管理、监督和保障"⟩
theorem rule_46b7a8148646_5 (x : Record) :
    assess check_46b7a8148646_5 x = .missing ↔
      x.inScope check_46b7a8148646_5.office check_46b7a8148646_5.matter = .yes ∧
      allocation check_46b7a8148646_5 x = .yes ∧ x.performed check_46b7a8148646_5.office check_46b7a8148646_5.matter = .no :=
  missing_iff _ _
example : tests check_46b7a8148646_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第五条（节选）　发展改革、规划、建设、市容园林、公安、财政、国土资源、环境保护、水务、林业、安全监管等部门应当在各自职责范围内，共同做好公路管理的相关工作。
职责分工事项
-/
def check_14204e7dde11_5 : Rule := ⟨.allocated, "发展改革、规划、建设、市容园林、公安、财政、国土资源、环境保护、水务、林业、安全监管等部门", "共同做好公路管理的相关工作"⟩
theorem rule_14204e7dde11_5 (x : Record) :
    assess check_14204e7dde11_5 x = .missing ↔
      x.inScope check_14204e7dde11_5.office check_14204e7dde11_5.matter = .yes ∧
      allocation check_14204e7dde11_5 x = .yes ∧ x.performed check_14204e7dde11_5.office check_14204e7dde11_5.matter = .no :=
  missing_iff _ _
example : tests check_14204e7dde11_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第四条（节选）　市和区农业机械化主管部门负责本行政区域内的农业机械化促进和农业机械管理工作。
直接负责事项
-/
def check_140d55b85f46_4 : Rule := ⟨.direct, "市和区农业机械化主管部门", "本行政区域内的农业机械化促进和农业机械管理工作"⟩
theorem rule_140d55b85f46_4 (x : Record) :
    assess check_140d55b85f46_4 x = .missing ↔
      x.inScope check_140d55b85f46_4.office check_140d55b85f46_4.matter = .yes ∧
      allocation check_140d55b85f46_4 x = .yes ∧ x.performed check_140d55b85f46_4.office check_140d55b85f46_4.matter = .no :=
  missing_iff _ _
example : tests check_140d55b85f46_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第六条（节选）　农业行政主管部门负责农民教育培训工作的统筹规划、综合协调、监督管理。
直接负责事项
-/
def check_4cf63227d35b_6 : Rule := ⟨.direct, "农业行政主管部门", "农民教育培训工作的统筹规划、综合协调、监督管理"⟩
theorem rule_4cf63227d35b_6 (x : Record) :
    assess check_4cf63227d35b_6 x = .missing ↔
      x.inScope check_4cf63227d35b_6.office check_4cf63227d35b_6.matter = .yes ∧
      allocation check_4cf63227d35b_6 x = .yes ∧ x.performed check_4cf63227d35b_6.office check_4cf63227d35b_6.matter = .no :=
  missing_iff _ _
example : tests check_4cf63227d35b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第五条（节选）　市农业行政主管部门负责全市的农药登记和农药监督管理工作；
直接负责事项
-/
def check_adb92337add6_5 : Rule := ⟨.direct, "市农业行政主管部门", "全市的农药登记和农药监督管理工作"⟩
theorem rule_adb92337add6_5 (x : Record) :
    assess check_adb92337add6_5 x = .missing ↔
      x.inScope check_adb92337add6_5.office check_adb92337add6_5.matter = .yes ∧
      allocation check_adb92337add6_5 x = .yes ∧ x.performed check_adb92337add6_5.office check_adb92337add6_5.matter = .no :=
  missing_iff _ _
example : tests check_adb92337add6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第五条（节选）　区、县和天津经济技术开发区、天津港保税区、天津新技术产业园区的劳动保障行政部门负责本辖区内的劳动保障监察工作。
直接负责事项
-/
def check_fdd56c4e47df_5 : Rule := ⟨.direct, "区、县和天津经济技术开发区、天津港保税区、天津新技术产业园区的劳动保障行政部门", "本辖区内的劳动保障监察工作"⟩
theorem rule_fdd56c4e47df_5 (x : Record) :
    assess check_fdd56c4e47df_5 x = .missing ↔
      x.inScope check_fdd56c4e47df_5.office check_fdd56c4e47df_5.matter = .yes ∧
      allocation check_fdd56c4e47df_5 x = .yes ∧ x.performed check_fdd56c4e47df_5.office check_fdd56c4e47df_5.matter = .no :=
  missing_iff _ _
example : tests check_fdd56c4e47df_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第五条（节选）　区人大常委会代表工作机构负责与人大街道工委的日常工作联系。
直接负责事项
-/
def check_ce5d489fbbe3_5 : Rule := ⟨.direct, "区人大常委会代表工作机构", "与人大街道工委的日常工作联系"⟩
theorem rule_ce5d489fbbe3_5 (x : Record) :
    assess check_ce5d489fbbe3_5 x = .missing ↔
      x.inScope check_ce5d489fbbe3_5.office check_ce5d489fbbe3_5.matter = .yes ∧
      allocation check_ce5d489fbbe3_5 x = .yes ∧ x.performed check_ce5d489fbbe3_5.office check_ce5d489fbbe3_5.matter = .no :=
  missing_iff _ _
example : tests check_ce5d489fbbe3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第五条（节选）　文化和旅游部门负责历史文化名城保护涉及的文物、非物质文化遗产等的保护和监督管理工作。
直接负责事项
-/
def check_cb0a147a2168_5 : Rule := ⟨.direct, "文化和旅游部门", "历史文化名城保护涉及的文物、非物质文化遗产等的保护和监督管理工作"⟩
theorem rule_cb0a147a2168_5 (x : Record) :
    assess check_cb0a147a2168_5 x = .missing ↔
      x.inScope check_cb0a147a2168_5.office check_cb0a147a2168_5.matter = .yes ∧
      allocation check_cb0a147a2168_5 x = .yes ∧ x.performed check_cb0a147a2168_5.office check_cb0a147a2168_5.matter = .no :=
  missing_iff _ _
example : tests check_cb0a147a2168_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第七条（节选）　区房地产行政管理部门负责本辖区内历史风貌建筑和历史风貌建筑区的日常保护管理工作。
直接负责事项
-/
def check_69180cb24895_7 : Rule := ⟨.direct, "区房地产行政管理部门", "本辖区内历史风貌建筑和历史风貌建筑区的日常保护管理工作"⟩
theorem rule_69180cb24895_7 (x : Record) :
    assess check_69180cb24895_7 x = .missing ↔
      x.inScope check_69180cb24895_7.office check_69180cb24895_7.matter = .yes ∧
      allocation check_69180cb24895_7 x = .yes ∧ x.performed check_69180cb24895_7.office check_69180cb24895_7.matter = .no :=
  missing_iff _ _
example : tests check_69180cb24895_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第四条（节选）　建设行政主管部门负责本市商品房建设和交付使用管理工作。
直接负责事项
-/
def check_9e9379235293_4 : Rule := ⟨.direct, "建设行政主管部门", "本市商品房建设和交付使用管理工作"⟩
theorem rule_9e9379235293_4 (x : Record) :
    assess check_9e9379235293_4 x = .missing ↔
      x.inScope check_9e9379235293_4.office check_9e9379235293_4.matter = .yes ∧
      allocation check_9e9379235293_4 x = .yes ∧ x.performed check_9e9379235293_4.office check_9e9379235293_4.matter = .no :=
  missing_iff _ _
example : tests check_9e9379235293_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第五条（节选）　市出版行政部门负责全市图书、报刊出版经营活动的管理和监督工作。
直接负责事项
-/
def check_b45572ad6059_5 : Rule := ⟨.direct, "市出版行政部门", "全市图书、报刊出版经营活动的管理和监督工作"⟩
theorem rule_b45572ad6059_5 (x : Record) :
    assess check_b45572ad6059_5 x = .missing ↔
      x.inScope check_b45572ad6059_5.office check_b45572ad6059_5.matter = .yes ∧
      allocation check_b45572ad6059_5 x = .yes ∧ x.performed check_b45572ad6059_5.office check_b45572ad6059_5.matter = .no :=
  missing_iff _ _
example : tests check_b45572ad6059_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十八条（节选）　市农业农村部门负责全市农村宅基地改革和管理有关工作。
直接负责事项
-/
def check_a4b35057b5bb_58 : Rule := ⟨.direct, "市农业农村部门", "全市农村宅基地改革和管理有关工作"⟩
theorem rule_a4b35057b5bb_58 (x : Record) :
    assess check_a4b35057b5bb_58 x = .missing ↔
      x.inScope check_a4b35057b5bb_58.office check_a4b35057b5bb_58.matter = .yes ∧
      allocation check_a4b35057b5bb_58 x = .yes ∧ x.performed check_a4b35057b5bb_58.office check_a4b35057b5bb_58.matter = .no :=
  missing_iff _ _
example : tests check_a4b35057b5bb_58 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五条（节选）　农业农村、规划和自然资源、住房城乡建设、林业等部门在各自职责范围内对土壤污染防治工作实施监督管理。
职责分工事项
-/
def check_3edf90c2581f_5 : Rule := ⟨.allocated, "农业农村、规划和自然资源、住房城乡建设、林业等部门", "对土壤污染防治工作实施监督管理"⟩
theorem rule_3edf90c2581f_5 (x : Record) :
    assess check_3edf90c2581f_5 x = .missing ↔
      x.inScope check_3edf90c2581f_5.office check_3edf90c2581f_5.matter = .yes ∧
      allocation check_3edf90c2581f_5 x = .yes ∧ x.performed check_3edf90c2581f_5.office check_3edf90c2581f_5.matter = .no :=
  missing_iff _ _
example : tests check_3edf90c2581f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第五条（节选）　市城乡规划主管部门负责本市地下空间的规划管理工作。
直接负责事项
-/
def check_d03b7849f840_5 : Rule := ⟨.direct, "市城乡规划主管部门", "本市地下空间的规划管理工作"⟩
theorem rule_d03b7849f840_5 (x : Record) :
    assess check_d03b7849f840_5 x = .missing ↔
      x.inScope check_d03b7849f840_5.office check_d03b7849f840_5.matter = .yes ∧
      allocation check_d03b7849f840_5 x = .yes ∧ x.performed check_d03b7849f840_5.office check_d03b7849f840_5.matter = .no :=
  missing_iff _ _
example : tests check_d03b7849f840_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第五条（节选）　市地名主管部门负责全市地名管理工作。
直接负责事项
-/
def check_1deeda4d6617_5 : Rule := ⟨.direct, "市地名主管部门", "全市地名管理工作"⟩
theorem rule_1deeda4d6617_5 (x : Record) :
    assess check_1deeda4d6617_5 x = .missing ↔
      x.inScope check_1deeda4d6617_5.office check_1deeda4d6617_5.matter = .yes ∧
      allocation check_1deeda4d6617_5 x = .yes ∧ x.performed check_1deeda4d6617_5.office check_1deeda4d6617_5.matter = .no :=
  missing_iff _ _
example : tests check_1deeda4d6617_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第五条（节选）　发展改革、公安、财政、商务、审计、市场监督管理、国有资产监督管理等有关部门按照各自职责做好相关工作。
职责分工事项
-/
def check_c6df7d35eabf_5 : Rule := ⟨.allocated, "发展改革、公安、财政、商务、审计、市场监督管理、国有资产监督管理等有关部门", "做好相关工作"⟩
theorem rule_c6df7d35eabf_5 (x : Record) :
    assess check_c6df7d35eabf_5 x = .missing ↔
      x.inScope check_c6df7d35eabf_5.office check_c6df7d35eabf_5.matter = .yes ∧
      allocation check_c6df7d35eabf_5 x = .yes ∧ x.performed check_c6df7d35eabf_5.office check_c6df7d35eabf_5.matter = .no :=
  missing_iff _ _
example : tests check_c6df7d35eabf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第六条（节选）　乡、镇人民政府负责本行政区域内的规划管理工作。
直接负责事项
-/
def check_c2f1437f4504_6 : Rule := ⟨.direct, "乡、镇人民政府", "本行政区域内的规划管理工作"⟩
theorem rule_c2f1437f4504_6 (x : Record) :
    assess check_c2f1437f4504_6 x = .missing ↔
      x.inScope check_c2f1437f4504_6.office check_c2f1437f4504_6.matter = .yes ∧
      allocation check_c2f1437f4504_6 x = .yes ∧ x.performed check_c2f1437f4504_6.office check_c2f1437f4504_6.matter = .no :=
  missing_iff _ _
example : tests check_c2f1437f4504_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四条（节选）　市供水管理部门负责本市城市供水用水的具体行政管理工作。
直接负责事项
-/
def check_bbd99c4fbf77_4 : Rule := ⟨.direct, "市供水管理部门", "本市城市供水用水的具体行政管理工作"⟩
theorem rule_bbd99c4fbf77_4 (x : Record) :
    assess check_bbd99c4fbf77_4 x = .missing ↔
      x.inScope check_bbd99c4fbf77_4.office check_bbd99c4fbf77_4.matter = .yes ∧
      allocation check_bbd99c4fbf77_4 x = .yes ∧ x.performed check_bbd99c4fbf77_4.office check_bbd99c4fbf77_4.matter = .no :=
  missing_iff _ _
example : tests check_bbd99c4fbf77_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第六条（节选）　市发展改革部门负责统筹推动业态功能提升等工作。
直接负责事项
-/
def check_b8083ba54a43_6 : Rule := ⟨.direct, "市发展改革部门", "统筹推动业态功能提升等工作"⟩
theorem rule_b8083ba54a43_6 (x : Record) :
    assess check_b8083ba54a43_6 x = .missing ↔
      x.inScope check_b8083ba54a43_6.office check_b8083ba54a43_6.matter = .yes ∧
      allocation check_b8083ba54a43_6 x = .yes ∧ x.performed check_b8083ba54a43_6.office check_b8083ba54a43_6.matter = .no :=
  missing_iff _ _
example : tests check_b8083ba54a43_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五条（节选）　发展改革、财政、规划资源、生态环境、住房城乡建设、城市管理等部门按照各自职责做好城镇排水和再生水利用管理工作。
职责分工事项
-/
def check_4973dc53ebc4_5 : Rule := ⟨.allocated, "发展改革、财政、规划资源、生态环境、住房城乡建设、城市管理等部门", "做好城镇排水和再生水利用管理工作"⟩
theorem rule_4973dc53ebc4_5 (x : Record) :
    assess check_4973dc53ebc4_5 x = .missing ↔
      x.inScope check_4973dc53ebc4_5.office check_4973dc53ebc4_5.matter = .yes ∧
      allocation check_4973dc53ebc4_5 x = .yes ∧ x.performed check_4973dc53ebc4_5.office check_4973dc53ebc4_5.matter = .no :=
  missing_iff _ _
example : tests check_4973dc53ebc4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第五条（节选）　市和区医疗保障行政部门负责本行政区域的基本医疗保险管理工作。
直接负责事项
-/
def check_83ad3ddb4c04_5 : Rule := ⟨.direct, "市和区医疗保障行政部门", "本行政区域的基本医疗保险管理工作"⟩
theorem rule_83ad3ddb4c04_5 (x : Record) :
    assess check_83ad3ddb4c04_5 x = .missing ↔
      x.inScope check_83ad3ddb4c04_5.office check_83ad3ddb4c04_5.matter = .yes ∧
      allocation check_83ad3ddb4c04_5 x = .yes ∧ x.performed check_83ad3ddb4c04_5.office check_83ad3ddb4c04_5.matter = .no :=
  missing_iff _ _
example : tests check_83ad3ddb4c04_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十二条（节选）　财政、审计部门按照各自职责，依法对基本医疗保险基金的收支、管理等情况实施监督。
职责分工事项
-/
def check_83ad3ddb4c04_42 : Rule := ⟨.allocated, "财政、审计部门", "依法对基本医疗保险基金的收支、管理等情况实施监督"⟩
theorem rule_83ad3ddb4c04_42 (x : Record) :
    assess check_83ad3ddb4c04_42 x = .missing ↔
      x.inScope check_83ad3ddb4c04_42.office check_83ad3ddb4c04_42.matter = .yes ∧
      allocation check_83ad3ddb4c04_42 x = .yes ∧ x.performed check_83ad3ddb4c04_42.office check_83ad3ddb4c04_42.matter = .no :=
  missing_iff _ _
example : tests check_83ad3ddb4c04_42 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十八条（节选）　市交通运输行政主管部门和海事部门应当按照各自职责，加强对船舶排放大气污染物的监督和管理。
职责分工事项
-/
def check_9a0d228dba15_48 : Rule := ⟨.allocated, "市交通运输行政主管部门和海事部门", "加强对船舶排放大气污染物的监督和管理"⟩
theorem rule_9a0d228dba15_48 (x : Record) :
    assess check_9a0d228dba15_48 x = .missing ↔
      x.inScope check_9a0d228dba15_48.office check_9a0d228dba15_48.matter = .yes ∧
      allocation check_9a0d228dba15_48 x = .yes ∧ x.performed check_9a0d228dba15_48.office check_9a0d228dba15_48.matter = .no :=
  missing_iff _ _
example : tests check_9a0d228dba15_48 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第三条（节选）　市人力资源和社会保障行政部门负责本市失业保险的管理工作。
直接负责事项
-/
def check_e62550966361_3 : Rule := ⟨.direct, "市人力资源和社会保障行政部门", "本市失业保险的管理工作"⟩
theorem rule_e62550966361_3 (x : Record) :
    assess check_e62550966361_3 x = .missing ↔
      x.inScope check_e62550966361_3.office check_e62550966361_3.matter = .yes ∧
      allocation check_e62550966361_3 x = .yes ∧ x.performed check_e62550966361_3.office check_e62550966361_3.matter = .no :=
  missing_iff _ _
example : tests check_e62550966361_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十条（节选）　工会委员会负责职工代表大会（职工大会）的日常工作。
直接负责事项
-/
def check_e3ecc4fc9aeb_30 : Rule := ⟨.direct, "工会委员会", "职工代表大会（职工大会）的日常工作"⟩
theorem rule_e3ecc4fc9aeb_30 (x : Record) :
    assess check_e3ecc4fc9aeb_30 x = .missing ↔
      x.inScope check_e3ecc4fc9aeb_30.office check_e3ecc4fc9aeb_30.matter = .yes ∧
      allocation check_e3ecc4fc9aeb_30 x = .yes ∧ x.performed check_e3ecc4fc9aeb_30.office check_e3ecc4fc9aeb_30.matter = .no :=
  missing_iff _ _
example : tests check_e3ecc4fc9aeb_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二条（节选）　市和区、县人民政府有关部门应当在各自的职责范围内做好归侨、侨眷合法权益的保护工作。
职责分工事项
-/
def check_c74f1b2cd4e7_2 : Rule := ⟨.allocated, "市和区、县人民政府有关部门", "做好归侨、侨眷合法权益的保护工作"⟩
theorem rule_c74f1b2cd4e7_2 (x : Record) :
    assess check_c74f1b2cd4e7_2 x = .missing ↔
      x.inScope check_c74f1b2cd4e7_2.office check_c74f1b2cd4e7_2.matter = .yes ∧
      allocation check_c74f1b2cd4e7_2 x = .yes ∧ x.performed check_c74f1b2cd4e7_2.office check_c74f1b2cd4e7_2.matter = .no :=
  missing_iff _ _
example : tests check_c74f1b2cd4e7_2 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十四条（节选）　市民政部门负责指导村民委员会成员的培训工作。
直接负责事项
-/
def check_0cb8576f97a7_24 : Rule := ⟨.direct, "市民政部门", "指导村民委员会成员的培训工作"⟩
theorem rule_0cb8576f97a7_24 (x : Record) :
    assess check_0cb8576f97a7_24 x = .missing ↔
      x.inScope check_0cb8576f97a7_24.office check_0cb8576f97a7_24.matter = .yes ∧
      allocation check_0cb8576f97a7_24 x = .yes ∧ x.performed check_0cb8576f97a7_24.office check_0cb8576f97a7_24.matter = .no :=
  missing_iff _ _
example : tests check_0cb8576f97a7_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十七条（节选）　市林业行政主管部门负责对全市采伐限额管理、采伐审批和采伐许可证发放进行监督检查。
直接负责事项
-/
def check_2e2c415bb730_37 : Rule := ⟨.direct, "市林业行政主管部门", "对全市采伐限额管理、采伐审批和采伐许可证发放进行监督检查"⟩
theorem rule_2e2c415bb730_37 (x : Record) :
    assess check_2e2c415bb730_37 x = .missing ↔
      x.inScope check_2e2c415bb730_37.office check_2e2c415bb730_37.matter = .yes ∧
      allocation check_2e2c415bb730_37 x = .yes ∧ x.performed check_2e2c415bb730_37.office check_2e2c415bb730_37.matter = .no :=
  missing_iff _ _
example : tests check_2e2c415bb730_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第四条（节选）　市和区其他行政部门在各自职责范围内，配合卫生计生行政部门做好母婴保健工作。
职责分工事项
-/
def check_2f6c88a4c174_4 : Rule := ⟨.allocated, "市和区其他行政部门", "配合卫生计生行政部门做好母婴保健工作"⟩
theorem rule_2f6c88a4c174_4 (x : Record) :
    assess check_2f6c88a4c174_4 x = .missing ↔
      x.inScope check_2f6c88a4c174_4.office check_2f6c88a4c174_4.matter = .yes ∧
      allocation check_2f6c88a4c174_4 x = .yes ∧ x.performed check_2f6c88a4c174_4.office check_2f6c88a4c174_4.matter = .no :=
  missing_iff _ _
example : tests check_2f6c88a4c174_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第六条（节选）　市水行政主管部门负责全市水土保持工作。
直接负责事项
-/
def check_7f837aac0764_6 : Rule := ⟨.direct, "市水行政主管部门", "全市水土保持工作"⟩
theorem rule_7f837aac0764_6 (x : Record) :
    assess check_7f837aac0764_6 x = .missing ↔
      x.inScope check_7f837aac0764_6.office check_7f837aac0764_6.matter = .yes ∧
      allocation check_7f837aac0764_6 x = .yes ∧ x.performed check_7f837aac0764_6.office check_7f837aac0764_6.matter = .no :=
  missing_iff _ _
example : tests check_7f837aac0764_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第五条（节选）　市水行政主管部门负责全市水资源统一管理和监督工作。
直接负责事项
-/
def check_47bcc89184c6_5 : Rule := ⟨.direct, "市水行政主管部门", "全市水资源统一管理和监督工作"⟩
theorem rule_47bcc89184c6_5 (x : Record) :
    assess check_47bcc89184c6_5 x = .missing ↔
      x.inScope check_47bcc89184c6_5.office check_47bcc89184c6_5.matter = .yes ∧
      allocation check_47bcc89184c6_5 x = .yes ∧ x.performed check_47bcc89184c6_5.office check_47bcc89184c6_5.matter = .no :=
  missing_iff _ _
example : tests check_47bcc89184c6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第五条（节选）　市客运公共交通管理机构负责具体管理工作。
直接负责事项
-/
def check_1c2db3962bd1_5 : Rule := ⟨.direct, "市客运公共交通管理机构", "具体管理工作"⟩
theorem rule_1c2db3962bd1_5 (x : Record) :
    assess check_1c2db3962bd1_5 x = .missing ↔
      x.inScope check_1c2db3962bd1_5.office check_1c2db3962bd1_5.matter = .yes ∧
      allocation check_1c2db3962bd1_5 x = .yes ∧ x.performed check_1c2db3962bd1_5.office check_1c2db3962bd1_5.matter = .no :=
  missing_iff _ _
example : tests check_1c2db3962bd1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第四条（节选）　中心城区以外的其他各区（滨海新区、东丽区、西青区、津南区、北辰区、武清区、宝坻区、静海区、宁河区、蓟州区）交通运输管理部门负责本区客运出租汽车的具体管理工作。
直接负责事项
-/
def check_1dfc1a041c05_4 : Rule := ⟨.direct, "中心城区以外的其他各区（滨海新区、东丽区、西青区、津南区、北辰区、武清区、宝坻区、静海区、宁河区、蓟州区）交通运输管理部门", "本区客运出租汽车的具体管理工作"⟩
theorem rule_1dfc1a041c05_4 (x : Record) :
    assess check_1dfc1a041c05_4 x = .missing ↔
      x.inScope check_1dfc1a041c05_4.office check_1dfc1a041c05_4.matter = .yes ∧
      allocation check_1dfc1a041c05_4 x = .yes ∧ x.performed check_1dfc1a041c05_4.office check_1dfc1a041c05_4.matter = .no :=
  missing_iff _ _
example : tests check_1dfc1a041c05_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第六条（节选）　市交通运输管理部门负责全市域经营客运出租汽车运力投放的行政许可工作。
直接负责事项
-/
def check_1dfc1a041c05_6 : Rule := ⟨.direct, "市交通运输管理部门", "全市域经营客运出租汽车运力投放的行政许可工作"⟩
theorem rule_1dfc1a041c05_6 (x : Record) :
    assess check_1dfc1a041c05_6 x = .missing ↔
      x.inScope check_1dfc1a041c05_6.office check_1dfc1a041c05_6.matter = .yes ∧
      allocation check_1dfc1a041c05_6 x = .yes ∧ x.performed check_1dfc1a041c05_6.office check_1dfc1a041c05_6.matter = .no :=
  missing_iff _ _
example : tests check_1dfc1a041c05_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第四条（节选）　市和区、县人民政府其他有关部门在各自职责范围内，做好少数民族合法权益的保障工作。
职责分工事项
-/
def check_ff8bfe264e50_4 : Rule := ⟨.allocated, "市和区、县人民政府其他有关部门", "做好少数民族合法权益的保障工作"⟩
theorem rule_ff8bfe264e50_4 (x : Record) :
    assess check_ff8bfe264e50_4 x = .missing ↔
      x.inScope check_ff8bfe264e50_4.office check_ff8bfe264e50_4.matter = .yes ∧
      allocation check_ff8bfe264e50_4 x = .yes ∧ x.performed check_ff8bfe264e50_4.office check_ff8bfe264e50_4.matter = .no :=
  missing_iff _ _
example : tests check_ff8bfe264e50_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第五条（节选）　市和区人民政府有关部门按照各自的职责分工，共同做好促进就业工作。
职责分工事项
-/
def check_afe5a4bb5fd6_5 : Rule := ⟨.allocated, "市和区人民政府有关部门", "共同做好促进就业工作"⟩
theorem rule_afe5a4bb5fd6_5 (x : Record) :
    assess check_afe5a4bb5fd6_5 x = .missing ↔
      x.inScope check_afe5a4bb5fd6_5.office check_afe5a4bb5fd6_5.matter = .yes ∧
      allocation check_afe5a4bb5fd6_5 x = .yes ∧ x.performed check_afe5a4bb5fd6_5.office check_afe5a4bb5fd6_5.matter = .no :=
  missing_iff _ _
example : tests check_afe5a4bb5fd6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第五条（节选）　发展改革、公安、规划资源、生态环境、住房城乡建设、交通运输、水务、商务、文化和旅游、卫生健康、市场监管等部门按照各自职责，做好市容和环境卫生管理相关工作。
职责分工事项
-/
def check_d33e5e249ba3_5 : Rule := ⟨.allocated, "发展改革、公安、规划资源、生态环境、住房城乡建设、交通运输、水务、商务、文化和旅游、卫生健康、市场监管等部门", "做好市容和环境卫生管理相关工作"⟩
theorem rule_d33e5e249ba3_5 (x : Record) :
    assess check_d33e5e249ba3_5 x = .missing ↔
      x.inScope check_d33e5e249ba3_5.office check_d33e5e249ba3_5.matter = .yes ∧
      allocation check_d33e5e249ba3_5 x = .yes ∧ x.performed check_d33e5e249ba3_5.office check_d33e5e249ba3_5.matter = .no :=
  missing_iff _ _
example : tests check_d33e5e249ba3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十五条（节选）　其他有关部门在各自职责范围内依法依规做好本行业、本领域的消防安全工作。
职责分工事项
-/
def check_28bde0b0a6f8_55 : Rule := ⟨.allocated, "其他有关部门", "依法依规做好本行业、本领域的消防安全工作"⟩
theorem rule_28bde0b0a6f8_55 (x : Record) :
    assess check_28bde0b0a6f8_55 x = .missing ↔
      x.inScope check_28bde0b0a6f8_55.office check_28bde0b0a6f8_55.matter = .yes ∧
      allocation check_28bde0b0a6f8_55 x = .yes ∧ x.performed check_28bde0b0a6f8_55.office check_28bde0b0a6f8_55.matter = .no :=
  missing_iff _ _
example : tests check_28bde0b0a6f8_55 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三条（节选）　市建设行政主管部门负责全市建筑市场的统一监督管理。
直接负责事项
-/
def check_11269947277d_3 : Rule := ⟨.direct, "市建设行政主管部门", "全市建筑市场的统一监督管理"⟩
theorem rule_11269947277d_3 (x : Record) :
    assess check_11269947277d_3 x = .missing ↔
      x.inScope check_11269947277d_3.office check_11269947277d_3.matter = .yes ∧
      allocation check_11269947277d_3 x = .yes ∧ x.performed check_11269947277d_3.office check_11269947277d_3.matter = .no :=
  missing_iff _ _
example : tests check_11269947277d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十九条（节选）　建设行政主管部门负责对工资预储账户实施监督。
直接负责事项
-/
def check_11269947277d_39 : Rule := ⟨.direct, "建设行政主管部门", "对工资预储账户实施监督"⟩
theorem rule_11269947277d_39 (x : Record) :
    assess check_11269947277d_39 x = .missing ↔
      x.inScope check_11269947277d_39.office check_11269947277d_39.matter = .yes ∧
      allocation check_11269947277d_39 x = .yes ∧ x.performed check_11269947277d_39.office check_11269947277d_39.matter = .no :=
  missing_iff _ _
example : tests check_11269947277d_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十四条（节选）　区人民政府负责组织实施本辖区内既有建筑节能改造。
直接负责事项
-/
def check_733c1a1fa6bb_34 : Rule := ⟨.direct, "区人民政府", "组织实施本辖区内既有建筑节能改造"⟩
theorem rule_733c1a1fa6bb_34 (x : Record) :
    assess check_733c1a1fa6bb_34 x = .missing ↔
      x.inScope check_733c1a1fa6bb_34.office check_733c1a1fa6bb_34.matter = .yes ∧
      allocation check_733c1a1fa6bb_34 x = .yes ∧ x.performed check_733c1a1fa6bb_34.office check_733c1a1fa6bb_34.matter = .no :=
  missing_iff _ _
example : tests check_733c1a1fa6bb_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十条（节选）　建设行政主管部门负责既有建筑节能改造工程的工程质量和施工安全的监督管理。
直接负责事项
-/
def check_733c1a1fa6bb_40 : Rule := ⟨.direct, "建设行政主管部门", "既有建筑节能改造工程的工程质量和施工安全的监督管理"⟩
theorem rule_733c1a1fa6bb_40 (x : Record) :
    assess check_733c1a1fa6bb_40 x = .missing ↔
      x.inScope check_733c1a1fa6bb_40.office check_733c1a1fa6bb_40.matter = .yes ∧
      allocation check_733c1a1fa6bb_40 x = .yes ∧ x.performed check_733c1a1fa6bb_40.office check_733c1a1fa6bb_40.matter = .no :=
  missing_iff _ _
example : tests check_733c1a1fa6bb_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三条（节选）　水行政管理部门负责水利专业建设工程施工安全的监督管理。
直接负责事项
-/
def check_a0e88c5e36be_3 : Rule := ⟨.direct, "水行政管理部门", "水利专业建设工程施工安全的监督管理"⟩
theorem rule_a0e88c5e36be_3 (x : Record) :
    assess check_a0e88c5e36be_3 x = .missing ↔
      x.inScope check_a0e88c5e36be_3.office check_a0e88c5e36be_3.matter = .yes ∧
      allocation check_a0e88c5e36be_3 x = .yes ∧ x.performed check_a0e88c5e36be_3.office check_a0e88c5e36be_3.matter = .no :=
  missing_iff _ _
example : tests check_a0e88c5e36be_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第六条（节选）　市、区人民政府民政部门负责本行政区域内志愿服务行政管理工作。
直接负责事项
-/
def check_b53dc4842997_6 : Rule := ⟨.direct, "市、区人民政府民政部门", "本行政区域内志愿服务行政管理工作"⟩
theorem rule_b53dc4842997_6 (x : Record) :
    assess check_b53dc4842997_6 x = .missing ↔
      x.inScope check_b53dc4842997_6.office check_b53dc4842997_6.matter = .yes ∧
      allocation check_b53dc4842997_6 x = .yes ∧ x.performed check_b53dc4842997_6.office check_b53dc4842997_6.matter = .no :=
  missing_iff _ _
example : tests check_b53dc4842997_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四条（节选）　规划、工商、价格等行政主管部门按照各自职责，做好房地产交易的相关管理工作。
职责分工事项
-/
def check_fd2c5a07b0f7_4 : Rule := ⟨.allocated, "规划、工商、价格等行政主管部门", "做好房地产交易的相关管理工作"⟩
theorem rule_fd2c5a07b0f7_4 (x : Record) :
    assess check_fd2c5a07b0f7_4 x = .missing ↔
      x.inScope check_fd2c5a07b0f7_4.office check_fd2c5a07b0f7_4.matter = .yes ∧
      allocation check_fd2c5a07b0f7_4 x = .yes ∧ x.performed check_fd2c5a07b0f7_4.office check_fd2c5a07b0f7_4.matter = .no :=
  missing_iff _ _
example : tests check_fd2c5a07b0f7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第三条（节选）　建设、商务、工业、财政、水利、交通、信息产业等有关行政主管部门按照各自职责做好相关监督管理工作。
职责分工事项
-/
def check_ace1addfd1ec_3 : Rule := ⟨.allocated, "建设、商务、工业、财政、水利、交通、信息产业等有关行政主管部门", "做好相关监督管理工作"⟩
theorem rule_ace1addfd1ec_3 (x : Record) :
    assess check_ace1addfd1ec_3 x = .missing ↔
      x.inScope check_ace1addfd1ec_3.office check_ace1addfd1ec_3.matter = .yes ∧
      allocation check_ace1addfd1ec_3 x = .yes ∧ x.performed check_ace1addfd1ec_3.office check_ace1addfd1ec_3.matter = .no :=
  missing_iff _ _
example : tests check_ace1addfd1ec_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第六条（节选）　市和区退役军人工作主管部门负责组织实施本行政区域内的拥军优属工作。
直接负责事项
-/
def check_aa359b6e4a3e_6 : Rule := ⟨.direct, "市和区退役军人工作主管部门", "组织实施本行政区域内的拥军优属工作"⟩
theorem rule_aa359b6e4a3e_6 (x : Record) :
    assess check_aa359b6e4a3e_6 x = .missing ↔
      x.inScope check_aa359b6e4a3e_6.office check_aa359b6e4a3e_6.matter = .yes ∧
      allocation check_aa359b6e4a3e_6 x = .yes ∧ x.performed check_aa359b6e4a3e_6.office check_aa359b6e4a3e_6.matter = .no :=
  missing_iff _ _
example : tests check_aa359b6e4a3e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第六条（节选）　人力资源和社会保障部门负责京津冀一卡通服务管理工作。
直接负责事项
-/
def check_40bc20663135_6 : Rule := ⟨.direct, "人力资源和社会保障部门", "京津冀一卡通服务管理工作"⟩
theorem rule_40bc20663135_6 (x : Record) :
    assess check_40bc20663135_6 x = .missing ↔
      x.inScope check_40bc20663135_6.office check_40bc20663135_6.matter = .yes ∧
      allocation check_40bc20663135_6 x = .yes ∧ x.performed check_40bc20663135_6.office check_40bc20663135_6.matter = .no :=
  missing_iff _ _
example : tests check_40bc20663135_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四条（节选）　市发展改革部门负责议事协调机构有关日常工作。
直接负责事项
-/
def check_72f30b0c0fa3_4 : Rule := ⟨.direct, "市发展改革部门", "议事协调机构有关日常工作"⟩
theorem rule_72f30b0c0fa3_4 (x : Record) :
    assess check_72f30b0c0fa3_4 x = .missing ↔
      x.inScope check_72f30b0c0fa3_4.office check_72f30b0c0fa3_4.matter = .yes ∧
      allocation check_72f30b0c0fa3_4 x = .yes ∧ x.performed check_72f30b0c0fa3_4.office check_72f30b0c0fa3_4.matter = .no :=
  missing_iff _ _
example : tests check_72f30b0c0fa3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第七条（节选）　市网络安全和信息化、住房城乡建设、规划和自然资源、生态环境、应急管理、审计等部门在各自职责范围内依法做好政府投资管理和监督相关工作。
职责分工事项
-/
def check_b1a2fea0e82d_7 : Rule := ⟨.allocated, "市网络安全和信息化、住房城乡建设、规划和自然资源、生态环境、应急管理、审计等部门", "依法做好政府投资管理和监督相关工作"⟩
theorem rule_b1a2fea0e82d_7 (x : Record) :
    assess check_b1a2fea0e82d_7 x = .missing ↔
      x.inScope check_b1a2fea0e82d_7.office check_b1a2fea0e82d_7.matter = .yes ∧
      allocation check_b1a2fea0e82d_7 x = .yes ∧ x.performed check_b1a2fea0e82d_7.office check_b1a2fea0e82d_7.matter = .no :=
  missing_iff _ _
example : tests check_b1a2fea0e82d_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十一条（节选）　市发展改革部门负责审批项目建议书、可行性研究报告。
直接负责事项
-/
def check_b1a2fea0e82d_11 : Rule := ⟨.direct, "市发展改革部门", "审批项目建议书、可行性研究报告"⟩
theorem rule_b1a2fea0e82d_11 (x : Record) :
    assess check_b1a2fea0e82d_11 x = .missing ↔
      x.inScope check_b1a2fea0e82d_11.office check_b1a2fea0e82d_11.matter = .yes ∧
      allocation check_b1a2fea0e82d_11 x = .yes ∧ x.performed check_b1a2fea0e82d_11.office check_b1a2fea0e82d_11.matter = .no :=
  missing_iff _ _
example : tests check_b1a2fea0e82d_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十五条（节选）　市审计机关负责对市级政府投资项目的概算执行、预算执行和竣工决算等方面进行审计监督。
直接负责事项
-/
def check_b1a2fea0e82d_45 : Rule := ⟨.direct, "市审计机关", "对市级政府投资项目的概算执行、预算执行和竣工决算等方面进行审计监督"⟩
theorem rule_b1a2fea0e82d_45 (x : Record) :
    assess check_b1a2fea0e82d_45 x = .missing ↔
      x.inScope check_b1a2fea0e82d_45.office check_b1a2fea0e82d_45.matter = .yes ∧
      allocation check_b1a2fea0e82d_45 x = .yes ∧ x.performed check_b1a2fea0e82d_45.office check_b1a2fea0e82d_45.matter = .no :=
  missing_iff _ _
example : tests check_b1a2fea0e82d_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第三条（节选）　本市各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_1168d93fa383_3 : Rule := ⟨.direct, "本市各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_1168d93fa383_3 (x : Record) :
    assess check_1168d93fa383_3 x = .missing ↔
      x.inScope check_1168d93fa383_3.office check_1168d93fa383_3.matter = .yes ∧
      allocation check_1168d93fa383_3 x = .yes ∧ x.performed check_1168d93fa383_3.office check_1168d93fa383_3.matter = .no :=
  missing_iff _ _
example : tests check_1168d93fa383_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第八条（节选）　区、县人民政府负责定期对所辖行政区域内的不可移动文物进行普查登记。
直接负责事项
-/
def check_1168d93fa383_8 : Rule := ⟨.direct, "区、县人民政府", "定期对所辖行政区域内的不可移动文物进行普查登记"⟩
theorem rule_1168d93fa383_8 (x : Record) :
    assess check_1168d93fa383_8 x = .missing ↔
      x.inScope check_1168d93fa383_8.office check_1168d93fa383_8.matter = .yes ∧
      allocation check_1168d93fa383_8 x = .yes ∧ x.performed check_1168d93fa383_8.office check_1168d93fa383_8.matter = .no :=
  missing_iff _ _
example : tests check_1168d93fa383_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四条（节选）　发展改革、教育、工业和信息化、公安、规划资源、生态环境、交通运输、农业农村、商务、应急管理、市场监管、体育等部门在各自职责范围内，做好促进旅游业发展的相关工作。
职责分工事项
-/
def check_5945dc7423fb_4 : Rule := ⟨.allocated, "发展改革、教育、工业和信息化、公安、规划资源、生态环境、交通运输、农业农村、商务、应急管理、市场监管、体育等部门", "做好促进旅游业发展的相关工作"⟩
theorem rule_5945dc7423fb_4 (x : Record) :
    assess check_5945dc7423fb_4 x = .missing ↔
      x.inScope check_5945dc7423fb_4.office check_5945dc7423fb_4.matter = .yes ∧
      allocation check_5945dc7423fb_4 x = .yes ∧ x.performed check_5945dc7423fb_4.office check_5945dc7423fb_4.matter = .no :=
  missing_iff _ _
example : tests check_5945dc7423fb_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五条（节选）　文化和旅游部门负责旅游综合协调机制的日常工作。
直接负责事项
-/
def check_5945dc7423fb_5 : Rule := ⟨.direct, "文化和旅游部门", "旅游综合协调机制的日常工作"⟩
theorem rule_5945dc7423fb_5 (x : Record) :
    assess check_5945dc7423fb_5 x = .missing ↔
      x.inScope check_5945dc7423fb_5.office check_5945dc7423fb_5.matter = .yes ∧
      allocation check_5945dc7423fb_5 x = .yes ∧ x.performed check_5945dc7423fb_5.office check_5945dc7423fb_5.matter = .no :=
  missing_iff _ _
example : tests check_5945dc7423fb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十一条（节选）　新闻出版、教育、电信、公安、民政、文化和旅游、卫生健康、市场监督管理、广播电视等有关部门按照各自职责做好未成年人网络保护相关工作。
职责分工事项
-/
def check_e3984df81cb9_51 : Rule := ⟨.allocated, "新闻出版、教育、电信、公安、民政、文化和旅游、卫生健康、市场监督管理、广播电视等有关部门", "做好未成年人网络保护相关工作"⟩
theorem rule_e3984df81cb9_51 (x : Record) :
    assess check_e3984df81cb9_51 x = .missing ↔
      x.inScope check_e3984df81cb9_51.office check_e3984df81cb9_51.matter = .yes ∧
      allocation check_e3984df81cb9_51 x = .yes ∧ x.performed check_e3984df81cb9_51.office check_e3984df81cb9_51.matter = .no :=
  missing_iff _ _
example : tests check_e3984df81cb9_51 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十九条（节选）　市场监管部门负责对影响机动车和非道路移动机械排放大气污染物的燃料、氮氧化物还原剂等有关产品的质量进行监督检查。
直接负责事项
-/
def check_2f951d25b636_19 : Rule := ⟨.direct, "市场监管部门", "对影响机动车和非道路移动机械排放大气污染物的燃料、氮氧化物还原剂等有关产品的质量进行监督检查"⟩
theorem rule_2f951d25b636_19 (x : Record) :
    assess check_2f951d25b636_19 x = .missing ↔
      x.inScope check_2f951d25b636_19.office check_2f951d25b636_19.matter = .yes ∧
      allocation check_2f951d25b636_19 x = .yes ∧ x.performed check_2f951d25b636_19.office check_2f951d25b636_19.matter = .no :=
  missing_iff _ _
example : tests check_2f951d25b636_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第六条（节选）　市和区民政部门负责指导、协调本办法在本行政区域内的贯彻实施。
直接负责事项
-/
def check_86e101a0c174_6 : Rule := ⟨.direct, "市和区民政部门", "指导、协调本办法在本行政区域内的贯彻实施"⟩
theorem rule_86e101a0c174_6 (x : Record) :
    assess check_86e101a0c174_6 x = .missing ↔
      x.inScope check_86e101a0c174_6.office check_86e101a0c174_6.matter = .yes ∧
      allocation check_86e101a0c174_6 x = .yes ∧ x.performed check_86e101a0c174_6.office check_86e101a0c174_6.matter = .no :=
  missing_iff _ _
example : tests check_86e101a0c174_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第四条（节选）　区民政部门负责本行政区域的殡葬管理工作。
直接负责事项
-/
def check_64835e543afa_4 : Rule := ⟨.direct, "区民政部门", "本行政区域的殡葬管理工作"⟩
theorem rule_64835e543afa_4 (x : Record) :
    assess check_64835e543afa_4 x = .missing ↔
      x.inScope check_64835e543afa_4.office check_64835e543afa_4.matter = .yes ∧
      allocation check_64835e543afa_4 x = .yes ∧ x.performed check_64835e543afa_4.office check_64835e543afa_4.matter = .no :=
  missing_iff _ _
example : tests check_64835e543afa_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第五条（节选）　发展改革、财政、规划资源、生态环境、住房城乡建设、交通运输、水务、农业农村、文化和旅游、市场监管、林业等部门应当在各自职责范围内，共同做好气候资源保护和开发利用相关工作。
职责分工事项
-/
def check_b1d0296d60e2_5 : Rule := ⟨.allocated, "发展改革、财政、规划资源、生态环境、住房城乡建设、交通运输、水务、农业农村、文化和旅游、市场监管、林业等部门", "共同做好气候资源保护和开发利用相关工作"⟩
theorem rule_b1d0296d60e2_5 (x : Record) :
    assess check_b1d0296d60e2_5 x = .missing ↔
      x.inScope check_b1d0296d60e2_5.office check_b1d0296d60e2_5.matter = .yes ∧
      allocation check_b1d0296d60e2_5 x = .yes ∧ x.performed check_b1d0296d60e2_5.office check_b1d0296d60e2_5.matter = .no :=
  missing_iff _ _
example : tests check_b1d0296d60e2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第五条（节选）　市和区、县气象主管机构负责本行政区域内气象灾害的监测、预报、预警、风险评估和人工影响天气等工作。
直接负责事项
-/
def check_33053375771f_5 : Rule := ⟨.direct, "市和区、县气象主管机构", "本行政区域内气象灾害的监测、预报、预警、风险评估和人工影响天气等工作"⟩
theorem rule_33053375771f_5 (x : Record) :
    assess check_33053375771f_5 x = .missing ↔
      x.inScope check_33053375771f_5.office check_33053375771f_5.matter = .yes ∧
      allocation check_33053375771f_5 x = .yes ∧ x.performed check_33053375771f_5.office check_33053375771f_5.matter = .no :=
  missing_iff _ _
example : tests check_33053375771f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第六条（节选）　市水行政主管部门负责本市行政区域内水资源保护和城镇排水、污水集中处理的管理和监督工作；
直接负责事项
-/
def check_6796228f520e_6 : Rule := ⟨.direct, "市水行政主管部门", "本市行政区域内水资源保护和城镇排水、污水集中处理的管理和监督工作"⟩
theorem rule_6796228f520e_6 (x : Record) :
    assess check_6796228f520e_6 x = .missing ↔
      x.inScope check_6796228f520e_6.office check_6796228f520e_6.matter = .yes ∧
      allocation check_6796228f520e_6 x = .yes ∧ x.performed check_6796228f520e_6.office check_6796228f520e_6.matter = .no :=
  missing_iff _ _
example : tests check_6796228f520e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第六条（节选）　生态环境部门负责永定河流域生态环境保护统一监督管理工作。
直接负责事项
-/
def check_1565e1b7abde_6 : Rule := ⟨.direct, "生态环境部门", "永定河流域生态环境保护统一监督管理工作"⟩
theorem rule_1565e1b7abde_6 (x : Record) :
    assess check_1565e1b7abde_6 x = .missing ↔
      x.inScope check_1565e1b7abde_6.office check_1565e1b7abde_6.matter = .yes ∧
      allocation check_1565e1b7abde_6 x = .yes ∧ x.performed check_1565e1b7abde_6.office check_1565e1b7abde_6.matter = .no :=
  missing_iff _ _
example : tests check_1565e1b7abde_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第五条（节选）　规划和自然资源、生态环境、城市管理、农业农村、文化和旅游、航道等有关管理部门按照各自职责做好相关工作。
职责分工事项
-/
def check_f3f9cd133403_5 : Rule := ⟨.allocated, "规划和自然资源、生态环境、城市管理、农业农村、文化和旅游、航道等有关管理部门", "做好相关工作"⟩
theorem rule_f3f9cd133403_5 (x : Record) :
    assess check_f3f9cd133403_5 x = .missing ↔
      x.inScope check_f3f9cd133403_5.office check_f3f9cd133403_5.matter = .yes ∧
      allocation check_f3f9cd133403_5 x = .yes ∧ x.performed check_f3f9cd133403_5.office check_f3f9cd133403_5.matter = .no :=
  missing_iff _ _
example : tests check_f3f9cd133403_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第四条（节选）　市规划资源部门负责全市测绘工作的统一监督管理。
直接负责事项
-/
def check_fdd73ddfb5d6_4 : Rule := ⟨.direct, "市规划资源部门", "全市测绘工作的统一监督管理"⟩
theorem rule_fdd73ddfb5d6_4 (x : Record) :
    assess check_fdd73ddfb5d6_4 x = .missing ↔
      x.inScope check_fdd73ddfb5d6_4.office check_fdd73ddfb5d6_4.matter = .yes ∧
      allocation check_fdd73ddfb5d6_4 x = .yes ∧ x.performed check_fdd73ddfb5d6_4.office check_fdd73ddfb5d6_4.matter = .no :=
  missing_iff _ _
example : tests check_fdd73ddfb5d6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三条（节选）　市海洋行政主管部门负责本市海域使用的监督管理。
直接负责事项
-/
def check_8d1b01266d62_3 : Rule := ⟨.direct, "市海洋行政主管部门", "本市海域使用的监督管理"⟩
theorem rule_8d1b01266d62_3 (x : Record) :
    assess check_8d1b01266d62_3 x = .missing ↔
      x.inScope check_8d1b01266d62_3.office check_8d1b01266d62_3.matter = .yes ∧
      allocation check_8d1b01266d62_3 x = .yes ∧ x.performed check_8d1b01266d62_3.office check_8d1b01266d62_3.matter = .no :=
  missing_iff _ _
example : tests check_8d1b01266d62_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第三条（节选）　有农业的区渔业主管部门负责本行政区域内的渔业工作；
直接负责事项
-/
def check_d30e0f7c973c_3 : Rule := ⟨.direct, "有农业的区渔业主管部门", "本行政区域内的渔业工作"⟩
theorem rule_d30e0f7c973c_3 (x : Record) :
    assess check_d30e0f7c973c_3 x = .missing ↔
      x.inScope check_d30e0f7c973c_3.office check_d30e0f7c973c_3.matter = .yes ∧
      allocation check_d30e0f7c973c_3 x = .yes ∧ x.performed check_d30e0f7c973c_3.office check_d30e0f7c973c_3.matter = .no :=
  missing_iff _ _
example : tests check_d30e0f7c973c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五条（节选）　发展改革、公安、规划资源、住房城乡建设、交通运输、应急管理、市场监管等部门和消防救援机构按照各自职责，做好燃气管理相关工作。
职责分工事项
-/
def check_df29656f29ec_5 : Rule := ⟨.allocated, "发展改革、公安、规划资源、住房城乡建设、交通运输、应急管理、市场监管等部门和消防救援机构", "做好燃气管理相关工作"⟩
theorem rule_df29656f29ec_5 (x : Record) :
    assess check_df29656f29ec_5 x = .missing ↔
      x.inScope check_df29656f29ec_5.office check_df29656f29ec_5.matter = .yes ∧
      allocation check_df29656f29ec_5 x = .yes ∧ x.performed check_df29656f29ec_5.office check_df29656f29ec_5.matter = .no :=
  missing_iff _ _
example : tests check_df29656f29ec_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五条（节选）　市和区特种设备安全监督管理部门负责本行政区域内特种设备安全监督管理工作。
直接负责事项
-/
def check_d171608ee244_5 : Rule := ⟨.direct, "市和区特种设备安全监督管理部门", "本行政区域内特种设备安全监督管理工作"⟩
theorem rule_d171608ee244_5 (x : Record) :
    assess check_d171608ee244_5 x = .missing ↔
      x.inScope check_d171608ee244_5.office check_d171608ee244_5.matter = .yes ∧
      allocation check_d171608ee244_5 x = .yes ∧ x.performed check_d171608ee244_5.office check_d171608ee244_5.matter = .no :=
  missing_iff _ _
example : tests check_d171608ee244_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十四条（节选）　事故发生地的区人民政府负责组织本行政区域内有关部门做好事故救援、处置以及善后处理工作。
直接负责事项
-/
def check_d171608ee244_54 : Rule := ⟨.direct, "事故发生地的区人民政府", "组织本行政区域内有关部门做好事故救援、处置以及善后处理工作"⟩
theorem rule_d171608ee244_54 (x : Record) :
    assess check_d171608ee244_54 x = .missing ↔
      x.inScope check_d171608ee244_54.office check_d171608ee244_54.matter = .yes ∧
      allocation check_d171608ee244_54 x = .yes ∧ x.performed check_d171608ee244_54.office check_d171608ee244_54.matter = .no :=
  missing_iff _ _
example : tests check_d171608ee244_54 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第七条（节选）　生态环境主管部门负责组织、协调、指导本行政区域生态文明教育工作。
直接负责事项
-/
def check_23eba352c589_7 : Rule := ⟨.direct, "生态环境主管部门", "组织、协调、指导本行政区域生态文明教育工作"⟩
theorem rule_23eba352c589_7 (x : Record) :
    assess check_23eba352c589_7 x = .missing ↔
      x.inScope check_23eba352c589_7.office check_23eba352c589_7.matter = .yes ∧
      allocation check_23eba352c589_7 x = .yes ∧ x.performed check_23eba352c589_7.office check_23eba352c589_7.matter = .no :=
  missing_iff _ _
example : tests check_23eba352c589_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第五条（节选）　区城市管理部门负责本辖区内生活垃圾管理工作。
直接负责事项
-/
def check_97e8557f0368_5 : Rule := ⟨.direct, "区城市管理部门", "本辖区内生活垃圾管理工作"⟩
theorem rule_97e8557f0368_5 (x : Record) :
    assess check_97e8557f0368_5 x = .missing ↔
      x.inScope check_97e8557f0368_5.office check_97e8557f0368_5.matter = .yes ∧
      allocation check_97e8557f0368_5 x = .yes ∧ x.performed check_97e8557f0368_5.office check_97e8557f0368_5.matter = .no :=
  missing_iff _ _
example : tests check_97e8557f0368_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第五条（节选）　市畜牧兽医行政主管部门负责全市畜牧业的监督管理工作。
直接负责事项
-/
def check_51f6bbf57ecc_5 : Rule := ⟨.direct, "市畜牧兽医行政主管部门", "全市畜牧业的监督管理工作"⟩
theorem rule_51f6bbf57ecc_5 (x : Record) :
    assess check_51f6bbf57ecc_5 x = .missing ↔
      x.inScope check_51f6bbf57ecc_5.office check_51f6bbf57ecc_5.matter = .yes ∧
      allocation check_51f6bbf57ecc_5 x = .yes ∧ x.performed check_51f6bbf57ecc_5.office check_51f6bbf57ecc_5.matter = .no :=
  missing_iff _ _
example : tests check_51f6bbf57ecc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第五条（节选）　市和区平安建设工作组织协调部门负责矛盾纠纷多元化解工作的统筹推动、督导落实等工作。
直接负责事项
-/
def check_2aa8d306f41a_5 : Rule := ⟨.direct, "市和区平安建设工作组织协调部门", "矛盾纠纷多元化解工作的统筹推动、督导落实等工作"⟩
theorem rule_2aa8d306f41a_5 (x : Record) :
    assess check_2aa8d306f41a_5 x = .missing ↔
      x.inScope check_2aa8d306f41a_5.office check_2aa8d306f41a_5.matter = .yes ∧
      allocation check_2aa8d306f41a_5 x = .yes ∧ x.performed check_2aa8d306f41a_5.office check_2aa8d306f41a_5.matter = .no :=
  missing_iff _ _
example : tests check_2aa8d306f41a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第六条（节选）　区地质矿产主管部门负责本行政区域内矿产资源勘查、开采的监督管理工作。
直接负责事项
-/
def check_f9fb3963a707_6 : Rule := ⟨.direct, "区地质矿产主管部门", "本行政区域内矿产资源勘查、开采的监督管理工作"⟩
theorem rule_f9fb3963a707_6 (x : Record) :
    assess check_f9fb3963a707_6 x = .missing ↔
      x.inScope check_f9fb3963a707_6.office check_f9fb3963a707_6.matter = .yes ∧
      allocation check_f9fb3963a707_6 x = .yes ∧ x.performed check_f9fb3963a707_6.office check_f9fb3963a707_6.matter = .no :=
  missing_iff _ _
example : tests check_f9fb3963a707_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第七条（节选）　市地质矿产主管部门负责本市矿产资源规划的组织实施。
直接负责事项
-/
def check_f9fb3963a707_7 : Rule := ⟨.direct, "市地质矿产主管部门", "本市矿产资源规划的组织实施"⟩
theorem rule_f9fb3963a707_7 (x : Record) :
    assess check_f9fb3963a707_7 x = .missing ↔
      x.inScope check_f9fb3963a707_7.office check_f9fb3963a707_7.matter = .yes ∧
      allocation check_f9fb3963a707_7 x = .yes ∧ x.performed check_f9fb3963a707_7.office check_f9fb3963a707_7.matter = .no :=
  missing_iff _ _
example : tests check_f9fb3963a707_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第十三条（节选）　市统计、发展改革、生态环境等部门应当按照各自职责，加强碳排放数据收集、评估核算及清单编制等工作。
职责分工事项
-/
def check_c4127df071bb_13 : Rule := ⟨.allocated, "市统计、发展改革、生态环境等部门", "加强碳排放数据收集、评估核算及清单编制等工作"⟩
theorem rule_c4127df071bb_13 (x : Record) :
    assess check_c4127df071bb_13 x = .missing ↔
      x.inScope check_c4127df071bb_13.office check_c4127df071bb_13.matter = .yes ∧
      allocation check_c4127df071bb_13 x = .yes ∧ x.performed check_c4127df071bb_13.office check_c4127df071bb_13.matter = .no :=
  missing_iff _ _
example : tests check_c4127df071bb_13 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第六条（节选）　市和区人民政府有关部门应当按照各自职责，做好社会信用体系建设的相关工作。
职责分工事项
-/
def check_3f085cebdfae_6 : Rule := ⟨.allocated, "市和区人民政府有关部门", "做好社会信用体系建设的相关工作"⟩
theorem rule_3f085cebdfae_6 (x : Record) :
    assess check_3f085cebdfae_6 x = .missing ↔
      x.inScope check_3f085cebdfae_6.office check_3f085cebdfae_6.matter = .yes ∧
      allocation check_3f085cebdfae_6 x = .yes ∧ x.performed check_3f085cebdfae_6.office check_3f085cebdfae_6.matter = .no :=
  missing_iff _ _
example : tests check_3f085cebdfae_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第八条（节选）　区科学技术行政部门负责本行政区域内的科学技术进步工作。
直接负责事项
-/
def check_31d3ab42cd18_8 : Rule := ⟨.direct, "区科学技术行政部门", "本行政区域内的科学技术进步工作"⟩
theorem rule_31d3ab42cd18_8 (x : Record) :
    assess check_31d3ab42cd18_8 x = .missing ↔
      x.inScope check_31d3ab42cd18_8.office check_31d3ab42cd18_8.matter = .yes ∧
      allocation check_31d3ab42cd18_8 x = .yes ∧ x.performed check_31d3ab42cd18_8.office check_31d3ab42cd18_8.matter = .no :=
  missing_iff _ _
example : tests check_31d3ab42cd18_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十二条（节选）　应急管理部门负责推动应急避难场所建设工作。
直接负责事项
-/
def check_17aebc376d83_22 : Rule := ⟨.direct, "应急管理部门", "推动应急避难场所建设工作"⟩
theorem rule_17aebc376d83_22 (x : Record) :
    assess check_17aebc376d83_22 x = .missing ↔
      x.inScope check_17aebc376d83_22.office check_17aebc376d83_22.matter = .yes ∧
      allocation check_17aebc376d83_22 x = .yes ∧ x.performed check_17aebc376d83_22.office check_17aebc376d83_22.matter = .no :=
  missing_iff _ _
example : tests check_17aebc376d83_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十三条（节选）　应急管理部门负责统筹协调应急物资保障；
直接负责事项
-/
def check_17aebc376d83_33 : Rule := ⟨.direct, "应急管理部门", "统筹协调应急物资保障"⟩
theorem rule_17aebc376d83_33 (x : Record) :
    assess check_17aebc376d83_33 x = .missing ↔
      x.inScope check_17aebc376d83_33.office check_17aebc376d83_33.matter = .yes ∧
      allocation check_17aebc376d83_33 x = .yes ∧ x.performed check_17aebc376d83_33.office check_17aebc376d83_33.matter = .no :=
  missing_iff _ _
example : tests check_17aebc376d83_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五条（节选）　发展改革部门负责组织拟订地方政府粮食储备的总量计划等工作。
直接负责事项
-/
def check_23a30bbbffe6_5 : Rule := ⟨.direct, "发展改革部门", "组织拟订地方政府粮食储备的总量计划等工作"⟩
theorem rule_23a30bbbffe6_5 (x : Record) :
    assess check_23a30bbbffe6_5 x = .missing ↔
      x.inScope check_23a30bbbffe6_5.office check_23a30bbbffe6_5.matter = .yes ∧
      allocation check_23a30bbbffe6_5 x = .yes ∧ x.performed check_23a30bbbffe6_5.office check_23a30bbbffe6_5.matter = .no :=
  missing_iff _ _
example : tests check_23a30bbbffe6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第六条（节选）　退役军人事务部门负责红色资源中英雄烈士纪念设施的保护、管理、利用以及烈士褒扬工作。
直接负责事项
-/
def check_73ae437a02ae_6 : Rule := ⟨.direct, "退役军人事务部门", "红色资源中英雄烈士纪念设施的保护、管理、利用以及烈士褒扬工作"⟩
theorem rule_73ae437a02ae_6 (x : Record) :
    assess check_73ae437a02ae_6 x = .missing ↔
      x.inScope check_73ae437a02ae_6.office check_73ae437a02ae_6.matter = .yes ∧
      allocation check_73ae437a02ae_6 x = .yes ∧ x.performed check_73ae437a02ae_6.office check_73ae437a02ae_6.matter = .no :=
  missing_iff _ _
example : tests check_73ae437a02ae_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第四条（节选）　市统计行政管理部门负责组织领导和协调本市统计工作。
直接负责事项
-/
def check_4f213ae6c14b_4 : Rule := ⟨.direct, "市统计行政管理部门", "组织领导和协调本市统计工作"⟩
theorem rule_4f213ae6c14b_4 (x : Record) :
    assess check_4f213ae6c14b_4 x = .missing ↔
      x.inScope check_4f213ae6c14b_4.office check_4f213ae6c14b_4.matter = .yes ∧
      allocation check_4f213ae6c14b_4 x = .yes ∧ x.performed check_4f213ae6c14b_4.office check_4f213ae6c14b_4.matter = .no :=
  missing_iff _ _
example : tests check_4f213ae6c14b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第五条（节选）　市城市管理主管部门负责本市城市绿化工作。
直接负责事项
-/
def check_99faa2112e8c_5 : Rule := ⟨.direct, "市城市管理主管部门", "本市城市绿化工作"⟩
theorem rule_99faa2112e8c_5 (x : Record) :
    assess check_99faa2112e8c_5 x = .missing ↔
      x.inScope check_99faa2112e8c_5.office check_99faa2112e8c_5.matter = .yes ∧
      allocation check_99faa2112e8c_5 x = .yes ∧ x.performed check_99faa2112e8c_5.office check_99faa2112e8c_5.matter = .no :=
  missing_iff _ _
example : tests check_99faa2112e8c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第五条（节选）　市和区网信部门负责本行政区域内网络安全和信息化发展工作的统筹协调和相关监督管理工作。
直接负责事项
-/
def check_b60a6dd5fd31_5 : Rule := ⟨.direct, "市和区网信部门", "本行政区域内网络安全和信息化发展工作的统筹协调和相关监督管理工作"⟩
theorem rule_b60a6dd5fd31_5 (x : Record) :
    assess check_b60a6dd5fd31_5 x = .missing ↔
      x.inScope check_b60a6dd5fd31_5.office check_b60a6dd5fd31_5.matter = .yes ∧
      allocation check_b60a6dd5fd31_5 x = .yes ∧ x.performed check_b60a6dd5fd31_5.office check_b60a6dd5fd31_5.matter = .no :=
  missing_iff _ _
example : tests check_b60a6dd5fd31_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第五条（节选）　老龄工作委员会办公室负责老年人教育的协调服务工作。
直接负责事项
-/
def check_6c21e014ad3a_5 : Rule := ⟨.direct, "老龄工作委员会办公室", "老年人教育的协调服务工作"⟩
theorem rule_6c21e014ad3a_5 (x : Record) :
    assess check_6c21e014ad3a_5 x = .missing ↔
      x.inScope check_6c21e014ad3a_5.office check_6c21e014ad3a_5.matter = .yes ∧
      allocation check_6c21e014ad3a_5 x = .yes ∧ x.performed check_6c21e014ad3a_5.office check_6c21e014ad3a_5.matter = .no :=
  missing_iff _ _
example : tests check_6c21e014ad3a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第四条（节选）　区人民政府负责本行政区域内的职业教育产教融合有关工作。
直接负责事项
-/
def check_d81165adba48_4 : Rule := ⟨.direct, "区人民政府", "本行政区域内的职业教育产教融合有关工作"⟩
theorem rule_d81165adba48_4 (x : Record) :
    assess check_d81165adba48_4 x = .missing ↔
      x.inScope check_d81165adba48_4.office check_d81165adba48_4.matter = .yes ∧
      allocation check_d81165adba48_4 x = .yes ∧ x.performed check_d81165adba48_4.office check_d81165adba48_4.matter = .no :=
  missing_iff _ _
example : tests check_d81165adba48_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第五条（节选）　教育部门、人力资源和社会保障部门负责推动职业教育面向产业需求培养人才、提供服务、促进发展。
直接负责事项
-/
def check_d81165adba48_5 : Rule := ⟨.direct, "教育部门、人力资源和社会保障部门", "推动职业教育面向产业需求培养人才、提供服务、促进发展"⟩
theorem rule_d81165adba48_5 (x : Record) :
    assess check_d81165adba48_5 x = .missing ↔
      x.inScope check_d81165adba48_5.office check_d81165adba48_5.matter = .yes ∧
      allocation check_d81165adba48_5 x = .yes ∧ x.performed check_d81165adba48_5.office check_d81165adba48_5.matter = .no :=
  missing_iff _ _
example : tests check_d81165adba48_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第七条（节选）　市和区教育部门负责本行政区域内职业教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_8b2b9d4ca953_7 : Rule := ⟨.direct, "市和区教育部门", "本行政区域内职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_8b2b9d4ca953_7 (x : Record) :
    assess check_8b2b9d4ca953_7 x = .missing ↔
      x.inScope check_8b2b9d4ca953_7.office check_8b2b9d4ca953_7.matter = .yes ∧
      allocation check_8b2b9d4ca953_7 x = .yes ∧ x.performed check_8b2b9d4ca953_7.office check_8b2b9d4ca953_7.matter = .no :=
  missing_iff _ _
example : tests check_8b2b9d4ca953_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第四条（节选）　发展改革、经济和信息化、质监、工商、财政、市容园林、环保等部门按照各自职责，依法做好肥料管理的相关工作。
职责分工事项
-/
def check_f226822ee1b4_4 : Rule := ⟨.allocated, "发展改革、经济和信息化、质监、工商、财政、市容园林、环保等部门", "依法做好肥料管理的相关工作"⟩
theorem rule_f226822ee1b4_4 (x : Record) :
    assess check_f226822ee1b4_4 x = .missing ↔
      x.inScope check_f226822ee1b4_4.office check_f226822ee1b4_4.matter = .yes ∧
      allocation check_f226822ee1b4_4 x = .yes ∧ x.performed check_f226822ee1b4_4.office check_f226822ee1b4_4.matter = .no :=
  missing_iff _ _
example : tests check_f226822ee1b4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第七条（节选）　市和区、县的发展改革、财政、科技、统计、质量技术监督、环保、规划、气象等部门按照各自职责，协同做好节能工作。
职责分工事项
-/
def check_bd5974a5473a_7 : Rule := ⟨.allocated, "市和区、县的发展改革、财政、科技、统计、质量技术监督、环保、规划、气象等部门", "协同做好节能工作"⟩
theorem rule_bd5974a5473a_7 (x : Record) :
    assess check_bd5974a5473a_7 x = .missing ↔
      x.inScope check_bd5974a5473a_7.office check_bd5974a5473a_7.matter = .yes ∧
      allocation check_bd5974a5473a_7 x = .yes ∧ x.performed check_bd5974a5473a_7.office check_bd5974a5473a_7.matter = .no :=
  missing_iff _ _
example : tests check_bd5974a5473a_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第四条（节选）　市和区、县水行政主管部门负责日常工作。
直接负责事项
-/
def check_0445e0254d69_4 : Rule := ⟨.direct, "市和区、县水行政主管部门", "日常工作"⟩
theorem rule_0445e0254d69_4 (x : Record) :
    assess check_0445e0254d69_4 x = .missing ↔
      x.inScope check_0445e0254d69_4.office check_0445e0254d69_4.matter = .yes ∧
      allocation check_0445e0254d69_4 x = .yes ∧ x.performed check_0445e0254d69_4.office check_0445e0254d69_4.matter = .no :=
  missing_iff _ _
example : tests check_0445e0254d69_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第五条（节选）　公安机关负责见义勇为人员奖励和保护日常工作。
直接负责事项
-/
def check_43572fc1f7f1_5 : Rule := ⟨.direct, "公安机关", "见义勇为人员奖励和保护日常工作"⟩
theorem rule_43572fc1f7f1_5 (x : Record) :
    assess check_43572fc1f7f1_5 x = .missing ↔
      x.inScope check_43572fc1f7f1_5.office check_43572fc1f7f1_5.matter = .yes ∧
      allocation check_43572fc1f7f1_5 x = .yes ∧ x.performed check_43572fc1f7f1_5.office check_43572fc1f7f1_5.matter = .no :=
  missing_iff _ _
example : tests check_43572fc1f7f1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第三条（节选）　区市场监督管理部门负责本区计量监督管理工作。
直接负责事项
-/
def check_7a93d9ae69e7_3 : Rule := ⟨.direct, "区市场监督管理部门", "本区计量监督管理工作"⟩
theorem rule_7a93d9ae69e7_3 (x : Record) :
    assess check_7a93d9ae69e7_3 x = .missing ↔
      x.inScope check_7a93d9ae69e7_3.office check_7a93d9ae69e7_3.matter = .yes ∧
      allocation check_7a93d9ae69e7_3 x = .yes ∧ x.performed check_7a93d9ae69e7_3.office check_7a93d9ae69e7_3.matter = .no :=
  missing_iff _ _
example : tests check_7a93d9ae69e7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第六条（节选）　公安机关交通管理部门负责具体实施道路交通安全管理工作。
直接负责事项
-/
def check_a97898b6f428_6 : Rule := ⟨.direct, "公安机关交通管理部门", "具体实施道路交通安全管理工作"⟩
theorem rule_a97898b6f428_6 (x : Record) :
    assess check_a97898b6f428_6 x = .missing ↔
      x.inScope check_a97898b6f428_6.office check_a97898b6f428_6.matter = .yes ∧
      allocation check_a97898b6f428_6 x = .yes ∧ x.performed check_a97898b6f428_6.office check_a97898b6f428_6.matter = .no :=
  missing_iff _ _
example : tests check_a97898b6f428_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第五条（节选）　市文化和旅游部门负责本行政区域内长城保护工作的协调、指导和监督管理。
直接负责事项
-/
def check_64f87b800f49_5 : Rule := ⟨.direct, "市文化和旅游部门", "本行政区域内长城保护工作的协调、指导和监督管理"⟩
theorem rule_64f87b800f49_5 (x : Record) :
    assess check_64f87b800f49_5 x = .missing ↔
      x.inScope check_64f87b800f49_5.office check_64f87b800f49_5.matter = .yes ∧
      allocation check_64f87b800f49_5 x = .yes ∧ x.performed check_64f87b800f49_5.office check_64f87b800f49_5.matter = .no :=
  missing_iff _ _
example : tests check_64f87b800f49_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第五条（节选）　其他有关部门按照各自职责，做好防洪抗旱的相关工作。
职责分工事项
-/
def check_9a1738c56eb8_5 : Rule := ⟨.allocated, "其他有关部门", "做好防洪抗旱的相关工作"⟩
theorem rule_9a1738c56eb8_5 (x : Record) :
    assess check_9a1738c56eb8_5 x = .missing ↔
      x.inScope check_9a1738c56eb8_5.office check_9a1738c56eb8_5.matter = .yes ∧
      allocation check_9a1738c56eb8_5 x = .yes ∧ x.performed check_9a1738c56eb8_5.office check_9a1738c56eb8_5.matter = .no :=
  missing_iff _ _
example : tests check_9a1738c56eb8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四条（节选）　卫生健康主管部门负责本行政区域内院前医疗急救服务的统筹协调、监督管理等工作。
直接负责事项
-/
def check_846e66bfed8a_4 : Rule := ⟨.direct, "卫生健康主管部门", "本行政区域内院前医疗急救服务的统筹协调、监督管理等工作"⟩
theorem rule_846e66bfed8a_4 (x : Record) :
    assess check_846e66bfed8a_4 x = .missing ↔
      x.inScope check_846e66bfed8a_4.office check_846e66bfed8a_4.matter = .yes ∧
      allocation check_846e66bfed8a_4 x = .yes ∧ x.performed check_846e66bfed8a_4.office check_846e66bfed8a_4.matter = .no :=
  missing_iff _ _
example : tests check_846e66bfed8a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第五条（节选）　文化主管部门负责本行政区域内非物质文化遗产保护工作。
直接负责事项
-/
def check_15cc1f10c5cf_5 : Rule := ⟨.direct, "文化主管部门", "本行政区域内非物质文化遗产保护工作"⟩
theorem rule_15cc1f10c5cf_5 (x : Record) :
    assess check_15cc1f10c5cf_5 x = .missing ↔
      x.inScope check_15cc1f10c5cf_5.office check_15cc1f10c5cf_5.matter = .yes ∧
      allocation check_15cc1f10c5cf_5 x = .yes ∧ x.performed check_15cc1f10c5cf_5.office check_15cc1f10c5cf_5.matter = .no :=
  missing_iff _ _
example : tests check_15cc1f10c5cf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第六条（节选）　农业农村部门负责食用农产品从种植养殖环节到进入批发、零售市场或者食品生产加工企业前的质量安全监督管理。
直接负责事项
-/
def check_19272fb95564_6 : Rule := ⟨.direct, "农业农村部门", "食用农产品从种植养殖环节到进入批发、零售市场或者食品生产加工企业前的质量安全监督管理"⟩
theorem rule_19272fb95564_6 (x : Record) :
    assess check_19272fb95564_6 x = .missing ↔
      x.inScope check_19272fb95564_6.office check_19272fb95564_6.matter = .yes ∧
      allocation check_19272fb95564_6 x = .yes ∧ x.performed check_19272fb95564_6.office check_19272fb95564_6.matter = .no :=
  missing_iff _ _
example : tests check_19272fb95564_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十六条（节选）　区食品安全监督管理部门负责开展本地区食品生产经营风险分级管理工作。
直接负责事项
-/
def check_19272fb95564_76 : Rule := ⟨.direct, "区食品安全监督管理部门", "开展本地区食品生产经营风险分级管理工作"⟩
theorem rule_19272fb95564_76 (x : Record) :
    assess check_19272fb95564_76 x = .missing ↔
      x.inScope check_19272fb95564_76.office check_19272fb95564_76.matter = .yes ∧
      allocation check_19272fb95564_76 x = .yes ∧ x.performed check_19272fb95564_76.office check_19272fb95564_76.matter = .no :=
  missing_iff _ _
example : tests check_19272fb95564_76 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
