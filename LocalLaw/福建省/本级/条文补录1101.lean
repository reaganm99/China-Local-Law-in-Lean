import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十五条（节选）　实验区管委会和省人民政府相关行政管理部门应当配合国家有关部门推进支持国际旅游岛建设相关政策的落实，推动实施口岸过境免签、境外旅游团入境免签等更加便捷的出入境措施，提升旅游业开放水平。
并列三项任务
-/
def check_f566009be44a_25 : Rule := ⟨"实验区管委会和省人民政府相关行政管理部门", "配合国家有关部门推进支持国际旅游岛建设相关政策的落实", "推动实施口岸过境免签、境外旅游团入境免签等更加便捷的出入境措施", ["提升旅游业开放水平"]⟩
theorem rule_f566009be44a_25 (x : Record) :
    review check_f566009be44a_25 x = .missing ↔ gap check_f566009be44a_25 x :=
  missing_iff check_f566009be44a_25 x
example : tests check_f566009be44a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十八条（节选）　实验区管委会和省人民政府相关行政管理部门应当配合国家监管部门总结试点经验，协调有关政策的落实。
并列两项任务
-/
def check_f566009be44a_28 : Rule := ⟨"实验区管委会和省人民政府相关行政管理部门", "配合国家监管部门总结试点经验", "协调有关政策的落实", []⟩
theorem rule_f566009be44a_28 (x : Record) :
    review check_f566009be44a_28 x = .missing ↔ gap check_f566009be44a_28 x :=
  missing_iff check_f566009be44a_28 x
example : tests check_f566009be44a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第十九条（节选）　管理专利工作的部门应当加强对企业、高等院校、科研机构等单位专利工作的指导，协助其建立、健全专利管理制度；
并列两项任务
-/
def check_cb3d125c8f0f_19 : Rule := ⟨"管理专利工作的部门", "加强对企业、高等院校、科研机构等单位专利工作的指导", "协助其建立、健全专利管理制度", []⟩
theorem rule_cb3d125c8f0f_19 (x : Record) :
    review check_cb3d125c8f0f_19 x = .missing ↔ gap check_cb3d125c8f0f_19 x :=
  missing_iff check_cb3d125c8f0f_19 x
example : tests check_cb3d125c8f0f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十四条（节选）　寄宿制学校应当建立健全安全管理、生活管理、食堂管理、卫生管理等制度，保障寄宿学生的人身安全和身心健康。
并列两项任务
-/
def check_6d460a97e7f6_24 : Rule := ⟨"寄宿制学校", "建立健全安全管理、生活管理、食堂管理、卫生管理等制度", "保障寄宿学生的人身安全和身心健康", []⟩
theorem rule_6d460a97e7f6_24 (x : Record) :
    review check_6d460a97e7f6_24 x = .missing ↔ gap check_6d460a97e7f6_24 x :=
  missing_iff check_6d460a97e7f6_24 x
example : tests check_6d460a97e7f6_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第五十四条（节选）　省人民政府应当完善贫困地区义务教育经费保障机制，加大对革命老区、原中央苏区县、少数民族地区和经济欠发达地区义务教育的财政转移支付力度；
并列两项任务
-/
def check_6d460a97e7f6_54 : Rule := ⟨"省人民政府", "完善贫困地区义务教育经费保障机制", "加大对革命老区、原中央苏区县、少数民族地区和经济欠发达地区义务教育的财政转移支付力度", []⟩
theorem rule_6d460a97e7f6_54 (x : Record) :
    review check_6d460a97e7f6_54 x = .missing ↔ gap check_6d460a97e7f6_54 x :=
  missing_iff check_6d460a97e7f6_54 x
example : tests check_6d460a97e7f6_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第十六条（节选）　县级以上地方人民政府应当建立健全以创新能力、质量、实效、贡献为导向的人才评价体系，支持在人才评定、岗位评聘等方面赋予用人单位更大自主权，加强人才创新创业激励和保障；
并列三项任务
-/
def check_863a85107256_16 : Rule := ⟨"县级以上地方人民政府", "建立健全以创新能力、质量、实效、贡献为导向的人才评价体系", "支持在人才评定、岗位评聘等方面赋予用人单位更大自主权", ["加强人才创新创业激励和保障"]⟩
theorem rule_863a85107256_16 (x : Record) :
    review check_863a85107256_16 x = .missing ↔ gap check_863a85107256_16 x :=
  missing_iff check_863a85107256_16 x
example : tests check_863a85107256_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第四十二条（节选）　县级以上地方人民政府应当建立健全公共就业和人才服务体系，提供一站式基本公共服务；
并列两项任务
-/
def check_863a85107256_42 : Rule := ⟨"县级以上地方人民政府", "建立健全公共就业和人才服务体系", "提供一站式基本公共服务", []⟩
theorem rule_863a85107256_42 (x : Record) :
    review check_863a85107256_42 x = .missing ↔ gap check_863a85107256_42 x :=
  missing_iff check_863a85107256_42 x
example : tests check_863a85107256_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第六条（节选）　气象主管机构等有关部门应当加强信息网络、大数据、人工智能等新技术的应用，组织开展人工影响天气在防灾减灾、应对气候变化、生态系统保护与修复、农业生产安全保障和云水资源开发利用等方面的研究，发展安全高效的人工影响天气作业技术和高性能作业系统、装备，提高人工影响天气作业水平和效益。
并列四项任务
-/
def check_a6343aa00a7a_6 : Rule := ⟨"气象主管机构等有关部门", "加强信息网络、大数据、人工智能等新技术的应用", "组织开展人工影响天气在防灾减灾、应对气候变化、生态系统保护与修复、农业生产安全保障和云水资源开发利用等方面的研究", ["发展安全高效的人工影响天气作业技术和高性能作业系统、装备", "提高人工影响天气作业水平和效益"]⟩
theorem rule_a6343aa00a7a_6 (x : Record) :
    review check_a6343aa00a7a_6 x = .missing ↔ gap check_a6343aa00a7a_6 x :=
  missing_iff check_a6343aa00a7a_6 x
example : tests check_a6343aa00a7a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十二条（节选）　省、设区的市人民政府有关部门应当细化、量化行政裁量标准，规范行政裁量权适用的范围、种类和幅度。
并列两项任务
-/
def check_4cd3ec951b68_52 : Rule := ⟨"省、设区的市人民政府有关部门", "细化、量化行政裁量标准", "规范行政裁量权适用的范围、种类和幅度", []⟩
theorem rule_4cd3ec951b68_52 (x : Record) :
    review check_4cd3ec951b68_52 x = .missing ↔ gap check_4cd3ec951b68_52 x :=
  missing_iff check_4cd3ec951b68_52 x
example : tests check_4cd3ec951b68_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十八条（节选）　县级以上地方人民政府及其有关部门与人民法院应当健全执行联动机制，完善网络执行查控系统，拓宽系统覆盖范围，提升系统智能化水平，提高财产查控效率；
并列五项任务
-/
def check_4cd3ec951b68_58 : Rule := ⟨"县级以上地方人民政府及其有关部门与人民法院", "健全执行联动机制", "完善网络执行查控系统", ["拓宽系统覆盖范围", "提升系统智能化水平", "提高财产查控效率"]⟩
theorem rule_4cd3ec951b68_58 (x : Record) :
    review check_4cd3ec951b68_58 x = .missing ↔ gap check_4cd3ec951b68_58 x :=
  missing_iff check_4cd3ec951b68_58 x
example : tests check_4cd3ec951b68_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第六条（节选）　行业协会、商会等经营者组织应当开展对经营者的公平竞争政策宣传、指导、培训等，引导、规范经营者依法竞争，维护市场公平竞争秩序。
并列三项任务
-/
def check_189e56389d61_6 : Rule := ⟨"行业协会、商会等经营者组织", "开展对经营者的公平竞争政策宣传、指导、培训等", "引导、规范经营者依法竞争", ["维护市场公平竞争秩序"]⟩
theorem rule_189e56389d61_6 (x : Record) :
    review check_189e56389d61_6 x = .missing ↔ gap check_189e56389d61_6 x :=
  missing_iff check_189e56389d61_6 x
