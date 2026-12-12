import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第二十一条（节选）　县级以上人民政府应当推动数字化发展，推进数字产业化和产业数字化，促进数字经济和实体经济深度融合；
并列三项任务
-/
def check_409956503a72_21 : Rule := ⟨"县级以上人民政府", "推动数字化发展", "推进数字产业化和产业数字化", ["促进数字经济和实体经济深度融合"]⟩
theorem rule_409956503a72_21 (x : Record) :
    review check_409956503a72_21 x = .missing ↔ gap check_409956503a72_21 x :=
  missing_iff check_409956503a72_21 x
example : tests check_409956503a72_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第二十一条（节选）　省、设区的市人民政府及其有关部门应当培育专利交易市场，规范专利交易活动，支持建立专利代理、专利技术交易、专利资产评估、专利信息咨询等中介机构。
并列三项任务
-/
def check_f5980266d9bc_21 : Rule := ⟨"省、设区的市人民政府及其有关部门", "培育专利交易市场", "规范专利交易活动", ["支持建立专利代理、专利技术交易、专利资产评估、专利信息咨询等中介机构"]⟩
theorem rule_f5980266d9bc_21 (x : Record) :
    review check_f5980266d9bc_21 x = .missing ↔ gap check_f5980266d9bc_21 x :=
  missing_iff check_f5980266d9bc_21 x
example : tests check_f5980266d9bc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第九条（节选）　各级人民政府及有关部门应当加强中医药文化宣传，推进中医药文化传播；
并列两项任务
-/
def check_bf5cddcf6d71_9 : Rule := ⟨"各级人民政府及有关部门", "加强中医药文化宣传", "推进中医药文化传播", []⟩
theorem rule_bf5cddcf6d71_9 (x : Record) :
    review check_bf5cddcf6d71_9 x = .missing ↔ gap check_bf5cddcf6d71_9 x :=
  missing_iff check_bf5cddcf6d71_9 x
example : tests check_bf5cddcf6d71_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十条（节选）　省人民政府应当推动中药材品种监管体系建设，建立对中药材从种植养殖、生产、流通到使用的覆盖全品种、全过程、可追溯的中药材质量监管体系；
并列两项任务
-/
def check_bf5cddcf6d71_30 : Rule := ⟨"省人民政府", "推动中药材品种监管体系建设", "建立对中药材从种植养殖、生产、流通到使用的覆盖全品种、全过程、可追溯的中药材质量监管体系", []⟩
theorem rule_bf5cddcf6d71_30 (x : Record) :
    review check_bf5cddcf6d71_30 x = .missing ↔ gap check_bf5cddcf6d71_30 x :=
  missing_iff check_bf5cddcf6d71_30 x
example : tests check_bf5cddcf6d71_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第四十四条（节选）　省人民政府卫生健康、人力资源和社会保障等部门应当建立符合中医药岗位特点的人才评价体系和激励机制，完善公立中医医疗机构薪酬制度，落实服务基层的中医医师职称晋升倾斜政策。
并列三项任务
-/
def check_bf5cddcf6d71_44 : Rule := ⟨"省人民政府卫生健康、人力资源和社会保障等部门", "建立符合中医药岗位特点的人才评价体系和激励机制", "完善公立中医医疗机构薪酬制度", ["落实服务基层的中医医师职称晋升倾斜政策"]⟩
theorem rule_bf5cddcf6d71_44 (x : Record) :
    review check_bf5cddcf6d71_44 x = .missing ↔ gap check_bf5cddcf6d71_44 x :=
  missing_iff check_bf5cddcf6d71_44 x
example : tests check_bf5cddcf6d71_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第二十五条（节选）　公共人力资源服务机构应当加快流动人员人事档案信息化建设，推进档案信息互通共享。
并列两项任务
-/
def check_9979e6132a52_25 : Rule := ⟨"公共人力资源服务机构", "加快流动人员人事档案信息化建设", "推进档案信息互通共享", []⟩
theorem rule_9979e6132a52_25 (x : Record) :
    review check_9979e6132a52_25 x = .missing ↔ gap check_9979e6132a52_25 x :=
  missing_iff check_9979e6132a52_25 x
example : tests check_9979e6132a52_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第十条（节选）　省人民政府发展和改革部门应当建立长效排查、案例归集通报等机制，开展市场准入效能评估。
并列两项任务
-/
def check_7582db11e014_10 : Rule := ⟨"省人民政府发展和改革部门", "建立长效排查、案例归集通报等机制", "开展市场准入效能评估", []⟩
theorem rule_7582db11e014_10 (x : Record) :
    review check_7582db11e014_10 x = .missing ↔ gap check_7582db11e014_10 x :=
  missing_iff check_7582db11e014_10 x
example : tests check_7582db11e014_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第九条（节选）　县级以上人民政府应当做好易地扶贫搬迁后续帮扶工作，完善安置区配套基础设施、产业园区配套设施、公共服务设施；
并列两项任务
-/
def check_29a923e2d56e_9 : Rule := ⟨"县级以上人民政府", "做好易地扶贫搬迁后续帮扶工作", "完善安置区配套基础设施、产业园区配套设施、公共服务设施", []⟩
theorem rule_29a923e2d56e_9 (x : Record) :
    review check_29a923e2d56e_9 x = .missing ↔ gap check_29a923e2d56e_9 x :=
  missing_iff check_29a923e2d56e_9 x
example : tests check_29a923e2d56e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第二十五条（节选）　省人民政府及其有关部门应当支持革命老区区域中心城市建设，推进产城融合，提升城市管理和社会治理的数字化、智能化、精准化水平；
并列三项任务
-/
def check_29a923e2d56e_25 : Rule := ⟨"省人民政府及其有关部门", "支持革命老区区域中心城市建设", "推进产城融合", ["提升城市管理和社会治理的数字化、智能化、精准化水平"]⟩
theorem rule_29a923e2d56e_25 (x : Record) :
    review check_29a923e2d56e_25 x = .missing ↔ gap check_29a923e2d56e_25 x :=
  missing_iff check_29a923e2d56e_25 x
example : tests check_29a923e2d56e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第三十三条（节选）　县级以上人民政府应当加快发展革命老区教育事业，增加学前教育、特殊教育资源供给，推动城乡义务教育一体化和优质均衡发展，推进普通高中多样化有特色发展，改善基本办学条件，强化师资力量配备；
并列六项任务
-/
def check_29a923e2d56e_33 : Rule := ⟨"县级以上人民政府", "加快发展革命老区教育事业", "增加学前教育、特殊教育资源供给", ["推动城乡义务教育一体化和优质均衡发展", "推进普通高中多样化有特色发展", "改善基本办学条件", "强化师资力量配备"]⟩
theorem rule_29a923e2d56e_33 (x : Record) :
    review check_29a923e2d56e_33 x = .missing ↔ gap check_29a923e2d56e_33 x :=
  missing_iff check_29a923e2d56e_33 x
example : tests check_29a923e2d56e_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十一条（节选）　水泥、预拌混凝土、预拌砂浆生产企业应当加强产品质量管理，建立健全产品质量控制体系，执行国家标准化管理、计量管理、质量管理等规定。
并列三项任务
-/
def check_ac211aa3058c_21 : Rule := ⟨"水泥、预拌混凝土、预拌砂浆生产企业", "加强产品质量管理", "建立健全产品质量控制体系", ["执行国家标准化管理、计量管理、质量管理等规定"]⟩
theorem rule_ac211aa3058c_21 (x : Record) :
    review check_ac211aa3058c_21 x = .missing ↔ gap check_ac211aa3058c_21 x :=
  missing_iff check_ac211aa3058c_21 x
