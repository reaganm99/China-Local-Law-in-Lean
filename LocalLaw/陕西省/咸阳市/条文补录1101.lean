import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第九条（节选）　市、库区周边县（市）工业和信息化行政主管部门应当实施与库区周边生态系统和资源环境承载能力相适应的工业和信息化领域的经济运行调控目标、政策和措施，统筹协调解决水库正常运行和所涉及行政区域的工业经济运行中的相关问题。
并列两项任务
-/
def check_02bd70752234_9 : Rule := ⟨"市、库区周边县（市）工业和信息化行政主管部门", "实施与库区周边生态系统和资源环境承载能力相适应的工业和信息化领域的经济运行调控目标、政策和措施", "统筹协调解决水库正常运行和所涉及行政区域的工业经济运行中的相关问题", []⟩
theorem rule_02bd70752234_9 (x : Record) :
    review check_02bd70752234_9 x = .missing ↔ gap check_02bd70752234_9 x :=
  missing_iff check_02bd70752234_9 x
example : tests check_02bd70752234_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十条（节选）　市、库区周边县（市）公安机关应当做好库区周边交通安全与交通秩序的管理工作，依法查处库区周边环境污染犯罪。
并列两项任务
-/
def check_02bd70752234_10 : Rule := ⟨"市、库区周边县（市）公安机关", "做好库区周边交通安全与交通秩序的管理工作", "依法查处库区周边环境污染犯罪", []⟩
theorem rule_02bd70752234_10 (x : Record) :
    review check_02bd70752234_10 x = .missing ↔ gap check_02bd70752234_10 x :=
  missing_iff check_02bd70752234_10 x
example : tests check_02bd70752234_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十六条（节选）　市、库区周边县（市）应急管理行政主管部门应当强化库区周边应急管理工作，指导公民、法人和其他组织应对安全生产类、自然灾害类等突发事件和综合防灾减灾救灾工作，组织指导协调安全生产类、自然灾害类应急救援工作。
并列三项任务
-/
def check_02bd70752234_16 : Rule := ⟨"市、库区周边县（市）应急管理行政主管部门", "强化库区周边应急管理工作", "指导公民、法人和其他组织应对安全生产类、自然灾害类等突发事件和综合防灾减灾救灾工作", ["组织指导协调安全生产类、自然灾害类应急救援工作"]⟩
theorem rule_02bd70752234_16 (x : Record) :
    review check_02bd70752234_16 x = .missing ↔ gap check_02bd70752234_16 x :=
  missing_iff check_02bd70752234_16 x
example : tests check_02bd70752234_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十八条（节选）　市、库区周边县（市）体育行政主管部门应当推进库区周边体育产业与健康、文化、旅游、养老、科技等融合发展，探索并推进库区周边水域普惠性涉水体育项目建设。
并列两项任务
-/
def check_02bd70752234_18 : Rule := ⟨"市、库区周边县（市）体育行政主管部门", "推进库区周边体育产业与健康、文化、旅游、养老、科技等融合发展", "探索并推进库区周边水域普惠性涉水体育项目建设", []⟩
theorem rule_02bd70752234_18 (x : Record) :
    review check_02bd70752234_18 x = .missing ↔ gap check_02bd70752234_18 x :=
  missing_iff check_02bd70752234_18 x
example : tests check_02bd70752234_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十四条（节选）　市、库区周边县（市）人民政府应当加强库区周边的管理和保护工作，保障财政资金投入。
并列两项任务
-/
def check_02bd70752234_24 : Rule := ⟨"市、库区周边县（市）人民政府", "加强库区周边的管理和保护工作", "保障财政资金投入", []⟩
theorem rule_02bd70752234_24 (x : Record) :
    review check_02bd70752234_24 x = .missing ↔ gap check_02bd70752234_24 x :=
  missing_iff check_02bd70752234_24 x
example : tests check_02bd70752234_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十九条（节选）　市、库区周边县（市）人民政府应当加强库区周边生态保护和高质量发展的宣传教育，探索建立库区周边生态文化宣传教育基地。
并列两项任务
-/
def check_02bd70752234_29 : Rule := ⟨"市、库区周边县（市）人民政府", "加强库区周边生态保护和高质量发展的宣传教育", "探索建立库区周边生态文化宣传教育基地", []⟩
theorem rule_02bd70752234_29 (x : Record) :
    review check_02bd70752234_29 x = .missing ↔ gap check_02bd70752234_29 x :=
  missing_iff check_02bd70752234_29 x
