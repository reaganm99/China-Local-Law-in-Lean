import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第十八条（节选）　市和柯桥区、诸暨市、嵊州市人民政府应当加强对优良榧树种质资源的保护，建立榧树种质资源圃、基因库，开展种质资源收集保存、良种选育和示范推广。
并列三项任务
-/
def check_f2245953167f_18 : Rule := ⟨"市和柯桥区、诸暨市、嵊州市人民政府", "加强对优良榧树种质资源的保护", "建立榧树种质资源圃、基因库", ["开展种质资源收集保存、良种选育和示范推广"]⟩
theorem rule_f2245953167f_18 (x : Record) :
    review check_f2245953167f_18 x = .missing ↔ gap check_f2245953167f_18 x :=
  missing_iff check_f2245953167f_18 x
example : tests check_f2245953167f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会等人民团体和行业协会、商会等社会组织应当发挥自身优势，做好人才的沟通、联络、推荐、服务等工作。
并列两项任务
-/
def check_cfb2d66d102a_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、科学技术协会等人民团体和行业协会、商会等社会组织", "发挥自身优势", "做好人才的沟通、联络、推荐、服务等工作", []⟩
theorem rule_cfb2d66d102a_7 (x : Record) :
    review check_cfb2d66d102a_7 x = .missing ↔ gap check_cfb2d66d102a_7 x :=
  missing_iff check_cfb2d66d102a_7 x
example : tests check_cfb2d66d102a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立人才引进培养奖励补贴制度，鼓励、支持企业事业单位引进培养人才。
并列两项任务
-/
def check_cfb2d66d102a_16 : Rule := ⟨"市、县（市、区）人民政府", "建立人才引进培养奖励补贴制度", "鼓励、支持企业事业单位引进培养人才", []⟩
theorem rule_cfb2d66d102a_16 (x : Record) :
    review check_cfb2d66d102a_16 x = .missing ↔ gap check_cfb2d66d102a_16 x :=
  missing_iff check_cfb2d66d102a_16 x
example : tests check_cfb2d66d102a_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十九条（节选）　市、县（市、区）机构编制管理部门应当创新人才编制管理方式，发挥编制周转等统筹使用机制作用，保障急需紧缺人才的引进。
并列三项任务
-/
def check_cfb2d66d102a_19 : Rule := ⟨"市、县（市、区）机构编制管理部门", "创新人才编制管理方式", "发挥编制周转等统筹使用机制作用", ["保障急需紧缺人才的引进"]⟩
theorem rule_cfb2d66d102a_19 (x : Record) :
    review check_cfb2d66d102a_19 x = .missing ↔ gap check_cfb2d66d102a_19 x :=
  missing_iff check_cfb2d66d102a_19 x
example : tests check_cfb2d66d102a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十条（节选）　市、县（市、区）人民政府应当制定柔性引进人才管理办法，支持用人单位通过项目合作、技术引进、联合研发、顾问指导、兼职返聘等方式引进人才。
并列两项任务
-/
def check_cfb2d66d102a_20 : Rule := ⟨"市、县（市、区）人民政府", "制定柔性引进人才管理办法", "支持用人单位通过项目合作、技术引进、联合研发、顾问指导、兼职返聘等方式引进人才", []⟩
theorem rule_cfb2d66d102a_20 (x : Record) :
    review check_cfb2d66d102a_20 x = .missing ↔ gap check_cfb2d66d102a_20 x :=
  missing_iff check_cfb2d66d102a_20 x
example : tests check_cfb2d66d102a_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当健全乡村人才振兴体制机制，加快培养农业生产经营人才、农村二三产业发展人才、乡村公共服务人才、乡村治理人才、农业农村科技人才等各类人才，推动乡村人才振兴。
并列三项任务
-/
def check_cfb2d66d102a_27 : Rule := ⟨"市、县（市、区）人民政府", "健全乡村人才振兴体制机制", "加快培养农业生产经营人才、农村二三产业发展人才、乡村公共服务人才、乡村治理人才、农业农村科技人才等各类人才", ["推动乡村人才振兴"]⟩
theorem rule_cfb2d66d102a_27 (x : Record) :
    review check_cfb2d66d102a_27 x = .missing ↔ gap check_cfb2d66d102a_27 x :=
  missing_iff check_cfb2d66d102a_27 x