example : tests check_189e56389d61_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十三条（节选）　散装水泥管理机构应当加强对散装水泥、预拌混凝土和预拌砂浆生产、使用的指导、服务，做好发展散装水泥、预拌混凝土和预拌砂浆的宣传、信息交流、业务培训；
并列两项任务
-/
def check_c40d9fef15ef_13 : Rule := ⟨"散装水泥管理机构", "加强对散装水泥、预拌混凝土和预拌砂浆生产、使用的指导、服务", "做好发展散装水泥、预拌混凝土和预拌砂浆的宣传、信息交流、业务培训", []⟩
theorem rule_c40d9fef15ef_13 (x : Record) :
    review check_c40d9fef15ef_13 x = .missing ↔ gap check_c40d9fef15ef_13 x :=
  missing_iff check_c40d9fef15ef_13 x
example : tests check_c40d9fef15ef_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第十九条（节选）　物流企业应当开展节能减排，发展绿色物流。
并列两项任务
-/
def check_63bd457f2811_19 : Rule := ⟨"物流企业", "开展节能减排", "发展绿色物流", []⟩
theorem rule_63bd457f2811_19 (x : Record) :
    review check_63bd457f2811_19 x = .missing ↔ gap check_63bd457f2811_19 x :=
  missing_iff check_63bd457f2811_19 x
example : tests check_63bd457f2811_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第五条（节选）　省人民政府和茶叶主产区市、县（区）人民政府应当安排茶产业发展专项资金，重点支持茶树种质资源保护、新品种选育与推广、生态茶园基地和茶叶标准化示范区建设、茶叶质量检测、茶叶品牌创建等，促进茶产业健康可持续发展。
并列三项任务
-/
def check_f3dcf22360fa_5 : Rule := ⟨"省人民政府和茶叶主产区市、县（区）人民政府", "安排茶产业发展专项资金", "重点支持茶树种质资源保护、新品种选育与推广、生态茶园基地和茶叶标准化示范区建设、茶叶质量检测、茶叶品牌创建等", ["促进茶产业健康可持续发展"]⟩
theorem rule_f3dcf22360fa_5 (x : Record) :
    review check_f3dcf22360fa_5 x = .missing ↔ gap check_f3dcf22360fa_5 x :=
  missing_iff check_f3dcf22360fa_5 x
example : tests check_f3dcf22360fa_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第九条（节选）　省、设区的市人民政府发展和改革、教育、人力资源和社会保障等行政部门应当加强产业转型升级的技术技能人才需求预测，引导闽台职业教育合作的专业设置、办学规模，规范办学标准，提高人才培养质量，促进就业创业。
并列五项任务
-/
def check_52a10519b3e4_9 : Rule := ⟨"省、设区的市人民政府发展和改革、教育、人力资源和社会保障等行政部门", "加强产业转型升级的技术技能人才需求预测", "引导闽台职业教育合作的专业设置、办学规模", ["规范办学标准", "提高人才培养质量", "促进就业创业"]⟩
theorem rule_52a10519b3e4_9 (x : Record) :
    review check_52a10519b3e4_9 x = .missing ↔ gap check_52a10519b3e4_9 x :=
  missing_iff check_52a10519b3e4_9 x
example : tests check_52a10519b3e4_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第十二条（节选）　县级以上地方人民政府应当加大对革命老区教育专项资金倾斜力度，优化教育资源配置，推进革命老区教育信息化、现代化；
并列三项任务
-/
def check_c2f246ebaae2_12 : Rule := ⟨"县级以上地方人民政府", "加大对革命老区教育专项资金倾斜力度", "优化教育资源配置", ["推进革命老区教育信息化、现代化"]⟩
theorem rule_c2f246ebaae2_12 (x : Record) :
    review check_c2f246ebaae2_12 x = .missing ↔ gap check_c2f246ebaae2_12 x :=
  missing_iff check_c2f246ebaae2_12 x
example : tests check_c2f246ebaae2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十四条（节选）　国家机关、企业事业单位和其他组织应当制定本单位人员全民健身活动计划，实行工间健身制度，组织开展形式多样的业余健身活动；
并列三项任务
-/
def check_5c63d7728e3c_14 : Rule := ⟨"国家机关、企业事业单位和其他组织", "制定本单位人员全民健身活动计划", "实行工间健身制度", ["组织开展形式多样的业余健身活动"]⟩
theorem rule_5c63d7728e3c_14 (x : Record) :
    review check_5c63d7728e3c_14 x = .missing ↔ gap check_5c63d7728e3c_14 x :=
  missing_iff check_5c63d7728e3c_14 x
example : tests check_5c63d7728e3c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第八条（节选）　县级以上地方人民政府以及有关部门应当采取措施，支持农产品质量安全科学技术研究，推广先进、适用、安全的农产品生产技术和科学的质量安全管理方式，扶持农产品规模化、标准化生产，鼓励、引导农产品生产者申请使用绿色食品、有机农产品、农产品地理标志、全国名特优新农产品等农产品质量安全标志，支持培育绿色优质农产品品牌。
并列六项任务
-/
def check_7638779670e2_8 : Rule := ⟨"县级以上地方人民政府以及有关部门", "采取措施", "支持农产品质量安全科学技术研究", ["推广先进、适用、安全的农产品生产技术和科学的质量安全管理方式", "扶持农产品规模化、标准化生产", "鼓励、引导农产品生产者申请使用绿色食品、有机农产品、农产品地理标志、全国名特优新农产品等农产品质量安全标志", "支持培育绿色优质农产品品牌"]⟩
theorem rule_7638779670e2_8 (x : Record) :
    review check_7638779670e2_8 x = .missing ↔ gap check_7638779670e2_8 x :=
  missing_iff check_7638779670e2_8 x
example : tests check_7638779670e2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第十九条（节选）　省人民政府农业农村主管部门应当建立并推广应用农药、兽药等农业投入品信息监管平台，引导农业投入品的生产者、经营者在农业投入品信息监管平台登记，推动农业投入品的经营者建立电子销售台账。
并列三项任务
-/
def check_7638779670e2_19 : Rule := ⟨"省人民政府农业农村主管部门", "建立并推广应用农药、兽药等农业投入品信息监管平台", "引导农业投入品的生产者、经营者在农业投入品信息监管平台登记", ["推动农业投入品的经营者建立电子销售台账"]⟩
theorem rule_7638779670e2_19 (x : Record) :
    review check_7638779670e2_19 x = .missing ↔ gap check_7638779670e2_19 x :=
  missing_iff check_7638779670e2_19 x
example : tests check_7638779670e2_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三十七条（节选）　省人民政府农业农村、海洋与渔业等主管部门应当加强对考核合格的农产品质量安全检测机构的监督管理，组织开展监督检查、能力验证和复查比对。
并列两项任务
-/
def check_7638779670e2_37 : Rule := ⟨"省人民政府农业农村、海洋与渔业等主管部门", "加强对考核合格的农产品质量安全检测机构的监督管理", "组织开展监督检查、能力验证和复查比对", []⟩
theorem rule_7638779670e2_37 (x : Record) :
    review check_7638779670e2_37 x = .missing ↔ gap check_7638779670e2_37 x :=
  missing_iff check_7638779670e2_37 x
example : tests check_7638779670e2_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十九条（节选）　保护责任人应当开展日常巡查、保养和维护，落实防火、防盗、防虫、防自然灾害等安全措施；
并列两项任务
-/
def check_b7c73e090ffa_19 : Rule := ⟨"保护责任人", "开展日常巡查、保养和维护", "落实防火、防盗、防虫、防自然灾害等安全措施", []⟩
theorem rule_b7c73e090ffa_19 (x : Record) :
    review check_b7c73e090ffa_19 x = .missing ↔ gap check_b7c73e090ffa_19 x :=
  missing_iff check_b7c73e090ffa_19 x
example : tests check_b7c73e090ffa_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第七条（节选）　反间谍工作成员单位应当建立健全反间谍安全防范工作制度并组织实施，明确本单位负责反间谍工作协调机制的部门和人员。
并列两项任务
-/
def check_d97fede34703_7 : Rule := ⟨"反间谍工作成员单位", "建立健全反间谍安全防范工作制度并组织实施", "明确本单位负责反间谍工作协调机制的部门和人员", []⟩
theorem rule_d97fede34703_7 (x : Record) :
    review check_d97fede34703_7 x = .missing ↔ gap check_d97fede34703_7 x :=
  missing_iff check_d97fede34703_7 x