example : tests check_ac211aa3058c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十一条（节选）　县级以上人民政府应当建立军民科技成果相互转化的工作机制，加强军民科技计划的衔接与协调，统筹军民共用重大科研基地、基础设施和技术转移平台建设，支持研究开发机构、高等院校和企业参与承担国防科技计划任务，推动国防领域和民用领域科技成果、条件、人才、信息等要素交流融合，促进军用、民用领域技术相互转移、转化。
并列六项任务
-/
def check_b856d81d772a_11 : Rule := ⟨"县级以上人民政府", "建立军民科技成果相互转化的工作机制", "加强军民科技计划的衔接与协调", ["统筹军民共用重大科研基地、基础设施和技术转移平台建设", "支持研究开发机构、高等院校和企业参与承担国防科技计划任务", "推动国防领域和民用领域科技成果、条件、人才、信息等要素交流融合", "促进军用、民用领域技术相互转移、转化"]⟩
theorem rule_b856d81d772a_11 (x : Record) :
    review check_b856d81d772a_11 x = .missing ↔ gap check_b856d81d772a_11 x :=
  missing_iff check_b856d81d772a_11 x
example : tests check_b856d81d772a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四条（节选）　茶叶产区乡镇人民政府应当加强对茶树种植、茶叶加工等活动的指导、服务，落实茶叶质量安全监督管理责任，协助上级人民政府及其有关部门做好茶叶质量安全监督管理工作。
并列三项任务
-/
def check_0bfba7b0e29b_4 : Rule := ⟨"茶叶产区乡镇人民政府", "加强对茶树种植、茶叶加工等活动的指导、服务", "落实茶叶质量安全监督管理责任", ["协助上级人民政府及其有关部门做好茶叶质量安全监督管理工作"]⟩
theorem rule_0bfba7b0e29b_4 (x : Record) :
    review check_0bfba7b0e29b_4 x = .missing ↔ gap check_0bfba7b0e29b_4 x :=
  missing_iff check_0bfba7b0e29b_4 x
example : tests check_0bfba7b0e29b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第九条（节选）　省及茶叶产区设区的市、县级人民政府应当深化与茶产业大省多层次协同协作，支持高等学校、科研机构、茶行业组织、茶叶生产经营者等与茶产业大省相关主体加强产业、科技、文化等方面交流，创新合作发展模式，推动资源互补、要素互联、产业互动、市场互通、经验互学。
并列四项任务
-/
def check_0bfba7b0e29b_9 : Rule := ⟨"省及茶叶产区设区的市、县级人民政府", "深化与茶产业大省多层次协同协作", "支持高等学校、科研机构、茶行业组织、茶叶生产经营者等与茶产业大省相关主体加强产业、科技、文化等方面交流", ["创新合作发展模式", "推动资源互补、要素互联、产业互动、市场互通、经验互学"]⟩
theorem rule_0bfba7b0e29b_9 (x : Record) :
    review check_0bfba7b0e29b_9 x = .missing ↔ gap check_0bfba7b0e29b_9 x :=
  missing_iff check_0bfba7b0e29b_9 x
example : tests check_0bfba7b0e29b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十二条（节选）　省及茶叶产区设区的市、县级人民政府农业农村、林业等部门应当加强对茶树种质资源的调查、保护和利用，推进茶树种质资源圃和区域性茶树良种繁育基地建设，支持茶树良种良法试验、示范、推广。
并列三项任务
-/
def check_0bfba7b0e29b_12 : Rule := ⟨"省及茶叶产区设区的市、县级人民政府农业农村、林业等部门", "加强对茶树种质资源的调查、保护和利用", "推进茶树种质资源圃和区域性茶树良种繁育基地建设", ["支持茶树良种良法试验、示范、推广"]⟩
theorem rule_0bfba7b0e29b_12 (x : Record) :
    review check_0bfba7b0e29b_12 x = .missing ↔ gap check_0bfba7b0e29b_12 x :=
  missing_iff check_0bfba7b0e29b_12 x
example : tests check_0bfba7b0e29b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十三条（节选）　茶叶产区设区的市、县级人民政府及其农业农村等部门应当支持茶园经营权依法流转，推动适度规模经营，推进茶园内道路、水利、电力、信息等基础设施改造提升，推动建设生态化、标准化、宜机化茶园，支持社会化服务企业、农民专业合作社开展农资供应、病虫草害防控、施肥、修剪、采摘等专业服务。
并列五项任务
-/
def check_0bfba7b0e29b_13 : Rule := ⟨"茶叶产区设区的市、县级人民政府及其农业农村等部门", "支持茶园经营权依法流转", "推动适度规模经营", ["推进茶园内道路、水利、电力、信息等基础设施改造提升", "推动建设生态化、标准化、宜机化茶园", "支持社会化服务企业、农民专业合作社开展农资供应、病虫草害防控、施肥、修剪、采摘等专业服务"]⟩
theorem rule_0bfba7b0e29b_13 (x : Record) :
    review check_0bfba7b0e29b_13 x = .missing ↔ gap check_0bfba7b0e29b_13 x :=
  missing_iff check_0bfba7b0e29b_13 x
example : tests check_0bfba7b0e29b_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十四条（节选）　茶叶产区设区的市、县级人民政府农业农村主管部门应当加强对茶树种植中农药、肥料等农业投入品使用的管理和指导，鼓励支持使用生物农药和符合标准的有机肥，推广病虫草害绿色防控和科学施肥技术，实施化肥农药减量增效措施。
并列四项任务
-/
def check_0bfba7b0e29b_14 : Rule := ⟨"茶叶产区设区的市、县级人民政府农业农村主管部门", "加强对茶树种植中农药、肥料等农业投入品使用的管理和指导", "鼓励支持使用生物农药和符合标准的有机肥", ["推广病虫草害绿色防控和科学施肥技术", "实施化肥农药减量增效措施"]⟩
theorem rule_0bfba7b0e29b_14 (x : Record) :
    review check_0bfba7b0e29b_14 x = .missing ↔ gap check_0bfba7b0e29b_14 x :=
  missing_iff check_0bfba7b0e29b_14 x
example : tests check_0bfba7b0e29b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十六条（节选）　茶叶产区设区的市、县级人民政府农业农村主管部门应当支持初制茶厂改造和加工环境整治，推进茶叶初加工设施装备更新升级，提高分等分级、产品包装等商品化处理能力。
并列三项任务
-/
def check_0bfba7b0e29b_16 : Rule := ⟨"茶叶产区设区的市、县级人民政府农业农村主管部门", "支持初制茶厂改造和加工环境整治", "推进茶叶初加工设施装备更新升级", ["提高分等分级、产品包装等商品化处理能力"]⟩
theorem rule_0bfba7b0e29b_16 (x : Record) :
    review check_0bfba7b0e29b_16 x = .missing ↔ gap check_0bfba7b0e29b_16 x :=
  missing_iff check_0bfba7b0e29b_16 x