example : tests check_cfb2d66d102a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当加强知识产权运营服务体系建设，支持建立重大经济科技活动知识产权分析评议、知识产权交易评估评价、质押融资风险补偿扶持、专利导航等机制，促进知识产权转移转化。
并列三项任务
-/
def check_cfb2d66d102a_38 : Rule := ⟨"市、县（市、区）人民政府", "加强知识产权运营服务体系建设", "支持建立重大经济科技活动知识产权分析评议、知识产权交易评估评价、质押融资风险补偿扶持、专利导航等机制", ["促进知识产权转移转化"]⟩
theorem rule_cfb2d66d102a_38 (x : Record) :
    review check_cfb2d66d102a_38 x = .missing ↔ gap check_cfb2d66d102a_38 x :=
  missing_iff check_cfb2d66d102a_38 x
example : tests check_cfb2d66d102a_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当制定完善人才住房保障办法，建立货币补贴与实物保障有序衔接、互为补充的人才住房保障体系。
并列两项任务
-/
def check_cfb2d66d102a_42 : Rule := ⟨"市、县（市、区）人民政府", "制定完善人才住房保障办法", "建立货币补贴与实物保障有序衔接、互为补充的人才住房保障体系", []⟩
theorem rule_cfb2d66d102a_42 (x : Record) :
    review check_cfb2d66d102a_42 x = .missing ↔ gap check_cfb2d66d102a_42 x :=
  missing_iff check_cfb2d66d102a_42 x
example : tests check_cfb2d66d102a_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当加大政策支持力度，支持引进人力资源服务机构，培育发展人力资源服务产业园、骨干企业和专业人才，推动人力资源服务业产业化、规模化发展。
并列四项任务
-/
def check_cfb2d66d102a_45 : Rule := ⟨"市、县（市、区）人民政府", "加大政策支持力度", "支持引进人力资源服务机构", ["培育发展人力资源服务产业园、骨干企业和专业人才", "推动人力资源服务业产业化、规模化发展"]⟩
theorem rule_cfb2d66d102a_45 (x : Record) :
    review check_cfb2d66d102a_45 x = .missing ↔ gap check_cfb2d66d102a_45 x :=
  missing_iff check_cfb2d66d102a_45 x
example : tests check_cfb2d66d102a_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第七条（节选）　工会、共青团、妇联、科协、社科联、文联等群团组织应当发挥各自优势，组织开展相关名人文化资源的保护利用工作。
并列两项任务
-/
def check_2a953d9968cd_7 : Rule := ⟨"工会、共青团、妇联、科协、社科联、文联等群团组织", "发挥各自优势", "组织开展相关名人文化资源的保护利用工作", []⟩
theorem rule_2a953d9968cd_7 (x : Record) :
    review check_2a953d9968cd_7 x = .missing ↔ gap check_2a953d9968cd_7 x :=
  missing_iff check_2a953d9968cd_7 x
example : tests check_2a953d9968cd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十二条（节选）　文化旅游、新闻出版、财政等部门应当建立文艺精品创作扶持机制，支持与本市名人文化资源相关的文艺作品的创作和传播。
并列两项任务
-/
def check_2a953d9968cd_22 : Rule := ⟨"文化旅游、新闻出版、财政等部门", "建立文艺精品创作扶持机制", "支持与本市名人文化资源相关的文艺作品的创作和传播", []⟩
theorem rule_2a953d9968cd_22 (x : Record) :
    review check_2a953d9968cd_22 x = .missing ↔ gap check_2a953d9968cd_22 x :=
  missing_iff check_2a953d9968cd_22 x
example : tests check_2a953d9968cd_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当推进名人文化资源保护利用与旅游融合发展，加强名人文化资源旅游景点建设，完善基础设施和公共文化服务，提升名人文化资源旅游品质。
并列四项任务
-/
def check_2a953d9968cd_25 : Rule := ⟨"市、县（市、区）人民政府", "推进名人文化资源保护利用与旅游融合发展", "加强名人文化资源旅游景点建设", ["完善基础设施和公共文化服务", "提升名人文化资源旅游品质"]⟩
theorem rule_2a953d9968cd_25 (x : Record) :
    review check_2a953d9968cd_25 x = .missing ↔ gap check_2a953d9968cd_25 x :=
  missing_iff check_2a953d9968cd_25 x