example : tests check_02bd70752234_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对校园周边交通安全治理工作的领导，完善校园周边交通安全治理工作机制，建立校园周边交通安全治理联席会议制度，统筹解决校园周边交通安全治理中的重大问题和重大事项。
并列四项任务
-/
def check_c9327c69fa52_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对校园周边交通安全治理工作的领导", "完善校园周边交通安全治理工作机制", ["建立校园周边交通安全治理联席会议制度", "统筹解决校园周边交通安全治理中的重大问题和重大事项"]⟩
theorem rule_c9327c69fa52_4 (x : Record) :
    review check_c9327c69fa52_4 x = .missing ↔ gap check_c9327c69fa52_4 x :=
  missing_iff check_c9327c69fa52_4 x
example : tests check_c9327c69fa52_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第四条（节选）　市人大常委会应当加强备案审查机构和队伍建设，探索完善备案审查制度机制和方式方法；
并列两项任务
-/
def check_3d27038124b3_4 : Rule := ⟨"市人大常委会", "加强备案审查机构和队伍建设", "探索完善备案审查制度机制和方式方法", []⟩
theorem rule_3d27038124b3_4 (x : Record) :
    review check_3d27038124b3_4 x = .missing ↔ gap check_3d27038124b3_4 x :=
  missing_iff check_3d27038124b3_4 x
example : tests check_3d27038124b3_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第三十条（节选）　市人大常委会应当推进备案审查信息化建设，规范电子备案审查的流程和程序，提高备案审查工作数字化、智能化水平。
并列三项任务
-/
def check_3d27038124b3_30 : Rule := ⟨"市人大常委会", "推进备案审查信息化建设", "规范电子备案审查的流程和程序", ["提高备案审查工作数字化、智能化水平"]⟩
theorem rule_3d27038124b3_30 (x : Record) :
    review check_3d27038124b3_30 x = .missing ↔ gap check_3d27038124b3_30 x :=
  missing_iff check_3d27038124b3_30 x
example : tests check_3d27038124b3_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十七条（节选）　市、县（市、区）人民政府及有关部门应当依法履行监管职责，建立公平、统一、公开、透明的监管制度。
并列两项任务
-/
def check_5ba6611f49a4_47 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "依法履行监管职责", "建立公平、统一、公开、透明的监管制度", []⟩
theorem rule_5ba6611f49a4_47 (x : Record) :
    review check_5ba6611f49a4_47 x = .missing ↔ gap check_5ba6611f49a4_47 x :=
  missing_iff check_5ba6611f49a4_47 x
example : tests check_5ba6611f49a4_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对中医药发展工作的组织领导，建立健全中医药工作联席会议制度，强化部门间协调配合，统筹推进中医药高质量发展。
并列四项任务
-/
def check_40391aadfa6d_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对中医药发展工作的组织领导", "建立健全中医药工作联席会议制度", ["强化部门间协调配合", "统筹推进中医药高质量发展"]⟩
theorem rule_40391aadfa6d_3 (x : Record) :
    review check_40391aadfa6d_3 x = .missing ↔ gap check_40391aadfa6d_3 x :=
  missing_iff check_40391aadfa6d_3 x
example : tests check_40391aadfa6d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文节选
第十条（节选）　科学技术、工业和信息化、卫生健康等主管部门应当推动人工智能与中药产业、中医医疗服务、人才培养、科技创新、文化传播和对外交流合作相结合，提升中医药信息化水平。
并列两项任务
-/
def check_40391aadfa6d_10 : Rule := ⟨"科学技术、工业和信息化、卫生健康等主管部门", "推动人工智能与中药产业、中医医疗服务、人才培养、科技创新、文化传播和对外交流合作相结合", "提升中医药信息化水平", []⟩
theorem rule_40391aadfa6d_10 (x : Record) :
    review check_40391aadfa6d_10 x = .missing ↔ gap check_40391aadfa6d_10 x :=
  missing_iff check_40391aadfa6d_10 x
example : tests check_40391aadfa6d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当支持学会、研究会等科技社团利用智力资源服务企业转型升级，推动科技成果转化。
并列两项任务
-/
def check_736701d5a470_10 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "支持学会、研究会等科技社团利用智力资源服务企业转型升级", "推动科技成果转化", []⟩
theorem rule_736701d5a470_10 (x : Record) :
    review check_736701d5a470_10 x = .missing ↔ gap check_736701d5a470_10 x :=
  missing_iff check_736701d5a470_10 x
example : tests check_736701d5a470_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当制定中医农业发展规划，保护道地药材知识产权。
并列两项任务
-/
def check_736701d5a470_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "制定中医农业发展规划", "保护道地药材知识产权", []⟩
theorem rule_736701d5a470_25 (x : Record) :
    review check_736701d5a470_25 x = .missing ↔ gap check_736701d5a470_25 x :=
  missing_iff check_736701d5a470_25 x