example : tests check_0bfba7b0e29b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第四十二条（节选）　县级以上人民政府应当完善教育信息基础设施，推进数字教育资源共建共享和均衡配置；
并列两项任务
-/
def check_37bd207a107a_42 : Rule := ⟨"县级以上人民政府", "完善教育信息基础设施", "推进数字教育资源共建共享和均衡配置", []⟩
theorem rule_37bd207a107a_42 (x : Record) :
    review check_37bd207a107a_42 x = .missing ↔ gap check_37bd207a107a_42 x :=
  missing_iff check_37bd207a107a_42 x
example : tests check_37bd207a107a_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第五条（节选）　县级以上人民政府应当建立公共文化服务综合协调机制，统筹协调本行政区域内的公共文化服务工作，促进公共文化服务资源共享；
并列三项任务
-/
def check_295adec6670b_5 : Rule := ⟨"县级以上人民政府", "建立公共文化服务综合协调机制", "统筹协调本行政区域内的公共文化服务工作", ["促进公共文化服务资源共享"]⟩
theorem rule_295adec6670b_5 (x : Record) :
    review check_295adec6670b_5 x = .missing ↔ gap check_295adec6670b_5 x :=
  missing_iff check_295adec6670b_5 x
example : tests check_295adec6670b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第四十二条（节选）　县级以上人民政府及有关部门应当推广适用于老年人的中医药技术、方法和中医特色医养结合服务，支持医疗卫生机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务；
并列两项任务
-/
def check_11ce53b2c413_42 : Rule := ⟨"县级以上人民政府及有关部门", "推广适用于老年人的中医药技术、方法和中医特色医养结合服务", "支持医疗卫生机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务", []⟩
theorem rule_11ce53b2c413_42 (x : Record) :
    review check_11ce53b2c413_42 x = .missing ↔ gap check_11ce53b2c413_42 x :=
  missing_iff check_11ce53b2c413_42 x
example : tests check_11ce53b2c413_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十六条（节选）　农业、林业、渔业等有关部门应当加强保护生物物种资源，保护生物的多样性。
并列两项任务
-/
def check_41386f0ad75b_16 : Rule := ⟨"农业、林业、渔业等有关部门", "加强保护生物物种资源", "保护生物的多样性", []⟩
theorem rule_41386f0ad75b_16 (x : Record) :
    review check_41386f0ad75b_16 x = .missing ↔ gap check_41386f0ad75b_16 x :=
  missing_iff check_41386f0ad75b_16 x
example : tests check_41386f0ad75b_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第三条（节选）　乡镇人民政府应当加强对本行政区域内农产品生产经营活动的指导、监督，落实农产品质量安全管理责任。
并列两项任务
-/
def check_a962fe5dc407_3 : Rule := ⟨"乡镇人民政府", "加强对本行政区域内农产品生产经营活动的指导、监督", "落实农产品质量安全管理责任", []⟩
theorem rule_a962fe5dc407_3 (x : Record) :
    review check_a962fe5dc407_3 x = .missing ↔ gap check_a962fe5dc407_3 x :=
  missing_iff check_a962fe5dc407_3 x
example : tests check_a962fe5dc407_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十七条（节选）　农村公路建设项目的建设、设计、施工和监理单位应当明确安全和质量管理责任，落实安全和质量保证措施。
并列两项任务
-/
def check_77511b143c63_17 : Rule := ⟨"农村公路建设项目的建设、设计、施工和监理单位", "明确安全和质量管理责任", "落实安全和质量保证措施", []⟩
theorem rule_77511b143c63_17 (x : Record) :
    review check_77511b143c63_17 x = .missing ↔ gap check_77511b143c63_17 x :=
  missing_iff check_77511b143c63_17 x
example : tests check_77511b143c63_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十条（节选）　村民委员会应当教育、引导村民自觉爱路、护路，维护农村公路的路容、路貌。
并列两项任务
-/
def check_77511b143c63_20 : Rule := ⟨"村民委员会", "教育、引导村民自觉爱路、护路", "维护农村公路的路容、路貌", []⟩
theorem rule_77511b143c63_20 (x : Record) :
    review check_77511b143c63_20 x = .missing ↔ gap check_77511b143c63_20 x :=
  missing_iff check_77511b143c63_20 x
example : tests check_77511b143c63_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第十七条（节选）　用人单位必须参加工伤保险，执行省有关企业职工工伤保险的规定。
并列两项任务
-/
def check_4c8391f57392_17 : Rule := ⟨"用人单位", "参加工伤保险", "执行省有关企业职工工伤保险的规定", []⟩
theorem rule_4c8391f57392_17 (x : Record) :
    review check_4c8391f57392_17 x = .missing ↔ gap check_4c8391f57392_17 x :=
  missing_iff check_4c8391f57392_17 x
example : tests check_4c8391f57392_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第三十九条（节选）　省、设区的市人民政府司法行政部门应当建立第三方司法鉴定质量评估和诚信评估机制，评估结果定期向社会公布。
并列两项任务
-/
def check_f750bbe7913a_39 : Rule := ⟨"省、设区的市人民政府司法行政部门", "建立第三方司法鉴定质量评估和诚信评估机制", "评估结果定期向社会公布", []⟩
theorem rule_f750bbe7913a_39 (x : Record) :
    review check_f750bbe7913a_39 x = .missing ↔ gap check_f750bbe7913a_39 x :=
  missing_iff check_f750bbe7913a_39 x
example : tests check_f750bbe7913a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第三十二条（节选）　设区的市、县级人民政府交通运输行政主管部门应当定期开展安全检查，督促企业消除安全隐患。
并列两项任务
-/
def check_6a7ae0dcc4db_32 : Rule := ⟨"设区的市、县级人民政府交通运输行政主管部门", "定期开展安全检查", "督促企业消除安全隐患", []⟩
theorem rule_6a7ae0dcc4db_32 (x : Record) :
    review check_6a7ae0dcc4db_32 x = .missing ↔ gap check_6a7ae0dcc4db_32 x :=
  missing_iff check_6a7ae0dcc4db_32 x
example : tests check_6a7ae0dcc4db_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第三十四条（节选）　公安、交通运输等部门以及公共客运经营者应当加强安全乘车和安全应急知识宣传工作，普及公共客运安全应急知识；
并列两项任务
-/
def check_6a7ae0dcc4db_34 : Rule := ⟨"公安、交通运输等部门以及公共客运经营者", "加强安全乘车和安全应急知识宣传工作", "普及公共客运安全应急知识", []⟩
theorem rule_6a7ae0dcc4db_34 (x : Record) :
    review check_6a7ae0dcc4db_34 x = .missing ↔ gap check_6a7ae0dcc4db_34 x :=
  missing_iff check_6a7ae0dcc4db_34 x
example : tests check_6a7ae0dcc4db_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十条（节选）　市、县人民政府应当推进再生水设施建设，鼓励、支持和引导再生水的利用，提高再生水利用率。
并列三项任务
-/
def check_d8df6690cc69_10 : Rule := ⟨"市、县人民政府", "推进再生水设施建设", "鼓励、支持和引导再生水的利用", ["提高再生水利用率"]⟩
theorem rule_d8df6690cc69_10 (x : Record) :
    review check_d8df6690cc69_10 x = .missing ↔ gap check_d8df6690cc69_10 x :=
  missing_iff check_d8df6690cc69_10 x