example : tests check_d97fede34703_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第十三条（节选）　国家安全机关应当加强反间谍普法教育、风险警示教育、防范常识教育，指导国家机关、人民团体、企业事业组织和其他社会组织开展反间谍安全防范宣传教育工作；
并列两项任务
-/
def check_d97fede34703_13 : Rule := ⟨"国家安全机关", "加强反间谍普法教育、风险警示教育、防范常识教育", "指导国家机关、人民团体、企业事业组织和其他社会组织开展反间谍安全防范宣传教育工作", []⟩
theorem rule_d97fede34703_13 (x : Record) :
    review check_d97fede34703_13 x = .missing ↔ gap check_d97fede34703_13 x :=
  missing_iff check_d97fede34703_13 x
example : tests check_d97fede34703_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十八条（节选）　县级以上地方各级人大常委会应当加强备案审查信息化建设，建立完善备案审查信息平台，提高备案审查工作效率和规范化水平。
并列三项任务
-/
def check_74d45ed4ac3e_38 : Rule := ⟨"县级以上地方各级人大常委会", "加强备案审查信息化建设", "建立完善备案审查信息平台", ["提高备案审查工作效率和规范化水平"]⟩
theorem rule_74d45ed4ac3e_38 (x : Record) :
    review check_74d45ed4ac3e_38 x = .missing ↔ gap check_74d45ed4ac3e_38 x :=
  missing_iff check_74d45ed4ac3e_38 x
example : tests check_74d45ed4ac3e_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十九条（节选）　县级以上地方各级人大常委会应当加强规范性文件备案审查工作队伍建设，加强人员培训，提高工作能力。
并列三项任务
-/
def check_74d45ed4ac3e_39 : Rule := ⟨"县级以上地方各级人大常委会", "加强规范性文件备案审查工作队伍建设", "加强人员培训", ["提高工作能力"]⟩
theorem rule_74d45ed4ac3e_39 (x : Record) :
    review check_74d45ed4ac3e_39 x = .missing ↔ gap check_74d45ed4ac3e_39 x :=
  missing_iff check_74d45ed4ac3e_39 x
example : tests check_74d45ed4ac3e_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第五十四条（节选）　省、设区的市人民政府应当构建固体废物循环利用体系，建立健全固体废物循环利用制度，明确政府、企业、个人等各类主体的责任，推动实现生产、流通、消费、处理各环节的绿色低碳循环发展。
并列四项任务
-/
def check_6ab292aad60d_54 : Rule := ⟨"省、设区的市人民政府", "构建固体废物循环利用体系", "建立健全固体废物循环利用制度", ["明确政府、企业、个人等各类主体的责任", "推动实现生产、流通、消费、处理各环节的绿色低碳循环发展"]⟩
theorem rule_6ab292aad60d_54 (x : Record) :
    review check_6ab292aad60d_54 x = .missing ↔ gap check_6ab292aad60d_54 x :=
  missing_iff check_6ab292aad60d_54 x
example : tests check_6ab292aad60d_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第九条（节选）　县级以上地方人民政府应当建立统一的国土空间基础信息平台，组织自然资源、发展改革、生态环境、住房与城乡建设、农业农村等部门建立土地管理信息共享机制，加强业务协同；
并列三项任务
-/
def check_a6764ba02342_9 : Rule := ⟨"县级以上地方人民政府", "建立统一的国土空间基础信息平台", "组织自然资源、发展改革、生态环境、住房与城乡建设、农业农村等部门建立土地管理信息共享机制", ["加强业务协同"]⟩
theorem rule_a6764ba02342_9 (x : Record) :
    review check_a6764ba02342_9 x = .missing ↔ gap check_a6764ba02342_9 x :=
  missing_iff check_a6764ba02342_9 x
example : tests check_a6764ba02342_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第二十条（节选）　地方金融组织应当建立方便快捷的争议处理机制，完善投诉处理程序，及时处理与金融消费者和投资者的争议。
并列三项任务
-/
def check_1559be5bd051_20 : Rule := ⟨"地方金融组织", "建立方便快捷的争议处理机制", "完善投诉处理程序", ["及时处理与金融消费者和投资者的争议"]⟩
theorem rule_1559be5bd051_20 (x : Record) :
    review check_1559be5bd051_20 x = .missing ↔ gap check_1559be5bd051_20 x :=
  missing_iff check_1559be5bd051_20 x
example : tests check_1559be5bd051_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十四条（节选）　设区的市、县（市、区）人民政府、乡（镇）人民政府、街道办事处、村（居）民委员会应当建立生活垃圾清扫制度，明确清扫区域和作业要求。
并列两项任务
-/
def check_d29a035b8004_34 : Rule := ⟨"设区的市、县（市、区）人民政府、乡（镇）人民政府、街道办事处、村（居）民委员会", "建立生活垃圾清扫制度", "明确清扫区域和作业要求", []⟩
theorem rule_d29a035b8004_34 (x : Record) :
    review check_d29a035b8004_34 x = .missing ↔ gap check_d29a035b8004_34 x :=
  missing_iff check_d29a035b8004_34 x
example : tests check_d29a035b8004_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十九条（节选）　教育主管部门应当督促各级各类学校把生活垃圾源头减量、分类、回收利用和无害化处置等知识列入教育内容，组织开展生活垃圾分类教育和实践等活动。
并列两项任务
-/
def check_d29a035b8004_49 : Rule := ⟨"教育主管部门", "督促各级各类学校把生活垃圾源头减量、分类、回收利用和无害化处置等知识列入教育内容", "组织开展生活垃圾分类教育和实践等活动", []⟩
theorem rule_d29a035b8004_49 (x : Record) :
    review check_d29a035b8004_49 x = .missing ↔ gap check_d29a035b8004_49 x :=
  missing_iff check_d29a035b8004_49 x
example : tests check_d29a035b8004_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五十条（节选）　设区的市、县（市、区）人民政府应当制定并公布可回收目录，构建再生资源回收网络，制定低价值可回收物回收利用的优惠政策和激励措施，鼓励企业参与低价值可回收物的回收利用。
并列四项任务
-/
def check_d29a035b8004_50 : Rule := ⟨"设区的市、县（市、区）人民政府", "制定并公布可回收目录", "构建再生资源回收网络", ["制定低价值可回收物回收利用的优惠政策和激励措施", "鼓励企业参与低价值可回收物的回收利用"]⟩
theorem rule_d29a035b8004_50 (x : Record) :
    review check_d29a035b8004_50 x = .missing ↔ gap check_d29a035b8004_50 x :=
  missing_iff check_d29a035b8004_50 x
example : tests check_d29a035b8004_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五十二条（节选）　市容环卫、餐饮、旅游、再生资源回收利用等相关行业协会应当制定本行业生活垃圾分类和减量工作方案并组织实施，督促会员单位落实工作方案的相关要求并进行岗位培训。
并列两项任务
-/
def check_d29a035b8004_52 : Rule := ⟨"市容环卫、餐饮、旅游、再生资源回收利用等相关行业协会", "制定本行业生活垃圾分类和减量工作方案并组织实施", "督促会员单位落实工作方案的相关要求并进行岗位培训", []⟩
theorem rule_d29a035b8004_52 (x : Record) :
    review check_d29a035b8004_52 x = .missing ↔ gap check_d29a035b8004_52 x :=
  missing_iff check_d29a035b8004_52 x
example : tests check_d29a035b8004_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第八条（节选）　地方各级人民政府应当强化对多元化解纠纷工作的主导作用，督促政府有关部门落实多元化解纠纷职责，提高预防和化解纠纷的能力；
并列三项任务
-/
def check_9f21feb486e4_8 : Rule := ⟨"地方各级人民政府", "强化对多元化解纠纷工作的主导作用", "督促政府有关部门落实多元化解纠纷职责", ["提高预防和化解纠纷的能力"]⟩
theorem rule_9f21feb486e4_8 (x : Record) :
    review check_9f21feb486e4_8 x = .missing ↔ gap check_9f21feb486e4_8 x :=
  missing_iff check_9f21feb486e4_8 x
example : tests check_9f21feb486e4_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五十条（节选）　仲裁机构应当建立仲裁调解员队伍，规范仲裁调解程序。
并列两项任务
-/
def check_9f21feb486e4_50 : Rule := ⟨"仲裁机构", "建立仲裁调解员队伍", "规范仲裁调解程序", []⟩
theorem rule_9f21feb486e4_50 (x : Record) :
    review check_9f21feb486e4_50 x = .missing ↔ gap check_9f21feb486e4_50 x :=
  missing_iff check_9f21feb486e4_50 x