example : tests check_2a953d9968cd_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当加强区域交流合作与协作，加强名人文化资源调查研究、文艺创作、馆际交流、文化旅游等活动，推动名人文化资源保护利用协同发展。
并列三项任务
-/
def check_2a953d9968cd_27 : Rule := ⟨"市、县（市、区）人民政府", "加强区域交流合作与协作", "加强名人文化资源调查研究、文艺创作、馆际交流、文化旅游等活动", ["推动名人文化资源保护利用协同发展"]⟩
theorem rule_2a953d9968cd_27 (x : Record) :
    review check_2a953d9968cd_27 x = .missing ↔ gap check_2a953d9968cd_27 x :=
  missing_iff check_2a953d9968cd_27 x
example : tests check_2a953d9968cd_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十八条（节选）　市、县（市、区）人民政府以及名人文化资源保护利用有关部门应当建立名人文化资源保护利用多元投入机制，引导社会资金参与名人文化资源保护利用工作。
并列两项任务
-/
def check_2a953d9968cd_28 : Rule := ⟨"市、县（市、区）人民政府以及名人文化资源保护利用有关部门", "建立名人文化资源保护利用多元投入机制", "引导社会资金参与名人文化资源保护利用工作", []⟩
theorem rule_2a953d9968cd_28 (x : Record) :
    review check_2a953d9968cd_28 x = .missing ↔ gap check_2a953d9968cd_28 x :=
  missing_iff check_2a953d9968cd_28 x
example : tests check_2a953d9968cd_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第四十一条（节选）　市和县（市、区）人民政府应当组织制定完善城市轨道交通突发事件应急预案，建立应急处置联动机制，明确有关部门和单位的职责分工和处置要求，并定期开展联动应急演练。
并列四项任务
-/
def check_1cd8e404c84f_41 : Rule := ⟨"市和县（市、区）人民政府", "组织制定完善城市轨道交通突发事件应急预案", "建立应急处置联动机制", ["明确有关部门和单位的职责分工和处置要求", "并定期开展联动应急演练"]⟩
theorem rule_1cd8e404c84f_41 (x : Record) :
    review check_1cd8e404c84f_41 x = .missing ↔ gap check_1cd8e404c84f_41 x :=
  missing_iff check_1cd8e404c84f_41 x
example : tests check_1cd8e404c84f_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十五条（节选）　市和区、县（市）人民政府应当推广使用清洁能源，鼓励居民使用节能环保型炉灶。
并列两项任务
-/
def check_94a8a79196ed_15 : Rule := ⟨"市和区、县（市）人民政府", "推广使用清洁能源", "鼓励居民使用节能环保型炉灶", []⟩
theorem rule_94a8a79196ed_15 (x : Record) :
    review check_94a8a79196ed_15 x = .missing ↔ gap check_94a8a79196ed_15 x :=
  missing_iff check_94a8a79196ed_15 x
example : tests check_94a8a79196ed_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第二十四条（节选）　市、区人民政府应当加强黄酒酿制、石桥营造、越窑青瓷烧制、传统木船制作技艺和绍兴传统戏曲、水乡社戏等大运河沿线非物质文化遗产发掘、整理和研究，建设非物质文化遗产保护利用以及展示设施，组织大运河传统民俗节庆活动，传承弘扬优秀运河文化。
并列四项任务
-/
def check_635aa00eeb3c_24 : Rule := ⟨"市、区人民政府", "加强黄酒酿制、石桥营造、越窑青瓷烧制、传统木船制作技艺和绍兴传统戏曲、水乡社戏等大运河沿线非物质文化遗产发掘、整理和研究", "建设非物质文化遗产保护利用以及展示设施", ["组织大运河传统民俗节庆活动", "传承弘扬优秀运河文化"]⟩
theorem rule_635aa00eeb3c_24 (x : Record) :
    review check_635aa00eeb3c_24 x = .missing ↔ gap check_635aa00eeb3c_24 x :=
  missing_iff check_635aa00eeb3c_24 x