example : tests check_d8df6690cc69_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十八条（节选）　市、县人民政府城镇供水行政主管部门应当建立健全水质监督制度，加强对城镇供水水质的日常监督，保障城镇供水水质安全。
并列三项任务
-/
def check_d8df6690cc69_28 : Rule := ⟨"市、县人民政府城镇供水行政主管部门", "建立健全水质监督制度", "加强对城镇供水水质的日常监督", ["保障城镇供水水质安全"]⟩
theorem rule_d8df6690cc69_28 (x : Record) :
    review check_d8df6690cc69_28 x = .missing ↔ gap check_d8df6690cc69_28 x :=
  missing_iff check_d8df6690cc69_28 x
example : tests check_d8df6690cc69_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第十条（节选）　人民检察院应当建立健全检调对接等制度，完善参与化解纠纷工作机制，做好化解纠纷工作。
并列三项任务
-/
def check_45e59abc919f_10 : Rule := ⟨"人民检察院", "建立健全检调对接等制度", "完善参与化解纠纷工作机制", ["做好化解纠纷工作"]⟩
theorem rule_45e59abc919f_10 (x : Record) :
    review check_45e59abc919f_10 x = .missing ↔ gap check_45e59abc919f_10 x :=
  missing_iff check_45e59abc919f_10 x
example : tests check_45e59abc919f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十五条（节选）　有关国家机关、群团组织和其他社会组织应当完善调解员培训机制，定期组织培训，提高其职业道德水平和业务能力，推动调解员专业化建设。
并列四项任务
-/
def check_45e59abc919f_45 : Rule := ⟨"有关国家机关、群团组织和其他社会组织", "完善调解员培训机制", "定期组织培训", ["提高其职业道德水平和业务能力", "推动调解员专业化建设"]⟩
theorem rule_45e59abc919f_45 (x : Record) :
    review check_45e59abc919f_45 x = .missing ↔ gap check_45e59abc919f_45 x :=
  missing_iff check_45e59abc919f_45 x
example : tests check_45e59abc919f_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第十四条（节选）　县级以上人民政府教育行政部门、其他学校主管部门、公安机关和学校应当加强协作，健全信息沟通、应急处置等方面的联动机制。
并列两项任务
-/
def check_1e50f183f091_14 : Rule := ⟨"县级以上人民政府教育行政部门、其他学校主管部门、公安机关和学校", "加强协作", "健全信息沟通、应急处置等方面的联动机制", []⟩
theorem rule_1e50f183f091_14 (x : Record) :
    review check_1e50f183f091_14 x = .missing ↔ gap check_1e50f183f091_14 x :=
  missing_iff check_1e50f183f091_14 x
example : tests check_1e50f183f091_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第二十二条（节选）　学校应当明确班主任、辅导员等教职工岗位安全责任，落实对学生的教育和管理责任。
并列两项任务
-/
def check_1e50f183f091_22 : Rule := ⟨"学校", "明确班主任、辅导员等教职工岗位安全责任", "落实对学生的教育和管理责任", []⟩
theorem rule_1e50f183f091_22 (x : Record) :
    review check_1e50f183f091_22 x = .missing ↔ gap check_1e50f183f091_22 x :=
  missing_iff check_1e50f183f091_22 x
example : tests check_1e50f183f091_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第七条（节选）　省、有关设区的市、县级人民政府应急管理部门应当建立长江三角洲等区域安全生产工作协作机制，协调解决区域内安全生产重大问题，构建信息互通、资源共享、联勤联动的安全管理体系，加强应急救援体系一体化建设，强化重大安全风险联合管控、应急预案衔接与协同救援处置，开展跨区域安全生产联动执法。
并列六项任务
-/
def check_685a58746ce8_7 : Rule := ⟨"省、有关设区的市、县级人民政府应急管理部门", "建立长江三角洲等区域安全生产工作协作机制", "协调解决区域内安全生产重大问题", ["构建信息互通、资源共享、联勤联动的安全管理体系", "加强应急救援体系一体化建设", "强化重大安全风险联合管控、应急预案衔接与协同救援处置", "开展跨区域安全生产联动执法"]⟩
theorem rule_685a58746ce8_7 (x : Record) :
    review check_685a58746ce8_7 x = .missing ↔ gap check_685a58746ce8_7 x :=
  missing_iff check_685a58746ce8_7 x
example : tests check_685a58746ce8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十条（节选）　各级人民政府及其有关部门、生产经营单位应当加强安全文化建设，采取多种形式开展安全生产法律、法规、规章以及安全生产知识的宣传和事故警示教育，提高全社会和从业人员的事故预防、自救互救能力，强化全民安全意识和法治意识。
并列四项任务
-/
def check_685a58746ce8_10 : Rule := ⟨"各级人民政府及其有关部门、生产经营单位", "加强安全文化建设", "采取多种形式开展安全生产法律、法规、规章以及安全生产知识的宣传和事故警示教育", ["提高全社会和从业人员的事故预防、自救互救能力", "强化全民安全意识和法治意识"]⟩
theorem rule_685a58746ce8_10 (x : Record) :
    review check_685a58746ce8_10 x = .missing ↔ gap check_685a58746ce8_10 x :=
  missing_iff check_685a58746ce8_10 x
example : tests check_685a58746ce8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第三十六条（节选）　省人民政府应当规范义务教育专项转移支付，支持和引导各级人民政府增加对义务教育的投入，扶持特殊教育发展，支持革命老区、山区、库区、行蓄洪区等贫困地区以及皖北地区教育事业发展和城镇薄弱学校发展。
并列四项任务
-/
def check_32660792da83_36 : Rule := ⟨"省人民政府", "规范义务教育专项转移支付", "支持和引导各级人民政府增加对义务教育的投入", ["扶持特殊教育发展", "支持革命老区、山区、库区、行蓄洪区等贫困地区以及皖北地区教育事业发展和城镇薄弱学校发展"]⟩
theorem rule_32660792da83_36 (x : Record) :
    review check_32660792da83_36 x = .missing ↔ gap check_32660792da83_36 x :=
  missing_iff check_32660792da83_36 x
example : tests check_32660792da83_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第十七条（节选）　县级以上人民政府应当加强乡村快递服务点、农产品保鲜仓储冷链物流体系等基础设施建设，完善乡村物流网络节点体系；
并列两项任务
-/
def check_2a24444358fe_17 : Rule := ⟨"县级以上人民政府", "加强乡村快递服务点、农产品保鲜仓储冷链物流体系等基础设施建设", "完善乡村物流网络节点体系", []⟩
theorem rule_2a24444358fe_17 (x : Record) :
    review check_2a24444358fe_17 x = .missing ↔ gap check_2a24444358fe_17 x :=
  missing_iff check_2a24444358fe_17 x
example : tests check_2a24444358fe_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第四十三条（节选）　县级以上人民政府应当加强健康乡村建设，提升乡镇卫生院医疗卫生服务能力，改善村卫生室基础设施条件，推进紧密型县域医疗卫生共同体建设，提高农村健康服务水平；
并列五项任务
-/
def check_2a24444358fe_43 : Rule := ⟨"县级以上人民政府", "加强健康乡村建设", "提升乡镇卫生院医疗卫生服务能力", ["改善村卫生室基础设施条件", "推进紧密型县域医疗卫生共同体建设", "提高农村健康服务水平"]⟩
theorem rule_2a24444358fe_43 (x : Record) :
    review check_2a24444358fe_43 x = .missing ↔ gap check_2a24444358fe_43 x :=
  missing_iff check_2a24444358fe_43 x