example : tests check_9f21feb486e4_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十四条（节选）　设区的市、县（市、区）人民政府应当建立健全扬尘污染防治工作机制，划定城市扬尘污染控制区，明确控制目标和控制措施。
并列三项任务
-/
def check_451fcd34a361_44 : Rule := ⟨"设区的市、县（市、区）人民政府", "建立健全扬尘污染防治工作机制", "划定城市扬尘污染控制区", ["明确控制目标和控制措施"]⟩
theorem rule_451fcd34a361_44 (x : Record) :
    review check_451fcd34a361_44 x = .missing ↔ gap check_451fcd34a361_44 x :=
  missing_iff check_451fcd34a361_44 x
example : tests check_451fcd34a361_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十八条（节选）　设区的市人民政府应当加强沟通协调，协商解决跨界大气污染纠纷。
并列两项任务
-/
def check_451fcd34a361_68 : Rule := ⟨"设区的市人民政府", "加强沟通协调", "协商解决跨界大气污染纠纷", []⟩
theorem rule_451fcd34a361_68 (x : Record) :
    review check_451fcd34a361_68 x = .missing ↔ gap check_451fcd34a361_68 x :=
  missing_iff check_451fcd34a361_68 x
example : tests check_451fcd34a361_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十一条（节选）　公共交通、娱乐场所、商场、旅馆等人员聚集和流动的公共场所经营管理者应当建立防范性骚扰的工作机制，及时处理有关性骚扰的投诉，协助相关案件调查工作。
并列三项任务
-/
def check_6b6067f62677_21 : Rule := ⟨"公共交通、娱乐场所、商场、旅馆等人员聚集和流动的公共场所经营管理者", "建立防范性骚扰的工作机制", "及时处理有关性骚扰的投诉", ["协助相关案件调查工作"]⟩
theorem rule_6b6067f62677_21 (x : Record) :
    review check_6b6067f62677_21 x = .missing ↔ gap check_6b6067f62677_21 x :=
  missing_iff check_6b6067f62677_21 x
example : tests check_6b6067f62677_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十二条（节选）　特殊教育学校应当建立学生交接等安全管理制度，做好学生安全防护工作。
并列两项任务
-/
def check_b5496b09eb24_42 : Rule := ⟨"特殊教育学校", "建立学生交接等安全管理制度", "做好学生安全防护工作", []⟩
theorem rule_b5496b09eb24_42 (x : Record) :
    review check_b5496b09eb24_42 x = .missing ↔ gap check_b5496b09eb24_42 x :=
  missing_iff check_b5496b09eb24_42 x
example : tests check_b5496b09eb24_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十四条（节选）　实习单位应当加强对实习学生的安全生产教育培训和管理，保障学生实习期间的人身安全和健康。
并列两项任务
-/
def check_b5496b09eb24_44 : Rule := ⟨"实习单位", "加强对实习学生的安全生产教育培训和管理", "保障学生实习期间的人身安全和健康", []⟩
theorem rule_b5496b09eb24_44 (x : Record) :
    review check_b5496b09eb24_44 x = .missing ↔ gap check_b5496b09eb24_44 x :=
  missing_iff check_b5496b09eb24_44 x
example : tests check_b5496b09eb24_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第九条（节选）　县级以上地方人民政府、负有安全生产监督管理职责的部门、乡镇人民政府、街道办事处、功能区管理机构以及生产经营单位应当宣传贯彻安全生产法律、法规，组织开展安全文化、安全知识普及、生产安全事故警示教育、应急救援演练等活动，提高全社会的安全意识以及事故预防和救助能力。
并列三项任务
-/
def check_9fd29a9da5cc_9 : Rule := ⟨"县级以上地方人民政府、负有安全生产监督管理职责的部门、乡镇人民政府、街道办事处、功能区管理机构以及生产经营单位", "宣传贯彻安全生产法律、法规", "组织开展安全文化、安全知识普及、生产安全事故警示教育、应急救援演练等活动", ["提高全社会的安全意识以及事故预防和救助能力"]⟩
theorem rule_9fd29a9da5cc_9 (x : Record) :
    review check_9fd29a9da5cc_9 x = .missing ↔ gap check_9fd29a9da5cc_9 x :=
  missing_iff check_9fd29a9da5cc_9 x
example : tests check_9fd29a9da5cc_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第十四条（节选）　通信管理部门应当指导和督促电信业务经营者、互联网服务提供者落实客户身份查验制度，保障和管控恐怖事件应对处置中的民用通信。
并列两项任务
-/
def check_9a3a72d2880f_14 : Rule := ⟨"通信管理部门", "指导和督促电信业务经营者、互联网服务提供者落实客户身份查验制度", "保障和管控恐怖事件应对处置中的民用通信", []⟩
theorem rule_9a3a72d2880f_14 (x : Record) :
    review check_9a3a72d2880f_14 x = .missing ↔ gap check_9a3a72d2880f_14 x :=
  missing_iff check_9a3a72d2880f_14 x
example : tests check_9a3a72d2880f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二十四条（节选）　省、设区的市以及台湾同胞投资相对集中的县（市、区）人民政府应当建立健全台湾同胞投资保护协调处理制度，协调解决台湾同胞投资权益保护的重大问题。
并列两项任务
-/
def check_c72ec35c080a_24 : Rule := ⟨"省、设区的市以及台湾同胞投资相对集中的县（市、区）人民政府", "建立健全台湾同胞投资保护协调处理制度", "协调解决台湾同胞投资权益保护的重大问题", []⟩
theorem rule_c72ec35c080a_24 (x : Record) :
    review check_c72ec35c080a_24 x = .missing ↔ gap check_c72ec35c080a_24 x :=
  missing_iff check_c72ec35c080a_24 x
example : tests check_c72ec35c080a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第六条（节选）　各级人民政府、教育行政部门、有关部门、学校和其他教育机构应当制定规划，采取措施，建设一支具有良好思想品德修养和业务素质的教师队伍。
并列三项任务
-/
def check_cff8c7c62e58_6 : Rule := ⟨"各级人民政府、教育行政部门、有关部门、学校和其他教育机构", "制定规划", "采取措施", ["建设一支具有良好思想品德修养和业务素质的教师队伍"]⟩
theorem rule_cff8c7c62e58_6 (x : Record) :
    review check_cff8c7c62e58_6 x = .missing ↔ gap check_cff8c7c62e58_6 x :=
  missing_iff check_cff8c7c62e58_6 x
example : tests check_cff8c7c62e58_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第十二条（节选）　各级人民政府、有关部门和学校应当采取措施，鼓励优秀青年报考师范院校。
并列两项任务
-/
def check_cff8c7c62e58_12 : Rule := ⟨"各级人民政府、有关部门和学校", "采取措施", "鼓励优秀青年报考师范院校", []⟩
theorem rule_cff8c7c62e58_12 (x : Record) :
    review check_cff8c7c62e58_12 x = .missing ↔ gap check_cff8c7c62e58_12 x :=
  missing_iff check_cff8c7c62e58_12 x
example : tests check_cff8c7c62e58_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十条（节选）　沿海设区的市、县（市、区）人民政府应当加强渔船组织化管理，组织开展渔船编队生产和海上自救，支持渔业生产经营者建立非营利性渔业安全互救互保组织，鼓励渔业生产经营者对渔船、船员进行非营利性互保。
并列四项任务
-/
def check_8324ad2d5752_30 : Rule := ⟨"沿海设区的市、县（市、区）人民政府", "加强渔船组织化管理", "组织开展渔船编队生产和海上自救", ["支持渔业生产经营者建立非营利性渔业安全互救互保组织", "鼓励渔业生产经营者对渔船、船员进行非营利性互保"]⟩
theorem rule_8324ad2d5752_30 (x : Record) :
    review check_8324ad2d5752_30 x = .missing ↔ gap check_8324ad2d5752_30 x :=
  missing_iff check_8324ad2d5752_30 x
example : tests check_8324ad2d5752_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十八条（节选）　家庭教育相关行业协会应当加强行业自律，制定行业规范和奖惩机制，推进行业诚信体系建设，组织开展家庭教育指导相关培训，促进行业规范经营、健康发展。
并列五项任务
-/
def check_a6192947366f_38 : Rule := ⟨"家庭教育相关行业协会", "加强行业自律", "制定行业规范和奖惩机制", ["推进行业诚信体系建设", "组织开展家庭教育指导相关培训", "促进行业规范经营、健康发展"]⟩
theorem rule_a6192947366f_38 (x : Record) :
    review check_a6192947366f_38 x = .missing ↔ gap check_a6192947366f_38 x :=
  missing_iff check_a6192947366f_38 x