example : tests check_635aa00eeb3c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十条（节选）　市和县（市、区）人民政府应当整合医疗卫生、康复护理和养老服务资源，推进医养康养融合发展。
并列两项任务
-/
def check_289913d1a614_20 : Rule := ⟨"市和县（市、区）人民政府", "整合医疗卫生、康复护理和养老服务资源", "推进医养康养融合发展", []⟩
theorem rule_289913d1a614_20 (x : Record) :
    review check_289913d1a614_20 x = .missing ↔ gap check_289913d1a614_20 x :=
  missing_iff check_289913d1a614_20 x
example : tests check_289913d1a614_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十四条（节选）　市和县（市、区）人民政府应当制定和完善居家养老服务扶持政策，鼓励和支持医疗机构、养老机构和物业服务人、家政服务企业以及其他社会组织和个人参与居家养老服务。
并列两项任务
-/
def check_289913d1a614_24 : Rule := ⟨"市和县（市、区）人民政府", "制定和完善居家养老服务扶持政策", "鼓励和支持医疗机构、养老机构和物业服务人、家政服务企业以及其他社会组织和个人参与居家养老服务", []⟩
theorem rule_289913d1a614_24 (x : Record) :
    review check_289913d1a614_24 x = .missing ↔ gap check_289913d1a614_24 x :=
  missing_iff check_289913d1a614_24 x
example : tests check_289913d1a614_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十五条（节选）　市和县（市、区）人民政府应当加大对居家养老服务资金的投入，统筹安排各类养老服务补助资金，提高财政资金的使用效益。
并列三项任务
-/
def check_289913d1a614_25 : Rule := ⟨"市和县（市、区）人民政府", "加大对居家养老服务资金的投入", "统筹安排各类养老服务补助资金", ["提高财政资金的使用效益"]⟩
theorem rule_289913d1a614_25 (x : Record) :
    review check_289913d1a614_25 x = .missing ↔ gap check_289913d1a614_25 x :=
  missing_iff check_289913d1a614_25 x
example : tests check_289913d1a614_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第三十条（节选）　市和县（市、区）人民政府应当建立居家养老服务综合监管制度，制定居家养老服务监管责任清单，明确各相关职能部门的职责分工，督促落实居家养老的政策和措施。
并列四项任务
-/
def check_289913d1a614_30 : Rule := ⟨"市和县（市、区）人民政府", "建立居家养老服务综合监管制度", "制定居家养老服务监管责任清单", ["明确各相关职能部门的职责分工", "督促落实居家养老的政策和措施"]⟩
theorem rule_289913d1a614_30 (x : Record) :
    review check_289913d1a614_30 x = .missing ↔ gap check_289913d1a614_30 x :=
  missing_iff check_289913d1a614_30 x
example : tests check_289913d1a614_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第三十四条（节选）　市和县（市、区）人民政府应当建立健全养老服务领域分级应急管理机制，加强居家老年人突发事件的预报、预警和监测工作，强化居家养老的安全和应急保障。
并列三项任务
-/
def check_289913d1a614_34 : Rule := ⟨"市和县（市、区）人民政府", "建立健全养老服务领域分级应急管理机制", "加强居家老年人突发事件的预报、预警和监测工作", ["强化居家养老的安全和应急保障"]⟩
theorem rule_289913d1a614_34 (x : Record) :
    review check_289913d1a614_34 x = .missing ↔ gap check_289913d1a614_34 x :=
  missing_iff check_289913d1a614_34 x
example : tests check_289913d1a614_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第十八条（节选）　红十字会组织应当积极开展社会化救护培训，提升公民救护能力。
并列两项任务
-/
def check_77715e9478cf_18 : Rule := ⟨"红十字会组织", "积极开展社会化救护培训", "提升公民救护能力", []⟩
theorem rule_77715e9478cf_18 (x : Record) :
    review check_77715e9478cf_18 x = .missing ↔ gap check_77715e9478cf_18 x :=
  missing_iff check_77715e9478cf_18 x