example : tests check_2a24444358fe_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第八条（节选）　省、设区的市人民政府应当推动与长三角地区省市建立促进农民专业合作社发展的合作机制，推进农民专业合作社优势互补与协同发展。
并列两项任务
-/
def check_df2309c455d7_8 : Rule := ⟨"省、设区的市人民政府", "推动与长三角地区省市建立促进农民专业合作社发展的合作机制", "推进农民专业合作社优势互补与协同发展", []⟩
theorem rule_df2309c455d7_8 (x : Record) :
    review check_df2309c455d7_8 x = .missing ↔ gap check_df2309c455d7_8 x :=
  missing_iff check_df2309c455d7_8 x
example : tests check_df2309c455d7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第三十二条（节选）　农业农村、商务、教育、林业、粮食和物资储备、乡村振兴等部门以及供销社等组织应当采取措施，帮助农民专业合作社与连锁超市、电商企业、食品加工企业、餐饮服务企业、高等院校和其他大型企事业单位等进行农商对接、产销衔接，拓展农产品新型流通渠道。
并列三项任务
-/
def check_df2309c455d7_32 : Rule := ⟨"农业农村、商务、教育、林业、粮食和物资储备、乡村振兴等部门以及供销社等组织", "采取措施", "帮助农民专业合作社与连锁超市、电商企业、食品加工企业、餐饮服务企业、高等院校和其他大型企事业单位等进行农商对接、产销衔接", ["拓展农产品新型流通渠道"]⟩
theorem rule_df2309c455d7_32 (x : Record) :
    review check_df2309c455d7_32 x = .missing ↔ gap check_df2309c455d7_32 x :=
  missing_iff check_df2309c455d7_32 x
example : tests check_df2309c455d7_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第十二条（节选）　人民法院、人民检察院、公安机关应当健全家庭暴力典型案例收集、整理和发布机制，开展以案释法和警示教育活动。
并列两项任务
-/
def check_d3fa09ece13e_12 : Rule := ⟨"人民法院、人民检察院、公安机关", "健全家庭暴力典型案例收集、整理和发布机制", "开展以案释法和警示教育活动", []⟩
theorem rule_d3fa09ece13e_12 (x : Record) :
    review check_d3fa09ece13e_12 x = .missing ↔ gap check_d3fa09ece13e_12 x :=
  missing_iff check_d3fa09ece13e_12 x
example : tests check_d3fa09ece13e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当采取措施，鼓励在校园、社区等场所的快递网点开展快递包装纸箱集中回收，提升复用比例；
并列三项任务
-/
def check_0f9032ecef29_45 : Rule := ⟨"县级以上人民政府及其有关部门", "采取措施", "鼓励在校园、社区等场所的快递网点开展快递包装纸箱集中回收", ["提升复用比例"]⟩
theorem rule_0f9032ecef29_45 (x : Record) :
    review check_0f9032ecef29_45 x = .missing ↔ gap check_0f9032ecef29_45 x :=
  missing_iff check_0f9032ecef29_45 x
example : tests check_0f9032ecef29_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第十八条（节选）　尾矿库运营、管理单位应当加强尾矿库的安全管理，采取防渗漏、覆膜、压土、排洪、堤坝加固、建设地下水水质监测井等措施防止污染土壤和地下水。
并列两项任务
-/
def check_f81f171ae96c_18 : Rule := ⟨"尾矿库运营、管理单位", "加强尾矿库的安全管理", "采取防渗漏、覆膜、压土、排洪、堤坝加固、建设地下水水质监测井等措施防止污染土壤和地下水", []⟩
theorem rule_f81f171ae96c_18 (x : Record) :
    review check_f81f171ae96c_18 x = .missing ↔ gap check_f81f171ae96c_18 x :=
  missing_iff check_f81f171ae96c_18 x
example : tests check_f81f171ae96c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第二十三条（节选）　省、设区的市人民政府标准化主管部门和有关部门应当加强地方标准的宣传，推进地方标准的实施，发挥地方标准在宏观调控、市场监管、生态环境保护、社会治理、公共服务等领域的促进作用。
并列三项任务
-/
def check_bf4738d333a2_23 : Rule := ⟨"省、设区的市人民政府标准化主管部门和有关部门", "加强地方标准的宣传", "推进地方标准的实施", ["发挥地方标准在宏观调控、市场监管、生态环境保护、社会治理、公共服务等领域的促进作用"]⟩
theorem rule_bf4738d333a2_23 (x : Record) :
    review check_bf4738d333a2_23 x = .missing ↔ gap check_bf4738d333a2_23 x :=
  missing_iff check_bf4738d333a2_23 x
example : tests check_bf4738d333a2_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第三十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制，制定安全风险管控措施和应急处置预案，定期组织应急演练，提高档案安全应急处置能力。
并列四项任务
-/
def check_2e0a6486a30a_32 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立健全档案安全工作机制", "制定安全风险管控措施和应急处置预案", ["定期组织应急演练", "提高档案安全应急处置能力"]⟩
theorem rule_2e0a6486a30a_32 (x : Record) :
    review check_2e0a6486a30a_32 x = .missing ↔ gap check_2e0a6486a30a_32 x :=
  missing_iff check_2e0a6486a30a_32 x
example : tests check_2e0a6486a30a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第六条（节选）　民营经济组织应当完善治理结构，建立健全风险防控、财务管理、责任追究、激励约束等管理制度，提高科学管理水平。
并列三项任务
-/
def check_3156a40e9e32_6 : Rule := ⟨"民营经济组织", "完善治理结构", "建立健全风险防控、财务管理、责任追究、激励约束等管理制度", ["提高科学管理水平"]⟩
theorem rule_3156a40e9e32_6 (x : Record) :
    review check_3156a40e9e32_6 x = .missing ↔ gap check_3156a40e9e32_6 x :=
  missing_iff check_3156a40e9e32_6 x
example : tests check_3156a40e9e32_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第二十六条（节选）　县级以上人民政府应当加强湿地保护和管理队伍建设，建立湿地保护执法协作机制；
并列两项任务
-/
def check_cfc8f1578083_26 : Rule := ⟨"县级以上人民政府", "加强湿地保护和管理队伍建设", "建立湿地保护执法协作机制", []⟩
theorem rule_cfc8f1578083_26 (x : Record) :
    review check_cfc8f1578083_26 x = .missing ↔ gap check_cfc8f1578083_26 x :=
  missing_iff check_cfc8f1578083_26 x
example : tests check_cfc8f1578083_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第二十条（节选）　电网企业应当加强电网建设、改造、安全等相关投资，提高电网安全运行能力。
并列两项任务
-/
def check_b06286f3bb1d_20 : Rule := ⟨"电网企业", "加强电网建设、改造、安全等相关投资", "提高电网安全运行能力", []⟩
theorem rule_b06286f3bb1d_20 (x : Record) :
    review check_b06286f3bb1d_20 x = .missing ↔ gap check_b06286f3bb1d_20 x :=
  missing_iff check_b06286f3bb1d_20 x
example : tests check_b06286f3bb1d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第二十八条（节选）　县级以上人民政府应当推动粮食产销跨区域合作，鼓励粮食经营者到主销区开设粮食销售窗口；
并列两项任务
-/
def check_6af9ac4b316a_28 : Rule := ⟨"县级以上人民政府", "推动粮食产销跨区域合作", "鼓励粮食经营者到主销区开设粮食销售窗口", []⟩
theorem rule_6af9ac4b316a_28 (x : Record) :
    review check_6af9ac4b316a_28 x = .missing ↔ gap check_6af9ac4b316a_28 x :=
  missing_iff check_6af9ac4b316a_28 x