example : tests check_a6192947366f_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十五条（节选）　各级人民政府应当制定优惠政策，吸引各种人才到少数民族地区工作；
并列两项任务
-/
def check_1c6b2fd5b196_25 : Rule := ⟨"各级人民政府", "制定优惠政策", "吸引各种人才到少数民族地区工作", []⟩
theorem rule_1c6b2fd5b196_25 (x : Record) :
    review check_1c6b2fd5b196_25 x = .missing ↔ gap check_1c6b2fd5b196_25 x :=
  missing_iff check_1c6b2fd5b196_25 x
example : tests check_1c6b2fd5b196_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第七条（节选）　平安建设主管机构应当建立工作协调机制，推动平安建设成员单位协同联动，加强信息共享、会商研判和执法协作，督促落实工作要求。
并列四项任务
-/
def check_55dd285e32aa_7 : Rule := ⟨"平安建设主管机构", "建立工作协调机制", "推动平安建设成员单位协同联动", ["加强信息共享、会商研判和执法协作", "督促落实工作要求"]⟩
theorem rule_55dd285e32aa_7 (x : Record) :
    review check_55dd285e32aa_7 x = .missing ↔ gap check_55dd285e32aa_7 x :=
  missing_iff check_55dd285e32aa_7 x
example : tests check_55dd285e32aa_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当加强平安建设宣传和教育活动，推进社会主义核心价值观教育、法治文化教育、安全教育和公民道德建设。
并列两项任务
-/
def check_55dd285e32aa_9 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他组织", "加强平安建设宣传和教育活动", "推进社会主义核心价值观教育、法治文化教育、安全教育和公民道德建设", []⟩
theorem rule_55dd285e32aa_9 (x : Record) :
    review check_55dd285e32aa_9 x = .missing ↔ gap check_55dd285e32aa_9 x :=
  missing_iff check_55dd285e32aa_9 x
example : tests check_55dd285e32aa_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第六条（节选）　房屋安全鉴定、工程建设质量安全、装饰装修、物业管理等行业协会应当加强行业自律，协助有关部门做好房屋使用安全管理工作。
并列两项任务
-/
def check_acc8978a5a84_6 : Rule := ⟨"房屋安全鉴定、工程建设质量安全、装饰装修、物业管理等行业协会", "加强行业自律", "协助有关部门做好房屋使用安全管理工作", []⟩
theorem rule_acc8978a5a84_6 (x : Record) :
    review check_acc8978a5a84_6 x = .missing ↔ gap check_acc8978a5a84_6 x :=
  missing_iff check_acc8978a5a84_6 x
example : tests check_acc8978a5a84_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十七条（节选）　县（市、区）人民政府应当制定与民宿、农家乐健康发展相符的房屋使用安全管理要求，明确自建房用于民宿、农家乐的房屋使用安全事项。
并列两项任务
-/
def check_acc8978a5a84_57 : Rule := ⟨"县（市、区）人民政府", "制定与民宿、农家乐健康发展相符的房屋使用安全管理要求", "明确自建房用于民宿、农家乐的房屋使用安全事项", []⟩
theorem rule_acc8978a5a84_57 (x : Record) :
    review check_acc8978a5a84_57 x = .missing ↔ gap check_acc8978a5a84_57 x :=
  missing_iff check_acc8978a5a84_57 x
example : tests check_acc8978a5a84_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第九条（节选）　省、地（市）、县（市、区）人民政府应当安排专项教育事业编制，配备和充实县、乡（镇）成人教育专职工作人员和教师，加强对农村扫除文盲工作的教学和管理。
并列三项任务
-/
def check_7db38cd1d778_9 : Rule := ⟨"省、地（市）、县（市、区）人民政府", "安排专项教育事业编制", "配备和充实县、乡（镇）成人教育专职工作人员和教师", ["加强对农村扫除文盲工作的教学和管理"]⟩
theorem rule_7db38cd1d778_9 (x : Record) :
    review check_7db38cd1d778_9 x = .missing ↔ gap check_7db38cd1d778_9 x :=
  missing_iff check_7db38cd1d778_9 x
example : tests check_7db38cd1d778_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第二十九条（节选）　省人民政府教育、人力资源和社会保障、旅游等部门应当加强旅游院校、旅游专业的建设和旅游科研、职业教育、职业培训工作，健全职业技能鉴定体系，加强旅游专业人才培养，提高旅游从业人员的素质。
并列四项任务
-/
def check_50df47bf24e8_29 : Rule := ⟨"省人民政府教育、人力资源和社会保障、旅游等部门", "加强旅游院校、旅游专业的建设和旅游科研、职业教育、职业培训工作", "健全职业技能鉴定体系", ["加强旅游专业人才培养", "提高旅游从业人员的素质"]⟩
theorem rule_50df47bf24e8_29 (x : Record) :
    review check_50df47bf24e8_29 x = .missing ↔ gap check_50df47bf24e8_29 x :=
  missing_iff check_50df47bf24e8_29 x
example : tests check_50df47bf24e8_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第八条（节选）　密切接触未成年人的单位应当建立报告制度，规范报告程序，明确报告时限，并支持工作人员依法履行报告义务，保护未成年人隐私及相关信息安全。
并列五项任务
-/
def check_db4030f7699c_8 : Rule := ⟨"密切接触未成年人的单位", "建立报告制度", "规范报告程序", ["明确报告时限", "并支持工作人员依法履行报告义务", "保护未成年人隐私及相关信息安全"]⟩
theorem rule_db4030f7699c_8 (x : Record) :
    review check_db4030f7699c_8 x = .missing ↔ gap check_db4030f7699c_8 x :=
  missing_iff check_db4030f7699c_8 x
example : tests check_db4030f7699c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第十二条（节选）　各级各类档案馆以及机关、团体、企业事业单位和其他组织应当推广使用全省通用的符合国家和本省规范标准的档案管理软件，加强档案信息化建设。
并列两项任务
-/
def check_e1e500a7f7be_12 : Rule := ⟨"各级各类档案馆以及机关、团体、企业事业单位和其他组织", "推广使用全省通用的符合国家和本省规范标准的档案管理软件", "加强档案信息化建设", []⟩
theorem rule_e1e500a7f7be_12 (x : Record) :
    review check_e1e500a7f7be_12 x = .missing ↔ gap check_e1e500a7f7be_12 x :=
  missing_iff check_e1e500a7f7be_12 x
example : tests check_e1e500a7f7be_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第二十五条（节选）　金融管理、发展改革、数据管理等部门应当加强合作，推动融资增信机制建设，完善相关平台金融产品供需对接、信用信息共享、授信流程支持等功能，优化金融综合服务。
并列四项任务
-/
def check_7598e0f34fdd_25 : Rule := ⟨"金融管理、发展改革、数据管理等部门", "加强合作", "推动融资增信机制建设", ["完善相关平台金融产品供需对接、信用信息共享、授信流程支持等功能", "优化金融综合服务"]⟩
theorem rule_7598e0f34fdd_25 (x : Record) :
    review check_7598e0f34fdd_25 x = .missing ↔ gap check_7598e0f34fdd_25 x :=
  missing_iff check_7598e0f34fdd_25 x
example : tests check_7598e0f34fdd_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第八条（节选）　省气象主管机构应当采取措施，推进闽台气象工作合作和交流。
并列两项任务
-/
def check_3ff2f7382de5_8 : Rule := ⟨"省气象主管机构", "采取措施", "推进闽台气象工作合作和交流", []⟩
theorem rule_3ff2f7382de5_8 (x : Record) :
    review check_3ff2f7382de5_8 x = .missing ↔ gap check_3ff2f7382de5_8 x :=
  missing_iff check_3ff2f7382de5_8 x
example : tests check_3ff2f7382de5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第二十条（节选）　省人民政府应当完善重点流域生态保护补偿机制，制定跨设区的市重点流域生态保护补偿的有关规定，促进全流域水环境质量改善和地区可持续发展。
并列三项任务
-/
def check_b68f96ee18c7_20 : Rule := ⟨"省人民政府", "完善重点流域生态保护补偿机制", "制定跨设区的市重点流域生态保护补偿的有关规定", ["促进全流域水环境质量改善和地区可持续发展"]⟩
theorem rule_b68f96ee18c7_20 (x : Record) :
    review check_b68f96ee18c7_20 x = .missing ↔ gap check_b68f96ee18c7_20 x :=
  missing_iff check_b68f96ee18c7_20 x