example : tests check_77715e9478cf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第三十三条（节选）　市和区、县（市）精神文明建设工作指导机构应当建立文明程度指数测评制度，定期开展测评，公布测评结果。
并列三项任务
-/
def check_77715e9478cf_33 : Rule := ⟨"市和区、县（市）精神文明建设工作指导机构", "建立文明程度指数测评制度", "定期开展测评", ["公布测评结果"]⟩
theorem rule_77715e9478cf_33 (x : Record) :
    review check_77715e9478cf_33 x = .missing ↔ gap check_77715e9478cf_33 x :=
  missing_iff check_77715e9478cf_33 x
example : tests check_77715e9478cf_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第六条（节选）　市和县（市、区）人民政府及其有关部门、新闻单位应当加强水资源保护的宣传教育，普及水资源保护法律法规知识，提高公众参与水资源保护的意识和能力。
并列三项任务
-/
def check_28af1bb4ab61_6 : Rule := ⟨"市和县（市、区）人民政府及其有关部门、新闻单位", "加强水资源保护的宣传教育", "普及水资源保护法律法规知识", ["提高公众参与水资源保护的意识和能力"]⟩
theorem rule_28af1bb4ab61_6 (x : Record) :
    review check_28af1bb4ab61_6 x = .missing ↔ gap check_28af1bb4ab61_6 x :=
  missing_iff check_28af1bb4ab61_6 x
example : tests check_28af1bb4ab61_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十四条（节选）　市和县（市、区）人民政府应当采取截污、岸线整治、引水调水、渔业资源增殖放流等措施，实施水域保护和水环境治理。
并列两项任务
-/
def check_28af1bb4ab61_24 : Rule := ⟨"市和县（市、区）人民政府", "采取截污、岸线整治、引水调水、渔业资源增殖放流等措施", "实施水域保护和水环境治理", []⟩
theorem rule_28af1bb4ab61_24 (x : Record) :
    review check_28af1bb4ab61_24 x = .missing ↔ gap check_28af1bb4ab61_24 x :=
  missing_iff check_28af1bb4ab61_24 x
example : tests check_28af1bb4ab61_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十六条（节选）　市和县（市、区）人民政府应当加强对河流湿地、湖泊湿地、滩涂湿地、溪源湿地和高山湿地等重要水源涵养空间的保护，编制湿地保护规划，公布一般保护湿地名录，组织有关部门通过创建湿地公园、自然保护区等形式开展湿地保护和修复。
并列四项任务
-/
def check_28af1bb4ab61_26 : Rule := ⟨"市和县（市、区）人民政府", "加强对河流湿地、湖泊湿地、滩涂湿地、溪源湿地和高山湿地等重要水源涵养空间的保护", "编制湿地保护规划", ["公布一般保护湿地名录", "组织有关部门通过创建湿地公园、自然保护区等形式开展湿地保护和修复"]⟩
theorem rule_28af1bb4ab61_26 (x : Record) :
    review check_28af1bb4ab61_26 x = .missing ↔ gap check_28af1bb4ab61_26 x :=
  missing_iff check_28af1bb4ab61_26 x
example : tests check_28af1bb4ab61_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当完善浙东唐诗之路沿线交通、市政公用、生活服务、公共文化体育等基础设施，提升浙东古运河、鉴湖、曹娥江、剡溪和浣江等骨干水道的通航能力和景观功能，建设具有唐诗文化韵味的古道驿站、名山风景道和沿河、滨湖、环山、环岛诗路绿道。
并列三项任务
-/
def check_4f57cfc90048_24 : Rule := ⟨"市、县（市、区）人民政府", "完善浙东唐诗之路沿线交通、市政公用、生活服务、公共文化体育等基础设施", "提升浙东古运河、鉴湖、曹娥江、剡溪和浣江等骨干水道的通航能力和景观功能", ["建设具有唐诗文化韵味的古道驿站、名山风景道和沿河、滨湖、环山、环岛诗路绿道"]⟩
theorem rule_4f57cfc90048_24 (x : Record) :
    review check_4f57cfc90048_24 x = .missing ↔ gap check_4f57cfc90048_24 x :=
  missing_iff check_4f57cfc90048_24 x