example : tests check_6af9ac4b316a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第十八条（节选）　省人民政府教育、发展改革、人力资源社会保障等部门应当建立健全省级职业教育产教融合型企业认证制度，建设培育省级产教融合型企业。
并列两项任务
-/
def check_43547675e9f6_18 : Rule := ⟨"省人民政府教育、发展改革、人力资源社会保障等部门", "建立健全省级职业教育产教融合型企业认证制度", "建设培育省级产教融合型企业", []⟩
theorem rule_43547675e9f6_18 (x : Record) :
    review check_43547675e9f6_18 x = .missing ↔ gap check_43547675e9f6_18 x :=
  missing_iff check_43547675e9f6_18 x
example : tests check_43547675e9f6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三十四条（节选）　省人民政府及有关部门应当加强职业教育指导咨询机构建设，完善职业教育发展专业化咨询制度和评价机制；
并列两项任务
-/
def check_43547675e9f6_34 : Rule := ⟨"省人民政府及有关部门", "加强职业教育指导咨询机构建设", "完善职业教育发展专业化咨询制度和评价机制", []⟩
theorem rule_43547675e9f6_34 (x : Record) :
    review check_43547675e9f6_34 x = .missing ↔ gap check_43547675e9f6_34 x :=
  missing_iff check_43547675e9f6_34 x
example : tests check_43547675e9f6_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第十二条（节选）　企业应当建立健全职工的技术培训、继续教育制度，加大对职工教育经费的投入，提高职工素质。
并列三项任务
-/
def check_0eb8de38e23c_12 : Rule := ⟨"企业", "建立健全职工的技术培训、继续教育制度", "加大对职工教育经费的投入", ["提高职工素质"]⟩
theorem rule_0eb8de38e23c_12 (x : Record) :
    review check_0eb8de38e23c_12 x = .missing ↔ gap check_0eb8de38e23c_12 x :=
  missing_iff check_0eb8de38e23c_12 x
example : tests check_0eb8de38e23c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第五条（节选）　省人民政府发展改革、住房城乡建设、交通运输、水行政部门以及通信等部门应当推进工程建设领域社会信用体系建设，建立信用评价机制，推进信用信息应用。
并列三项任务
-/
def check_7e4076edc1b0_5 : Rule := ⟨"省人民政府发展改革、住房城乡建设、交通运输、水行政部门以及通信等部门", "推进工程建设领域社会信用体系建设", "建立信用评价机制", ["推进信用信息应用"]⟩
theorem rule_7e4076edc1b0_5 (x : Record) :
    review check_7e4076edc1b0_5 x = .missing ↔ gap check_7e4076edc1b0_5 x :=
  missing_iff check_7e4076edc1b0_5 x
example : tests check_7e4076edc1b0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十八条（节选）　相关部门应当加强线上线下业务安全管理，采取相应的技术措施和其他必要措施，加强风险监测，建立突发事件应急处置机制，做好社会保障卡居民服务一卡通相关数据安全和网络安全工作；
并列五项任务
-/
def check_8762c8b02065_18 : Rule := ⟨"相关部门", "加强线上线下业务安全管理", "采取相应的技术措施和其他必要措施", ["加强风险监测", "建立突发事件应急处置机制", "做好社会保障卡居民服务一卡通相关数据安全和网络安全工作"]⟩
theorem rule_8762c8b02065_18 (x : Record) :
    review check_8762c8b02065_18 x = .missing ↔ gap check_8762c8b02065_18 x :=
  missing_iff check_8762c8b02065_18 x
example : tests check_8762c8b02065_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第三十九条（节选）　文化经营行业协会应当加强行业自律，倡导诚信、守法经营，依法维护文化经营者和消费者的合法权益。
并列三项任务
-/
def check_fe34fe33036a_39 : Rule := ⟨"文化经营行业协会", "加强行业自律", "倡导诚信、守法经营", ["依法维护文化经营者和消费者的合法权益"]⟩
theorem rule_fe34fe33036a_39 (x : Record) :
    review check_fe34fe33036a_39 x = .missing ↔ gap check_fe34fe33036a_39 x :=
  missing_iff check_fe34fe33036a_39 x
example : tests check_fe34fe33036a_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十三条（节选）　旅游经营者应当制定旅游者安全保护制度，配备必要的安全设备设施和人员；
并列两项任务
-/
def check_950f5ebbbdd9_53 : Rule := ⟨"旅游经营者", "制定旅游者安全保护制度", "配备必要的安全设备设施和人员", []⟩
theorem rule_950f5ebbbdd9_53 (x : Record) :
    review check_950f5ebbbdd9_53 x = .missing ↔ gap check_950f5ebbbdd9_53 x :=
  missing_iff check_950f5ebbbdd9_53 x
example : tests check_950f5ebbbdd9_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第七条（节选）　省人民政府有关部门和设区的市、县（市）人民政府应当鼓励和支持共建共享公众移动通信基站，推广应用新技术、新业务，提高无线电频谱资源和基站的利用率，促进资源共享和优化配置。
并列四项任务
-/
def check_679c8df46a00_7 : Rule := ⟨"省人民政府有关部门和设区的市、县（市）人民政府", "鼓励和支持共建共享公众移动通信基站", "推广应用新技术、新业务", ["提高无线电频谱资源和基站的利用率", "促进资源共享和优化配置"]⟩
theorem rule_679c8df46a00_7 (x : Record) :
    review check_679c8df46a00_7 x = .missing ↔ gap check_679c8df46a00_7 x :=
  missing_iff check_679c8df46a00_7 x
example : tests check_679c8df46a00_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第六条（节选）　县级以上人民政府应当加大水文基础设施建设的投入，建立健全稳定的投入机制；
并列两项任务
-/
def check_bca1ff00ceb9_6 : Rule := ⟨"县级以上人民政府", "加大水文基础设施建设的投入", "建立健全稳定的投入机制", []⟩
theorem rule_bca1ff00ceb9_6 (x : Record) :
    review check_bca1ff00ceb9_6 x = .missing ↔ gap check_bca1ff00ceb9_6 x :=
  missing_iff check_bca1ff00ceb9_6 x
example : tests check_bca1ff00ceb9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第五条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，做好权利告知、申请转交、案件办理等方面的衔接工作，保障法律援助工作正常开展。
并列三项任务
-/
def check_fedb2f4f837a_5 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "建立健全沟通协调机制", "做好权利告知、申请转交、案件办理等方面的衔接工作", ["保障法律援助工作正常开展"]⟩
theorem rule_fedb2f4f837a_5 (x : Record) :
    review check_fedb2f4f837a_5 x = .missing ↔ gap check_fedb2f4f837a_5 x :=
  missing_iff check_fedb2f4f837a_5 x
example : tests check_fedb2f4f837a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十九条（节选）　应急管理部门、消防救援机构应当加强消防法律、法规的宣传，督促、指导、协助有关单位开展消防宣传教育工作，开展消防演练，帮助公民掌握防火、灭火和逃生自救常识。
并列四项任务
-/
def check_797aea3f5e44_29 : Rule := ⟨"应急管理部门、消防救援机构", "加强消防法律、法规的宣传", "督促、指导、协助有关单位开展消防宣传教育工作", ["开展消防演练", "帮助公民掌握防火、灭火和逃生自救常识"]⟩
theorem rule_797aea3f5e44_29 (x : Record) :
    review check_797aea3f5e44_29 x = .missing ↔ gap check_797aea3f5e44_29 x :=
  missing_iff check_797aea3f5e44_29 x