example : tests check_736701d5a470_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当推动建立符合科技型企业特点的科技金融服务体系，支持商业银行、融资担保机构、保险机构、信托机构、股权投资机构等创新金融产品，开展股权投资、债权融资、科技保险以及知识产权质押、知识价值信用贷款等科技金融服务。
并列三项任务
-/
def check_736701d5a470_36 : Rule := ⟨"市、县（市、区）人民政府", "推动建立符合科技型企业特点的科技金融服务体系", "支持商业银行、融资担保机构、保险机构、信托机构、股权投资机构等创新金融产品", ["开展股权投资、债权融资、科技保险以及知识产权质押、知识价值信用贷款等科技金融服务"]⟩
theorem rule_736701d5a470_36 (x : Record) :
    review check_736701d5a470_36 x = .missing ↔ gap check_736701d5a470_36 x :=
  missing_iff check_736701d5a470_36 x
example : tests check_736701d5a470_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十二条（节选）　市、县（市、区）人民政府科学技术主管部门应当完善科研诚信和科技伦理的管理制度，加强科技成果转化活动涉及的诚信管理和伦理审查。
并列两项任务
-/
def check_736701d5a470_42 : Rule := ⟨"市、县（市、区）人民政府科学技术主管部门", "完善科研诚信和科技伦理的管理制度", "加强科技成果转化活动涉及的诚信管理和伦理审查", []⟩
theorem rule_736701d5a470_42 (x : Record) :
    review check_736701d5a470_42 x = .missing ↔ gap check_736701d5a470_42 x :=
  missing_iff check_736701d5a470_42 x
example : tests check_736701d5a470_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
并列两项任务
-/
def check_6cb0dcf265d9_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "发挥在地方立法工作中的主导作用", []⟩
theorem rule_6cb0dcf265d9_5 (x : Record) :
    review check_6cb0dcf265d9_5 x = .missing ↔ gap check_6cb0dcf265d9_5 x :=
  missing_iff check_6cb0dcf265d9_5 x
example : tests check_6cb0dcf265d9_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强大气环境保护宣传，鼓励社会团体、学校、新闻媒体、群众性自治组织等普及大气环境保护的科学知识，倡导文明、节约、低碳、绿色的消费习惯和生活方式。
并列三项任务
-/
def check_56768805f4ca_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强大气环境保护宣传", "鼓励社会团体、学校、新闻媒体、群众性自治组织等普及大气环境保护的科学知识", ["倡导文明、节约、低碳、绿色的消费习惯和生活方式"]⟩
theorem rule_56768805f4ca_8 (x : Record) :
    review check_56768805f4ca_8 x = .missing ↔ gap check_56768805f4ca_8 x :=
  missing_iff check_56768805f4ca_8 x
example : tests check_56768805f4ca_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第二十二条（节选）　咸阳市人民政府、彬州市人民政府应当加强文物保护信息化建设，支持大佛寺石窟保护管理机构建立大佛寺石窟数据库，运用现代科技手段实施数字化展示和传播，宣传大佛寺石窟的优秀历史文化。
并列四项任务
-/
def check_09534db470f8_22 : Rule := ⟨"咸阳市人民政府、彬州市人民政府", "加强文物保护信息化建设", "支持大佛寺石窟保护管理机构建立大佛寺石窟数据库", ["运用现代科技手段实施数字化展示和传播", "宣传大佛寺石窟的优秀历史文化"]⟩
theorem rule_09534db470f8_22 (x : Record) :
    review check_09534db470f8_22 x = .missing ↔ gap check_09534db470f8_22 x :=
  missing_iff check_09534db470f8_22 x
example : tests check_09534db470f8_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第五条（节选）　县（市、区）、镇人民政府应当加强农村生活垃圾分类管理工作，保护和改善农村人居环境。
并列两项任务
-/
def check_ae5fe15a34b6_5 : Rule := ⟨"县（市、区）、镇人民政府", "加强农村生活垃圾分类管理工作", "保护和改善农村人居环境", []⟩
theorem rule_ae5fe15a34b6_5 (x : Record) :
    review check_ae5fe15a34b6_5 x = .missing ↔ gap check_ae5fe15a34b6_5 x :=
  missing_iff check_ae5fe15a34b6_5 x
example : tests check_ae5fe15a34b6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全生活垃圾分类工作协调机制，加强和统筹协调生活垃圾分类管理工作。
并列两项任务
-/
def check_ae5fe15a34b6_7 : Rule := ⟨"市、县（市、区）人民政府", "建立健全生活垃圾分类工作协调机制", "加强和统筹协调生活垃圾分类管理工作", []⟩
theorem rule_ae5fe15a34b6_7 (x : Record) :
    review check_ae5fe15a34b6_7 x = .missing ↔ gap check_ae5fe15a34b6_7 x :=
  missing_iff check_ae5fe15a34b6_7 x