example : tests check_4f57cfc90048_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当加强对具备传承基础和生产规模的传统工艺项目的扶持，优化文化产业空间布局，鼓励依托浙东唐诗之路文化创新制茶、酿酒、木雕、竹编、丝织、制瓷等传统技艺及其相关习俗的发展模式，提升浙东唐诗之路文化衍生产品开发能力。
并列四项任务
-/
def check_4f57cfc90048_27 : Rule := ⟨"市、县（市、区）人民政府", "加强对具备传承基础和生产规模的传统工艺项目的扶持", "优化文化产业空间布局", ["鼓励依托浙东唐诗之路文化创新制茶、酿酒、木雕、竹编、丝织、制瓷等传统技艺及其相关习俗的发展模式", "提升浙东唐诗之路文化衍生产品开发能力"]⟩
theorem rule_4f57cfc90048_27 (x : Record) :
    review check_4f57cfc90048_27 x = .missing ↔ gap check_4f57cfc90048_27 x :=
  missing_iff check_4f57cfc90048_27 x
example : tests check_4f57cfc90048_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四十二条（节选）　县（市、区）人民政府应当制定老旧小区物业整治改造计划，完善配套基础设施和公共服务设施，改善老旧小区综合环境和物业管理条件。
并列三项任务
-/
def check_c234ef54cf3c_42 : Rule := ⟨"县（市、区）人民政府", "制定老旧小区物业整治改造计划", "完善配套基础设施和公共服务设施", ["改善老旧小区综合环境和物业管理条件"]⟩
theorem rule_c234ef54cf3c_42 (x : Record) :
    review check_c234ef54cf3c_42 x = .missing ↔ gap check_c234ef54cf3c_42 x :=
  missing_iff check_c234ef54cf3c_42 x
example : tests check_c234ef54cf3c_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十一条（节选）　人民检察院应当加强对知识产权民事、行政、刑事诉讼的法律监督，建立线上知识产权检察服务点，开展全方位知识产权检察服务。
并列三项任务
-/
def check_aeebc9a1b2d1_11 : Rule := ⟨"人民检察院", "加强对知识产权民事、行政、刑事诉讼的法律监督", "建立线上知识产权检察服务点", ["开展全方位知识产权检察服务"]⟩
theorem rule_aeebc9a1b2d1_11 (x : Record) :
    review check_aeebc9a1b2d1_11 x = .missing ↔ gap check_aeebc9a1b2d1_11 x :=
  missing_iff check_aeebc9a1b2d1_11 x
example : tests check_aeebc9a1b2d1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十三条（节选）　网络平台经营者应当建立知识产权保护内部管理制度和侵权投诉快速反应机制，维护知识产权权利人合法权益。
并列两项任务
-/
def check_aeebc9a1b2d1_13 : Rule := ⟨"网络平台经营者", "建立知识产权保护内部管理制度和侵权投诉快速反应机制", "维护知识产权权利人合法权益", []⟩
theorem rule_aeebc9a1b2d1_13 (x : Record) :
    review check_aeebc9a1b2d1_13 x = .missing ↔ gap check_aeebc9a1b2d1_13 x :=
  missing_iff check_aeebc9a1b2d1_13 x
example : tests check_aeebc9a1b2d1_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强知识产权跨区域交流和协作，推进长三角地区知识产权保护和促进工作区域协同机制。
并列两项任务
-/
def check_aeebc9a1b2d1_15 : Rule := ⟨"市、县（市、区）人民政府", "加强知识产权跨区域交流和协作", "推进长三角地区知识产权保护和促进工作区域协同机制", []⟩
theorem rule_aeebc9a1b2d1_15 (x : Record) :
    review check_aeebc9a1b2d1_15 x = .missing ↔ gap check_aeebc9a1b2d1_15 x :=
  missing_iff check_aeebc9a1b2d1_15 x
example : tests check_aeebc9a1b2d1_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十九条（节选）　市、县（市、区）人民政府应当推进商标品牌建设，支持有关组织围绕区域特色产业申请注册集体商标、证明商标，培育企业品牌、产业集群品牌和区域公共品牌。
并列三项任务
-/
def check_aeebc9a1b2d1_19 : Rule := ⟨"市、县（市、区）人民政府", "推进商标品牌建设", "支持有关组织围绕区域特色产业申请注册集体商标、证明商标", ["培育企业品牌、产业集群品牌和区域公共品牌"]⟩
theorem rule_aeebc9a1b2d1_19 (x : Record) :
    review check_aeebc9a1b2d1_19 x = .missing ↔ gap check_aeebc9a1b2d1_19 x :=
  missing_iff check_aeebc9a1b2d1_19 x