example : tests check_797aea3f5e44_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第三十九条（节选）　沿湖村（居）民委员会应当协助当地人民政府及有关部门开展湖泊保护工作，督促、引导村（居）民参与湖泊保护活动。
并列两项任务
-/
def check_859254ef0180_39 : Rule := ⟨"沿湖村（居）民委员会", "协助当地人民政府及有关部门开展湖泊保护工作", "督促、引导村（居）民参与湖泊保护活动", []⟩
theorem rule_859254ef0180_39 (x : Record) :
    review check_859254ef0180_39 x = .missing ↔ gap check_859254ef0180_39 x :=
  missing_iff check_859254ef0180_39 x
example : tests check_859254ef0180_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十一条（节选）　学校、托幼机构应当开展爱国卫生教育，普及卫生科学知识，提高未成年人的卫生意识和自我保健能力。
并列三项任务
-/
def check_e5f7a5454c9e_41 : Rule := ⟨"学校、托幼机构", "开展爱国卫生教育", "普及卫生科学知识", ["提高未成年人的卫生意识和自我保健能力"]⟩
theorem rule_e5f7a5454c9e_41 (x : Record) :
    review check_e5f7a5454c9e_41 x = .missing ↔ gap check_e5f7a5454c9e_41 x :=
  missing_iff check_e5f7a5454c9e_41 x
example : tests check_e5f7a5454c9e_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七十八条（节选）　县级以上人民政府有关部门、街道办事处（乡镇人民政府）和居（村）民委员会以及人民调解委员会应当建立物业服务纠纷多元化解机制，加强物业服务纠纷调处工作。
并列两项任务
-/
def check_4e5abe519af4_78 : Rule := ⟨"县级以上人民政府有关部门、街道办事处（乡镇人民政府）和居（村）民委员会以及人民调解委员会", "建立物业服务纠纷多元化解机制", "加强物业服务纠纷调处工作", []⟩
theorem rule_4e5abe519af4_78 (x : Record) :
    review check_4e5abe519af4_78 x = .missing ↔ gap check_4e5abe519af4_78 x :=
  missing_iff check_4e5abe519af4_78 x
example : tests check_4e5abe519af4_78 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第六条（节选）　行业协会应当加强行业自律，配合公安机关实施行业治安管理，指导和督促相关经营者及其从业人员依法履行治安义务。
并列三项任务
-/
def check_87282fd196db_6 : Rule := ⟨"行业协会", "加强行业自律", "配合公安机关实施行业治安管理", ["指导和督促相关经营者及其从业人员依法履行治安义务"]⟩
theorem rule_87282fd196db_6 (x : Record) :
    review check_87282fd196db_6 x = .missing ↔ gap check_87282fd196db_6 x :=
  missing_iff check_87282fd196db_6 x
example : tests check_87282fd196db_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十五条（节选）　电子商务、寄递、外卖等企业应当实行包装物的减量化和再利用，鼓励使用可降解、可重复利用的环保包装。
并列两项任务
-/
def check_10eb88f5813f_15 : Rule := ⟨"电子商务、寄递、外卖等企业", "实行包装物的减量化和再利用", "鼓励使用可降解、可重复利用的环保包装", []⟩
theorem rule_10eb88f5813f_15 (x : Record) :
    review check_10eb88f5813f_15 x = .missing ↔ gap check_10eb88f5813f_15 x :=
  missing_iff check_10eb88f5813f_15 x
example : tests check_10eb88f5813f_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第六条（节选）　电力企业和其他电力设施所有人、管理人应当依法履行电力设施和电能保护的义务，接受政府有关部门和社会的监督。
并列两项任务
-/
def check_d623e5a040e0_6 : Rule := ⟨"电力企业和其他电力设施所有人、管理人", "依法履行电力设施和电能保护的义务", "接受政府有关部门和社会的监督", []⟩
theorem rule_d623e5a040e0_6 (x : Record) :
    review check_d623e5a040e0_6 x = .missing ↔ gap check_d623e5a040e0_6 x :=
  missing_iff check_d623e5a040e0_6 x
example : tests check_d623e5a040e0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十三条（节选）　知识产权管理部门应当建立健全知识产权违法案件的调查处理、快速协查等机制，加强对侵权假冒行为多发的重点领域和区域的监督检查；
并列两项任务
-/
def check_ba9d82092c0d_23 : Rule := ⟨"知识产权管理部门", "建立健全知识产权违法案件的调查处理、快速协查等机制", "加强对侵权假冒行为多发的重点领域和区域的监督检查", []⟩
theorem rule_ba9d82092c0d_23 (x : Record) :
    review check_ba9d82092c0d_23 x = .missing ↔ gap check_ba9d82092c0d_23 x :=
  missing_iff check_ba9d82092c0d_23 x
example : tests check_ba9d82092c0d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第三十五条（节选）　县级以上人民政府应当采取措施，支持知识产权代理、检验检测、鉴定、运营、评估、咨询、培训、信息利用等知识产权服务机构发展；
并列两项任务
-/
def check_ba9d82092c0d_35 : Rule := ⟨"县级以上人民政府", "采取措施", "支持知识产权代理、检验检测、鉴定、运营、评估、咨询、培训、信息利用等知识产权服务机构发展", []⟩
theorem rule_ba9d82092c0d_35 (x : Record) :
    review check_ba9d82092c0d_35 x = .missing ↔ gap check_ba9d82092c0d_35 x :=
  missing_iff check_ba9d82092c0d_35 x
example : tests check_ba9d82092c0d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第十一条（节选）　各级人民政府以及教育、农业、人力资源和社会保障等行政部门和有关组织应当采取措施，做好重点人群的科普工作，提升公民的整体科学素质。
并列三项任务
-/
def check_253f3f6f4997_11 : Rule := ⟨"各级人民政府以及教育、农业、人力资源和社会保障等行政部门和有关组织", "采取措施", "做好重点人群的科普工作", ["提升公民的整体科学素质"]⟩
theorem rule_253f3f6f4997_11 (x : Record) :
    review check_253f3f6f4997_11 x = .missing ↔ gap check_253f3f6f4997_11 x :=
  missing_iff check_253f3f6f4997_11 x
example : tests check_253f3f6f4997_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十六条（节选）　有关国家机关应当加强对科普产品的知识产权保护，维护科普产品创作者和生产者的合法权益。
并列两项任务
-/
def check_253f3f6f4997_36 : Rule := ⟨"有关国家机关", "加强对科普产品的知识产权保护", "维护科普产品创作者和生产者的合法权益", []⟩
theorem rule_253f3f6f4997_36 (x : Record) :
    review check_253f3f6f4997_36 x = .missing ↔ gap check_253f3f6f4997_36 x :=
  missing_iff check_253f3f6f4997_36 x
example : tests check_253f3f6f4997_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第十二条（节选）　通信管理部门应当组织、协调电信运营企业，优先保障应对突发事件通信系统畅通；
并列两项任务
-/
def check_afac3910cb48_12 : Rule := ⟨"通信管理部门", "组织、协调电信运营企业", "优先保障应对突发事件通信系统畅通", []⟩
theorem rule_afac3910cb48_12 (x : Record) :
    review check_afac3910cb48_12 x = .missing ↔ gap check_afac3910cb48_12 x :=
  missing_iff check_afac3910cb48_12 x