example : tests check_ae5fe15a34b6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第九条（节选）　本市各级人民政府及其有关部门和工会、共青团、妇联、科协等组织应当采取有效措施，加强对生活垃圾源头减量和分类管理的宣传。
并列两项任务
-/
def check_ae5fe15a34b6_9 : Rule := ⟨"本市各级人民政府及其有关部门和工会、共青团、妇联、科协等组织", "采取有效措施", "加强对生活垃圾源头减量和分类管理的宣传", []⟩
theorem rule_ae5fe15a34b6_9 (x : Record) :
    review check_ae5fe15a34b6_9 x = .missing ↔ gap check_ae5fe15a34b6_9 x :=
  missing_iff check_ae5fe15a34b6_9 x
example : tests check_ae5fe15a34b6_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十三条（节选）　市、县（市、区）人民政府应当制定政策支持与生活垃圾分类相关的科技创新，推动生活垃圾源头减量、无害化处理以及再生回收利用等新技术、新工艺、新材料、新装备的引进、研发与应用。
并列两项任务
-/
def check_ae5fe15a34b6_13 : Rule := ⟨"市、县（市、区）人民政府", "制定政策支持与生活垃圾分类相关的科技创新", "推动生活垃圾源头减量、无害化处理以及再生回收利用等新技术、新工艺、新材料、新装备的引进、研发与应用", []⟩
theorem rule_ae5fe15a34b6_13 (x : Record) :
    review check_ae5fe15a34b6_13 x = .missing ↔ gap check_ae5fe15a34b6_13 x :=
  missing_iff check_ae5fe15a34b6_13 x
example : tests check_ae5fe15a34b6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第四十条（节选）　环境卫生主管部门应当加强对生活垃圾分类宣传员、指导员、督导员的培训，提高生活垃圾分类宣传员、指导员、督导员的业务能力。
并列两项任务
-/
def check_ae5fe15a34b6_40 : Rule := ⟨"环境卫生主管部门", "加强对生活垃圾分类宣传员、指导员、督导员的培训", "提高生活垃圾分类宣传员、指导员、督导员的业务能力", []⟩
theorem rule_ae5fe15a34b6_40 (x : Record) :
    review check_ae5fe15a34b6_40 x = .missing ↔ gap check_ae5fe15a34b6_40 x :=
  missing_iff check_ae5fe15a34b6_40 x
example : tests check_ae5fe15a34b6_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当建立健全激励机制，加大对秸秆综合利用的支持力度，制定、落实秸秆综合利用的财政、投资、土地、运输、价格等政策措施，引导和扶持农业生产经营组织、其他组织和个人参与实施秸秆综合利用项目。
并列四项任务
-/
def check_c3614a2155ae_12 : Rule := ⟨"市、县（市、区）人民政府", "建立健全激励机制", "加大对秸秆综合利用的支持力度", ["制定、落实秸秆综合利用的财政、投资、土地、运输、价格等政策措施", "引导和扶持农业生产经营组织、其他组织和个人参与实施秸秆综合利用项目"]⟩
theorem rule_c3614a2155ae_12 (x : Record) :
    review check_c3614a2155ae_12 x = .missing ↔ gap check_c3614a2155ae_12 x :=
  missing_iff check_c3614a2155ae_12 x
example : tests check_c3614a2155ae_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织建立秸秆露天焚烧信息化监测管理体系，运用卫星遥感、无人机巡查、视频监控等科技手段，提高监管能力。
并列三项任务
-/
def check_c3614a2155ae_13 : Rule := ⟨"市、县（市、区）人民政府", "组织建立秸秆露天焚烧信息化监测管理体系", "运用卫星遥感、无人机巡查、视频监控等科技手段", ["提高监管能力"]⟩
theorem rule_c3614a2155ae_13 (x : Record) :
    review check_c3614a2155ae_13 x = .missing ↔ gap check_c3614a2155ae_13 x :=
  missing_iff check_c3614a2155ae_13 x
example : tests check_c3614a2155ae_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当加强秸秆露天焚烧管理的宣传教育，普及秸秆综合利用知识。
并列两项任务
-/
def check_c3614a2155ae_14 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强秸秆露天焚烧管理的宣传教育", "普及秸秆综合利用知识", []⟩
theorem rule_c3614a2155ae_14 (x : Record) :
    review check_c3614a2155ae_14 x = .missing ↔ gap check_c3614a2155ae_14 x :=
  missing_iff check_c3614a2155ae_14 x
example : tests check_c3614a2155ae_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