example : tests check_aeebc9a1b2d1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当支持纺织花样、文化创意、时尚、软件、影视等领域著作权保护、促进与产业转化，推进作品自愿登记，建立著作权相关数据库。
并列三项任务
-/
def check_aeebc9a1b2d1_20 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "支持纺织花样、文化创意、时尚、软件、影视等领域著作权保护、促进与产业转化", "推进作品自愿登记", ["建立著作权相关数据库"]⟩
theorem rule_aeebc9a1b2d1_20 (x : Record) :
    review check_aeebc9a1b2d1_20 x = .missing ↔ gap check_aeebc9a1b2d1_20 x :=
  missing_iff check_aeebc9a1b2d1_20 x
example : tests check_aeebc9a1b2d1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当推动建立优质地理标志资源培育机制，建设黄酒、珍珠、茶叶、香榧、兰花等地理标志重点保护资源库。
并列两项任务
-/
def check_aeebc9a1b2d1_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推动建立优质地理标志资源培育机制", "建设黄酒、珍珠、茶叶、香榧、兰花等地理标志重点保护资源库", []⟩
theorem rule_aeebc9a1b2d1_21 (x : Record) :
    review check_aeebc9a1b2d1_21 x = .missing ↔ gap check_aeebc9a1b2d1_21 x :=
  missing_iff check_aeebc9a1b2d1_21 x
example : tests check_aeebc9a1b2d1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当推进知识产权权益分配改革，支持企业、高等院校、科研机构等建立以增加知识价值为导向的分配和激励机制，提升知识产权转移转化活力和实施效益。
并列三项任务
-/
def check_aeebc9a1b2d1_24 : Rule := ⟨"市、县（市、区）人民政府", "推进知识产权权益分配改革", "支持企业、高等院校、科研机构等建立以增加知识价值为导向的分配和激励机制", ["提升知识产权转移转化活力和实施效益"]⟩
theorem rule_aeebc9a1b2d1_24 (x : Record) :
    review check_aeebc9a1b2d1_24 x = .missing ↔ gap check_aeebc9a1b2d1_24 x :=
  missing_iff check_aeebc9a1b2d1_24 x
example : tests check_aeebc9a1b2d1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立健全知识产权公共服务体系，完善一站式知识产权公共服务供给机制，组织制定并实施知识产权公共服务清单、标准和规范。
并列三项任务
-/
def check_aeebc9a1b2d1_28 : Rule := ⟨"市、县（市、区）人民政府", "建立健全知识产权公共服务体系", "完善一站式知识产权公共服务供给机制", ["组织制定并实施知识产权公共服务清单、标准和规范"]⟩
theorem rule_aeebc9a1b2d1_28 (x : Record) :
    review check_aeebc9a1b2d1_28 x = .missing ↔ gap check_aeebc9a1b2d1_28 x :=
  missing_iff check_aeebc9a1b2d1_28 x
example : tests check_aeebc9a1b2d1_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十五条（节选）　市、县（市、区）人民政府及其教育主管部门应当推动学校戏曲通识教育，支持学校开设越剧课程，编写越剧教材，开展越剧普及教育活动。
并列四项任务
-/
def check_da67583dbcee_15 : Rule := ⟨"市、县（市、区）人民政府及其教育主管部门", "推动学校戏曲通识教育", "支持学校开设越剧课程", ["编写越剧教材", "开展越剧普及教育活动"]⟩
theorem rule_da67583dbcee_15 (x : Record) :
    review check_da67583dbcee_15 x = .missing ↔ gap check_da67583dbcee_15 x :=
  missing_iff check_da67583dbcee_15 x
example : tests check_da67583dbcee_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十九条（节选）　市、县（市、区）人民政府应当支持越剧表演团体建设和发展，深化体制机制改革，提高经营管理水平。
并列三项任务
-/
def check_da67583dbcee_19 : Rule := ⟨"市、县（市、区）人民政府", "支持越剧表演团体建设和发展", "深化体制机制改革", ["提高经营管理水平"]⟩
theorem rule_da67583dbcee_19 (x : Record) :
    review check_da67583dbcee_19 x = .missing ↔ gap check_da67583dbcee_19 x :=
  missing_iff check_da67583dbcee_19 x