example : tests check_afac3910cb48_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第十三条（节选）　公共场所和人员密集场所的经营、管理单位应当设置应急疏散通道，配备必要的救生、避险设备，并设置明显标识。
并列三项任务
-/
def check_afac3910cb48_13 : Rule := ⟨"公共场所和人员密集场所的经营、管理单位", "设置应急疏散通道", "配备必要的救生、避险设备", ["并设置明显标识"]⟩
theorem rule_afac3910cb48_13 (x : Record) :
    review check_afac3910cb48_13 x = .missing ↔ gap check_afac3910cb48_13 x :=
  missing_iff check_afac3910cb48_13 x
example : tests check_afac3910cb48_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第七条（节选）　工会、共青团、妇联等群团组织应当发挥各自优势，组织开展红色资源保护和传承相关工作。
并列两项任务
-/
def check_e62c607305a7_7 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自优势", "组织开展红色资源保护和传承相关工作", []⟩
theorem rule_e62c607305a7_7 (x : Record) :
    review check_e62c607305a7_7 x = .missing ↔ gap check_e62c607305a7_7 x :=
  missing_iff check_e62c607305a7_7 x
example : tests check_e62c607305a7_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十四条（节选）　节能服务机构应当提高服务质量，保障提供的信息真实准确。
并列两项任务
-/
def check_2b082d3eb167_14 : Rule := ⟨"节能服务机构", "提高服务质量", "保障提供的信息真实准确", []⟩
theorem rule_2b082d3eb167_14 (x : Record) :
    review check_2b082d3eb167_14 x = .missing ↔ gap check_2b082d3eb167_14 x :=
  missing_iff check_2b082d3eb167_14 x
example : tests check_2b082d3eb167_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十三条（节选）　省人民政府、血防区各级人民政府应当组织开展血防宣传教育，提高公民的血防意识和政府工作人员的责任意识。
并列两项任务
-/
def check_8719fa7cbd7e_13 : Rule := ⟨"省人民政府、血防区各级人民政府", "组织开展血防宣传教育", "提高公民的血防意识和政府工作人员的责任意识", []⟩
theorem rule_8719fa7cbd7e_13 (x : Record) :
    review check_8719fa7cbd7e_13 x = .missing ↔ gap check_8719fa7cbd7e_13 x :=
  missing_iff check_8719fa7cbd7e_13 x
example : tests check_8719fa7cbd7e_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第十条（节选）　各级政府应当加强预算编制的管理，完善预算编制方法，编制全口径预算；
并列三项任务
-/
def check_76ddd516d4d6_10 : Rule := ⟨"各级政府", "加强预算编制的管理", "完善预算编制方法", ["编制全口径预算"]⟩
theorem rule_76ddd516d4d6_10 (x : Record) :
    review check_76ddd516d4d6_10 x = .missing ↔ gap check_76ddd516d4d6_10 x :=
  missing_iff check_76ddd516d4d6_10 x
example : tests check_76ddd516d4d6_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当鼓励、支持构建数字化、智能化产品质量管控模式，实施重点产品质量比对分析；
并列两项任务
-/
def check_9caecd392556_24 : Rule := ⟨"县级以上人民政府及其有关部门", "鼓励、支持构建数字化、智能化产品质量管控模式", "实施重点产品质量比对分析", []⟩
theorem rule_9caecd392556_24 (x : Record) :
    review check_9caecd392556_24 x = .missing ↔ gap check_9caecd392556_24 x :=
  missing_iff check_9caecd392556_24 x
example : tests check_9caecd392556_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第七条（节选）　省人民政府交通运输主管部门应当推进建立长三角地区联合执法机制，推动道路运输管理信息互联共享。
并列两项任务
-/
def check_36842c2a0965_7 : Rule := ⟨"省人民政府交通运输主管部门", "推进建立长三角地区联合执法机制", "推动道路运输管理信息互联共享", []⟩
theorem rule_36842c2a0965_7 (x : Record) :
    review check_36842c2a0965_7 x = .missing ↔ gap check_36842c2a0965_7 x :=
  missing_iff check_36842c2a0965_7 x
example : tests check_36842c2a0965_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第三十七条（节选）　邮政企业、快递企业应当建立运单实物及电子数据档案管理制度，采取技术措施保护用户信息安全。
并列两项任务
-/
def check_38ca8aab94c8_37 : Rule := ⟨"邮政企业、快递企业", "建立运单实物及电子数据档案管理制度", "采取技术措施保护用户信息安全", []⟩
theorem rule_38ca8aab94c8_37 (x : Record) :
    review check_38ca8aab94c8_37 x = .missing ↔ gap check_38ca8aab94c8_37 x :=
  missing_iff check_38ca8aab94c8_37 x
example : tests check_38ca8aab94c8_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十一条（节选）　海事管理机构应当配合地方人民政府制定船舶污染事故应急预案，开展应急处置工作。
并列两项任务
-/
def check_a0207cd7bf41_41 : Rule := ⟨"海事管理机构", "配合地方人民政府制定船舶污染事故应急预案", "开展应急处置工作", []⟩
theorem rule_a0207cd7bf41_41 (x : Record) :
    review check_a0207cd7bf41_41 x = .missing ↔ gap check_a0207cd7bf41_41 x :=
  missing_iff check_a0207cd7bf41_41 x
example : tests check_a0207cd7bf41_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第十条（节选）　乡镇人民政府应当督促和指导分散式饮用水水源所在地村民委员会制订水源保护公约，明确保护范围，落实保护措施。
并列三项任务
-/
def check_18b619e11c8a_10 : Rule := ⟨"乡镇人民政府", "督促和指导分散式饮用水水源所在地村民委员会制订水源保护公约", "明确保护范围", ["落实保护措施"]⟩
theorem rule_18b619e11c8a_10 (x : Record) :
    review check_18b619e11c8a_10 x = .missing ↔ gap check_18b619e11c8a_10 x :=
  missing_iff check_18b619e11c8a_10 x
example : tests check_18b619e11c8a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二十一条（节选）　设区的市、县级人民政府应当采取治污、截污、控污等综合措施，加强对南淝河、十五里河、派河、双桥河河道治理在内的全流域综合治理；
并列两项任务
-/
def check_f2a9deaf6849_21 : Rule := ⟨"设区的市、县级人民政府", "采取治污、截污、控污等综合措施", "加强对南淝河、十五里河、派河、双桥河河道治理在内的全流域综合治理", []⟩
theorem rule_f2a9deaf6849_21 (x : Record) :
    review check_f2a9deaf6849_21 x = .missing ↔ gap check_f2a9deaf6849_21 x :=
  missing_iff check_f2a9deaf6849_21 x
example : tests check_f2a9deaf6849_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二十八条（节选）　设区的市、县级人民政府应当组织排查、整治入河入湖排污口以及不达标水体，制定、实施不达标水体限期达标规划。
并列两项任务
-/
def check_f2a9deaf6849_28 : Rule := ⟨"设区的市、县级人民政府", "组织排查、整治入河入湖排污口以及不达标水体", "制定、实施不达标水体限期达标规划", []⟩
theorem rule_f2a9deaf6849_28 (x : Record) :
    review check_f2a9deaf6849_28 x = .missing ↔ gap check_f2a9deaf6849_28 x :=
  missing_iff check_f2a9deaf6849_28 x
example : tests check_f2a9deaf6849_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