example : tests check_b68f96ee18c7_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第二十二条（节选）　省、设区的市人民政府应当建立健全生态环境保护综合执法体系，加强水环境保护执法队伍建设。
并列两项任务
-/
def check_b68f96ee18c7_22 : Rule := ⟨"省、设区的市人民政府", "建立健全生态环境保护综合执法体系", "加强水环境保护执法队伍建设", []⟩
theorem rule_b68f96ee18c7_22 (x : Record) :
    review check_b68f96ee18c7_22 x = .missing ↔ gap check_b68f96ee18c7_22 x :=
  missing_iff check_b68f96ee18c7_22 x
example : tests check_b68f96ee18c7_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第八条（节选）　县级以上地方人民政府及其有关部门应当加强宣传教育，提高全社会水资源保护意识、节约用水意识和水患意识，推动社会公众养成节水习惯、掌握节水方法，建设节水型社会；
并列四项任务
-/
def check_2cd644869775_8 : Rule := ⟨"县级以上地方人民政府及其有关部门", "加强宣传教育", "提高全社会水资源保护意识、节约用水意识和水患意识", ["推动社会公众养成节水习惯、掌握节水方法", "建设节水型社会"]⟩
theorem rule_2cd644869775_8 (x : Record) :
    review check_2cd644869775_8 x = .missing ↔ gap check_2cd644869775_8 x :=
  missing_iff check_2cd644869775_8 x
example : tests check_2cd644869775_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第六条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府应当统筹各类财政预算资金，加大海岸带生态保护投入力度。
并列两项任务
-/
def check_f2574a4b8563_6 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府", "统筹各类财政预算资金", "加大海岸带生态保护投入力度", []⟩
theorem rule_f2574a4b8563_6 (x : Record) :
    review check_f2574a4b8563_6 x = .missing ↔ gap check_f2574a4b8563_6 x :=
  missing_iff check_f2574a4b8563_6 x
example : tests check_f2574a4b8563_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十三条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府应当加强海岸带保护与利用规划实施管理，保障规划落实。
并列两项任务
-/
def check_f2574a4b8563_13 : Rule := ⟨"省人民政府及沿海设区的市、县（市、区）人民政府", "加强海岸带保护与利用规划实施管理", "保障规划落实", []⟩
theorem rule_f2574a4b8563_13 (x : Record) :
    review check_f2574a4b8563_13 x = .missing ↔ gap check_f2574a4b8563_13 x :=
  missing_iff check_f2574a4b8563_13 x
example : tests check_f2574a4b8563_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十五条（节选）　省人民政府应当组织有关部门编制严格保护区域名录，明确保护范围的边界。
并列两项任务
-/
def check_f2574a4b8563_15 : Rule := ⟨"省人民政府", "组织有关部门编制严格保护区域名录", "明确保护范围的边界", []⟩
theorem rule_f2574a4b8563_15 (x : Record) :
    review check_f2574a4b8563_15 x = .missing ↔ gap check_f2574a4b8563_15 x :=
  missing_iff check_f2574a4b8563_15 x
example : tests check_f2574a4b8563_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第十六条（节选）　沿海设区的市、县（市、区）人民政府应当推动海洋旅游与体育、医养健康、教育研学、休闲渔业等产业融合发展，培育和打造邮轮、游艇等现代海洋旅游新产品、新业态。
并列两项任务
-/
def check_94ce44fbded7_16 : Rule := ⟨"沿海设区的市、县（市、区）人民政府", "推动海洋旅游与体育、医养健康、教育研学、休闲渔业等产业融合发展", "培育和打造邮轮、游艇等现代海洋旅游新产品、新业态", []⟩
theorem rule_94ce44fbded7_16 (x : Record) :
    review check_94ce44fbded7_16 x = .missing ↔ gap check_94ce44fbded7_16 x :=
  missing_iff check_94ce44fbded7_16 x
example : tests check_94ce44fbded7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第三十九条（节选）　省人民政府发展和改革、商务主管部门应当加强海洋新兴产业国际合作，鼓励企业联合建设中外海洋产业园区和境外经贸合作区；
并列两项任务
-/
def check_94ce44fbded7_39 : Rule := ⟨"省人民政府发展和改革、商务主管部门", "加强海洋新兴产业国际合作", "鼓励企业联合建设中外海洋产业园区和境外经贸合作区", []⟩
theorem rule_94ce44fbded7_39 (x : Record) :
    review check_94ce44fbded7_39 x = .missing ↔ gap check_94ce44fbded7_39 x :=
  missing_iff check_94ce44fbded7_39 x
example : tests check_94ce44fbded7_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十七条（节选）　住房和城乡建设主管部门、消防救援机构应当加强建设工程消防安全全过程监管协作，建立消防设计审查、消防验收、备案和公众聚集场所投入使用、营业前消防安全检查衔接机制。
并列两项任务
-/
def check_ef8e53219b83_17 : Rule := ⟨"住房和城乡建设主管部门、消防救援机构", "加强建设工程消防安全全过程监管协作", "建立消防设计审查、消防验收、备案和公众聚集场所投入使用、营业前消防安全检查衔接机制", []⟩
theorem rule_ef8e53219b83_17 (x : Record) :
    review check_ef8e53219b83_17 x = .missing ↔ gap check_ef8e53219b83_17 x :=
  missing_iff check_ef8e53219b83_17 x
example : tests check_ef8e53219b83_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十三条（节选）　各单位应当开展健康教育工作，宣传卫生保健知识，提高全民社会卫生意识和自我保健能力。
并列三项任务
-/
def check_25d68d00f837_13 : Rule := ⟨"各单位", "开展健康教育工作", "宣传卫生保健知识", ["提高全民社会卫生意识和自我保健能力"]⟩
theorem rule_25d68d00f837_13 (x : Record) :
    review check_25d68d00f837_13 x = .missing ↔ gap check_25d68d00f837_13 x :=
  missing_iff check_25d68d00f837_13 x
example : tests check_25d68d00f837_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第六条（节选）　物业管理行业协会应当加强行业自律，促进诚信经营，开展物业服务培训，提高物业服务意识和服务水平，维护物业服务企业的合法权益。
并列五项任务
-/
def check_52156570acf2_6 : Rule := ⟨"物业管理行业协会", "加强行业自律", "促进诚信经营", ["开展物业服务培训", "提高物业服务意识和服务水平", "维护物业服务企业的合法权益"]⟩
theorem rule_52156570acf2_6 (x : Record) :
    review check_52156570acf2_6 x = .missing ↔ gap check_52156570acf2_6 x :=
  missing_iff check_52156570acf2_6 x
example : tests check_52156570acf2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第五十一条（节选）　省人民政府应当加大对生态文明建设领域科学技术的投入，支持有关生态文明建设领域的科学技术研究、开发、推广和应用，提高自主创新能力；
并列三项任务
-/
def check_a6d04900bfbf_51 : Rule := ⟨"省人民政府", "加大对生态文明建设领域科学技术的投入", "支持有关生态文明建设领域的科学技术研究、开发、推广和应用", ["提高自主创新能力"]⟩
theorem rule_a6d04900bfbf_51 (x : Record) :
    review check_a6d04900bfbf_51 x = .missing ↔ gap check_a6d04900bfbf_51 x :=
  missing_iff check_a6d04900bfbf_51 x
example : tests check_a6d04900bfbf_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第二十七条（节选）　有关地方人民政府应当落实生态保护补偿资金，加强资金使用管理。
并列两项任务
-/
def check_476cf185ee3b_27 : Rule := ⟨"有关地方人民政府", "落实生态保护补偿资金", "加强资金使用管理", []⟩
theorem rule_476cf185ee3b_27 (x : Record) :
    review check_476cf185ee3b_27 x = .missing ↔ gap check_476cf185ee3b_27 x :=
  missing_iff check_476cf185ee3b_27 x
example : tests check_476cf185ee3b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第七条（节选）　电信业务经营者应当制定本企业相应的应急预案，建立通信应急队伍，定期组织应急演练，提高应急处置能力。
并列四项任务
-/
def check_fdf5f53d1ffe_7 : Rule := ⟨"电信业务经营者", "制定本企业相应的应急预案", "建立通信应急队伍", ["定期组织应急演练", "提高应急处置能力"]⟩
theorem rule_fdf5f53d1ffe_7 (x : Record) :
    review check_fdf5f53d1ffe_7 x = .missing ↔ gap check_fdf5f53d1ffe_7 x :=
  missing_iff check_fdf5f53d1ffe_7 x