example : tests check_da67583dbcee_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强交流平台建设，深化中国越剧艺术节、爱越小站联谊等模式，推动越剧相关的国内外文化交流和项目合作，提升越剧知名度。
并列四项任务
-/
def check_da67583dbcee_23 : Rule := ⟨"市、县（市、区）人民政府", "加强交流平台建设", "深化中国越剧艺术节、爱越小站联谊等模式", ["推动越剧相关的国内外文化交流和项目合作", "提升越剧知名度"]⟩
theorem rule_da67583dbcee_23 (x : Record) :
    review check_da67583dbcee_23 x = .missing ↔ gap check_da67583dbcee_23 x :=
  missing_iff check_da67583dbcee_23 x
example : tests check_da67583dbcee_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当探索创新越剧专业人员职称评价制度，制定越剧表演团体专业技术中级高级职称职数等激励政策。
并列两项任务
-/
def check_da67583dbcee_26 : Rule := ⟨"市、县（市、区）人民政府", "探索创新越剧专业人员职称评价制度", "制定越剧表演团体专业技术中级高级职称职数等激励政策", []⟩
theorem rule_da67583dbcee_26 (x : Record) :
    review check_da67583dbcee_26 x = .missing ↔ gap check_da67583dbcee_26 x :=
  missing_iff check_da67583dbcee_26 x
example : tests check_da67583dbcee_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立健全老字号创新发展的长效机制，支持老字号市场主体发展新技术新业态新模式，促进老字号改造升级。
并列三项任务
-/
def check_bb72ebc40a63_20 : Rule := ⟨"市、县（市、区）人民政府", "建立健全老字号创新发展的长效机制", "支持老字号市场主体发展新技术新业态新模式", ["促进老字号改造升级"]⟩
theorem rule_bb72ebc40a63_20 (x : Record) :
    review check_bb72ebc40a63_20 x = .missing ↔ gap check_bb72ebc40a63_20 x :=
  missing_iff check_bb72ebc40a63_20 x
example : tests check_bb72ebc40a63_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第二十四条（节选）　市、县（市、区）人民政府及相关部门应当引导老字号集聚展示发展，支持绍兴老字号市场主体在特色街区、商业中心、旅游景区和客运枢纽等开设门店、商业网点。
并列两项任务
-/
def check_bb72ebc40a63_24 : Rule := ⟨"市、县（市、区）人民政府及相关部门", "引导老字号集聚展示发展", "支持绍兴老字号市场主体在特色街区、商业中心、旅游景区和客运枢纽等开设门店、商业网点", []⟩
theorem rule_bb72ebc40a63_24 (x : Record) :
    review check_bb72ebc40a63_24 x = .missing ↔ gap check_bb72ebc40a63_24 x :=
  missing_iff check_bb72ebc40a63_24 x
example : tests check_bb72ebc40a63_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第十七条（节选）　市和县（市、区）人民政府应当支持绍兴黄酒生产企业与高等院校、科研机构合作，深化研发设计、生产制造、经营管理、市场服务等环节的数字化应用，加强对黄酒原料、酿造工艺、发酵机理、保健因子、食品安全等基础性研究，推进黄酒产业新技术、新工艺、新装备等研究和开发。
并列四项任务
-/
def check_6d4f9e0783da_17 : Rule := ⟨"市和县（市、区）人民政府", "支持绍兴黄酒生产企业与高等院校、科研机构合作", "深化研发设计、生产制造、经营管理、市场服务等环节的数字化应用", ["加强对黄酒原料、酿造工艺、发酵机理、保健因子、食品安全等基础性研究", "推进黄酒产业新技术、新工艺、新装备等研究和开发"]⟩
theorem rule_6d4f9e0783da_17 (x : Record) :
    review check_6d4f9e0783da_17 x = .missing ↔ gap check_6d4f9e0783da_17 x :=
  missing_iff check_6d4f9e0783da_17 x
example : tests check_6d4f9e0783da_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