example : tests check_fdf5f53d1ffe_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第十三条（节选）　电信业务经营者应当加强农村电信基础设施建设和城市老旧小区电信基础设施改造，完善网络覆盖，提高服务质量。
并列三项任务
-/
def check_fdf5f53d1ffe_13 : Rule := ⟨"电信业务经营者", "加强农村电信基础设施建设和城市老旧小区电信基础设施改造", "完善网络覆盖", ["提高服务质量"]⟩
theorem rule_fdf5f53d1ffe_13 (x : Record) :
    review check_fdf5f53d1ffe_13 x = .missing ↔ gap check_fdf5f53d1ffe_13 x :=
  missing_iff check_fdf5f53d1ffe_13 x
example : tests check_fdf5f53d1ffe_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第十九条（节选）　电信业务经营者应当执行电信设施共建共享有关规定，接受依法实施的监督管理。
并列两项任务
-/
def check_fdf5f53d1ffe_19 : Rule := ⟨"电信业务经营者", "执行电信设施共建共享有关规定", "接受依法实施的监督管理", []⟩
theorem rule_fdf5f53d1ffe_19 (x : Record) :
    review check_fdf5f53d1ffe_19 x = .missing ↔ gap check_fdf5f53d1ffe_19 x :=
  missing_iff check_fdf5f53d1ffe_19 x
example : tests check_fdf5f53d1ffe_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第九条（节选）　电梯使用管理单位和维护保养单位应当加强电梯安全使用和应急救援知识宣传，引导乘客安全合理使用电梯。
并列两项任务
-/
def check_28cf3d04b0e9_9 : Rule := ⟨"电梯使用管理单位和维护保养单位", "加强电梯安全使用和应急救援知识宣传", "引导乘客安全合理使用电梯", []⟩
theorem rule_28cf3d04b0e9_9 (x : Record) :
    review check_28cf3d04b0e9_9 x = .missing ↔ gap check_28cf3d04b0e9_9 x :=
  missing_iff check_28cf3d04b0e9_9 x
example : tests check_28cf3d04b0e9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第十条（节选）　县级以上地方人民政府及著作权主管部门应当支持作品创作和传播，引导著作权人依法进行作品登记；
并列两项任务
-/
def check_1a181ee11d8c_10 : Rule := ⟨"县级以上地方人民政府及著作权主管部门", "支持作品创作和传播", "引导著作权人依法进行作品登记", []⟩
theorem rule_1a181ee11d8c_10 (x : Record) :
    review check_1a181ee11d8c_10 x = .missing ↔ gap check_1a181ee11d8c_10 x :=
  missing_iff check_1a181ee11d8c_10 x
example : tests check_1a181ee11d8c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第二十九条（节选）　知识产权行业组织应当加强自律管理，制定行业知识产权保护自律公约，开展分级分类评价，规范成员创造、运用、保护知识产权的行为，鼓励成员建立知识产权合规管理体系。
并列五项任务
-/
def check_1a181ee11d8c_29 : Rule := ⟨"知识产权行业组织", "加强自律管理", "制定行业知识产权保护自律公约", ["开展分级分类评价", "规范成员创造、运用、保护知识产权的行为", "鼓励成员建立知识产权合规管理体系"]⟩
theorem rule_1a181ee11d8c_29 (x : Record) :
    review check_1a181ee11d8c_29 x = .missing ↔ gap check_1a181ee11d8c_29 x :=
  missing_iff check_1a181ee11d8c_29 x
example : tests check_1a181ee11d8c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十二条（节选）　国有企业、大型企业应当建立健全内部信用管理制度，履行社会责任。
并列两项任务
-/
def check_57dff31da651_12 : Rule := ⟨"国有企业、大型企业", "建立健全内部信用管理制度", "履行社会责任", []⟩
theorem rule_57dff31da651_12 (x : Record) :
    review check_57dff31da651_12 x = .missing ↔ gap check_57dff31da651_12 x :=
  missing_iff check_57dff31da651_12 x
example : tests check_57dff31da651_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十六条（节选）　信用信息记录、采集、归集、存储、共享、公开、查询和应用的单位应当加强信用信息共享平台安全防护和管理，建立健全安全管理制度和保密制度，实行信息系统安全等级保护，保障信用信息安全。
并列四项任务
-/
def check_57dff31da651_16 : Rule := ⟨"信用信息记录、采集、归集、存储、共享、公开、查询和应用的单位", "加强信用信息共享平台安全防护和管理", "建立健全安全管理制度和保密制度", ["实行信息系统安全等级保护", "保障信用信息安全"]⟩
theorem rule_57dff31da651_16 (x : Record) :
    review check_57dff31da651_16 x = .missing ↔ gap check_57dff31da651_16 x :=
  missing_iff check_57dff31da651_16 x
example : tests check_57dff31da651_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十条（节选）　省、设区的市人民政府应当制定并组织实施高新技术研究与发展规划，加强高新技术研究与开发，推动高新技术成果加速转化，发展高新技术产业。
并列四项任务
-/
def check_4463078aba46_20 : Rule := ⟨"省、设区的市人民政府", "制定并组织实施高新技术研究与发展规划", "加强高新技术研究与开发", ["推动高新技术成果加速转化", "发展高新技术产业"]⟩
theorem rule_4463078aba46_20 (x : Record) :
    review check_4463078aba46_20 x = .missing ↔ gap check_4463078aba46_20 x :=
  missing_iff check_4463078aba46_20 x
example : tests check_4463078aba46_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十九条（节选）　省人民政府科学技术、财政等行政部门应当制定购置大型科学仪器设备规划，建立政府主导、多方参与、服务规范、评价科学的协作共用管理机制。
并列两项任务
-/
def check_4463078aba46_29 : Rule := ⟨"省人民政府科学技术、财政等行政部门", "制定购置大型科学仪器设备规划", "建立政府主导、多方参与、服务规范、评价科学的协作共用管理机制", []⟩
theorem rule_4463078aba46_29 (x : Record) :
    review check_4463078aba46_29 x = .missing ↔ gap check_4463078aba46_29 x :=
  missing_iff check_4463078aba46_29 x
example : tests check_4463078aba46_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第十三条（节选）　县级以上地方人民政府及其有关部门应当建立耕地质量监测网络，开展耕地质量调查和监测评价；
并列两项任务
-/
def check_3eec6a90b5bc_13 : Rule := ⟨"县级以上地方人民政府及其有关部门", "建立耕地质量监测网络", "开展耕地质量调查和监测评价", []⟩
theorem rule_3eec6a90b5bc_13 (x : Record) :
    review check_3eec6a90b5bc_13 x = .missing ↔ gap check_3eec6a90b5bc_13 x :=
  missing_iff check_3eec6a90b5bc_13 x
example : tests check_3eec6a90b5bc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第十九条（节选）　县级以上地方人民政府及其有关部门应当支持科研院所、高等学校和农业生产企业根据本省耕种条件，加强粮食生产技术和先进农业机械研制创新；
并列两项任务
-/
def check_3eec6a90b5bc_19 : Rule := ⟨"县级以上地方人民政府及其有关部门", "支持科研院所、高等学校和农业生产企业根据本省耕种条件", "加强粮食生产技术和先进农业机械研制创新", []⟩
theorem rule_3eec6a90b5bc_19 (x : Record) :
    review check_3eec6a90b5bc_19 x = .missing ↔ gap check_3eec6a90b5bc_19 x :=
  missing_iff check_3eec6a90b5bc_19 x
example : tests check_3eec6a90b5bc_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第三十九条（节选）　县级以上地方人民政府应当加强粮食污染情况监控，做好被污染粮食跟踪监管监测；
并列两项任务
-/
def check_3eec6a90b5bc_39 : Rule := ⟨"县级以上地方人民政府", "加强粮食污染情况监控", "做好被污染粮食跟踪监管监测", []⟩
theorem rule_3eec6a90b5bc_39 (x : Record) :
    review check_3eec6a90b5bc_39 x = .missing ↔ gap check_3eec6a90b5bc_39 x :=
  missing_iff check_3eec6a90b5bc_39 x
example : tests check_3eec6a90b5bc_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十三条（节选）　博物馆、纪念馆、档案馆等收藏、研究机构应当建立健全收藏、保管制度，完善收藏、保管条件。
并列两项任务
-/
def check_3e274fecfd86_23 : Rule := ⟨"博物馆、纪念馆、档案馆等收藏、研究机构", "建立健全收藏、保管制度", "完善收藏、保管条件", []⟩
theorem rule_3e274fecfd86_23 (x : Record) :
    review check_3e274fecfd86_23 x = .missing ↔ gap check_3e274fecfd86_23 x :=
  missing_iff check_3e274fecfd86_23 x
example : tests check_3e274fecfd86_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会等群团组织、社会团体应当维护老年人合法权益，做好关爱老年人工作。
并列两项任务
-/
def check_852b3b54a213_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织、社会团体", "维护老年人合法权益", "做好关爱老年人工作", []⟩
theorem rule_852b3b54a213_8 (x : Record) :
    review check_852b3b54a213_8 x = .missing ↔ gap check_852b3b54a213_8 x :=
  missing_iff check_852b3b54a213_8 x
example : tests check_852b3b54a213_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十六条（节选）　县级以上地方人民政府民政部门、各类社会组织应当构建对失能、失独、空巢、孤寡、农村留守老人的关爱体系，建立失踪老人信息发布平台。
并列两项任务
-/
def check_852b3b54a213_46 : Rule := ⟨"县级以上地方人民政府民政部门、各类社会组织", "构建对失能、失独、空巢、孤寡、农村留守老人的关爱体系", "建立失踪老人信息发布平台", []⟩
theorem rule_852b3b54a213_46 (x : Record) :
    review check_852b3b54a213_46 x = .missing ↔ gap check_852b3b54a213_46 x :=
  missing_iff check_852b3b54a213_46 x
example : tests check_852b3b54a213_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十三条（节选）　人力资源和社会保障部门应当建立当地养老护理人员职位工资指导价位定期发布制度，改善和提高养老护理人员的待遇。
并列两项任务
-/
def check_852b3b54a213_53 : Rule := ⟨"人力资源和社会保障部门", "建立当地养老护理人员职位工资指导价位定期发布制度", "改善和提高养老护理人员的待遇", []⟩
theorem rule_852b3b54a213_53 (x : Record) :
    review check_852b3b54a213_53 x = .missing ↔ gap check_852b3b54a213_53 x :=
  missing_iff check_852b3b54a213_53 x
example : tests check_852b3b54a213_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十三条（节选）　县级以上地方人民政府应当保障老年人受教育的权利，健全政府统筹、教育等部门参与的老年教育管理体制；
并列两项任务
-/
def check_852b3b54a213_63 : Rule := ⟨"县级以上地方人民政府", "保障老年人受教育的权利", "健全政府统筹、教育等部门参与的老年教育管理体制", []⟩
theorem rule_852b3b54a213_63 (x : Record) :
    review check_852b3b54a213_63 x = .missing ↔ gap check_852b3b54a213_63 x :=
  missing_iff check_852b3b54a213_63 x
example : tests check_852b3b54a213_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省街道人大工作委员会工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef503c2f24
原文节选
第四条（节选）　街道人大工作委员会应当确定专职工作人员，协助主任、副主任开展工作。
并列两项任务
-/
def check_aa408d0115d7_4 : Rule := ⟨"街道人大工作委员会", "确定专职工作人员", "协助主任、副主任开展工作", []⟩
theorem rule_aa408d0115d7_4 (x : Record) :
    review check_aa408d0115d7_4 x = .missing ↔ gap check_aa408d0115d7_4 x :=
  missing_iff check_aa408d0115d7_4 x
example : tests check_aa408d0115d7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第六条（节选）　地方各级人民政府及有关部门、单位应当采取措施，鼓励公民捐献遗体和器官。
并列两项任务
-/
def check_4c08378a8bc7_6 : Rule := ⟨"地方各级人民政府及有关部门、单位", "采取措施", "鼓励公民捐献遗体和器官", []⟩
theorem rule_4c08378a8bc7_6 (x : Record) :
    review check_4c08378a8bc7_6 x = .missing ↔ gap check_4c08378a8bc7_6 x :=
  missing_iff check_4c08378a8bc7_6 x
example : tests check_4c08378a8bc7_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十二条（节选）　闽江、九龙江流域县级以上地方人民政府应当加强流域综合执法能力建设，健全完善行政执法协调、协作机制，组织有关部门开展联合执法和专项治理。
并列三项任务
-/
def check_c69bb6a47609_52 : Rule := ⟨"闽江、九龙江流域县级以上地方人民政府", "加强流域综合执法能力建设", "健全完善行政执法协调、协作机制", ["组织有关部门开展联合执法和专项治理"]⟩
theorem rule_c69bb6a47609_52 (x : Record) :
    review check_c69bb6a47609_52 x = .missing ↔ gap check_c69bb6a47609_52 x :=
  missing_iff check_c69bb6a47609_52 x
example : tests check_c69bb6a47609_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十五条（节选）　沿海地方各级人民政府应当加强渔排等海上养殖设施以及渔港、渔船防台风安全的管理和防台风安全设施的建设，做好灾后养殖生产恢复和生活安排的扶持工作。
并列两项任务
-/
def check_f0948cd3f72e_25 : Rule := ⟨"沿海地方各级人民政府", "加强渔排等海上养殖设施以及渔港、渔船防台风安全的管理和防台风安全设施的建设", "做好灾后养殖生产恢复和生活安排的扶持工作", []⟩
theorem rule_f0948cd3f72e_25 (x : Record) :
    review check_f0948cd3f72e_25 x = .missing ↔ gap check_f0948cd3f72e_25 x :=
  missing_iff check_f0948cd3f72e_25 x
example : tests check_f0948cd3f72e_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十九条（节选）　住房和城乡建设、地震等有关部门应当编制适合本地区的农村住宅抗震设计图集和施工技术指南，并免费提供给建房农村村民；
并列两项任务
-/
def check_184ed64d7549_29 : Rule := ⟨"住房和城乡建设、地震等有关部门", "编制适合本地区的农村住宅抗震设计图集和施工技术指南", "并免费提供给建房农村村民", []⟩
theorem rule_184ed64d7549_29 (x : Record) :
    review check_184ed64d7549_29 x = .missing ↔ gap check_184ed64d7549_29 x :=
  missing_iff check_184ed64d7549_29 x
example : tests check_184ed64d7549_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十一条（节选）　县级以上人大常委会应当加强人大预算审查监督工作队伍建设，配备预算审查监督工作人员，提升队伍专业化水平。
并列三项任务
-/
def check_d4eef2272051_11 : Rule := ⟨"县级以上人大常委会", "加强人大预算审查监督工作队伍建设", "配备预算审查监督工作人员", ["提升队伍专业化水平"]⟩
theorem rule_d4eef2272051_11 (x : Record) :
    review check_d4eef2272051_11 x = .missing ↔ gap check_d4eef2272051_11 x :=
  missing_iff check_d4eef2272051_11 x
example : tests check_d4eef2272051_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第五条（节选）　社会工作服务机构应当加强专业能力建设，提供专业服务，并接受委托方的指导和监督。
并列三项任务
-/
def check_9e5c80193a1b_5 : Rule := ⟨"社会工作服务机构", "加强专业能力建设", "提供专业服务", ["并接受委托方的指导和监督"]⟩
theorem rule_9e5c80193a1b_5 (x : Record) :
    review check_9e5c80193a1b_5 x = .missing ↔ gap check_9e5c80193a1b_5 x :=
  missing_iff check_9e5c80193a1b_5 x
example : tests check_9e5c80193a1b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第十条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当推动法治进校园，加强对未成年人的警示教育。
并列两项任务
-/
def check_9e5c80193a1b_10 : Rule := ⟨"公安机关、人民检察院、人民法院、司法行政部门", "推动法治进校园", "加强对未成年人的警示教育", []⟩
theorem rule_9e5c80193a1b_10 (x : Record) :
    review check_9e5c80193a1b_10 x = .missing ↔ gap check_9e5c80193a1b_10 x :=
  missing_iff check_9e5c80193a1b_10 x
example : tests check_9e5c80193a1b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第三十二条（节选）　集中用餐单位应当加强对承包经营食堂单位的监督管理，督促其落实食品安全管理制度。
并列两项任务
-/
def check_13c31f72871c_32 : Rule := ⟨"集中用餐单位", "加强对承包经营食堂单位的监督管理", "督促其落实食品安全管理制度", []⟩
theorem rule_13c31f72871c_32 (x : Record) :
    review check_13c31f72871c_32 x = .missing ↔ gap check_13c31f72871c_32 x :=
  missing_iff check_13c31f72871c_32 x
example : tests check_13c31f72871c_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
