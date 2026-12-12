import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。
并列三项任务
-/
def check_ddab9aed31ca_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "健全地方立法工作机制", ["发挥在地方立法工作中的主导作用"]⟩
theorem rule_ddab9aed31ca_5 (x : Record) :
    review check_ddab9aed31ca_5 x = .missing ↔ gap check_ddab9aed31ca_5 x :=
  missing_iff check_ddab9aed31ca_5 x
example : tests check_ddab9aed31ca_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第六条（节选）　市、县（市、区）人民政府及其环境卫生主管部门和镇人民政府应当开展环境卫生事业的科学技术研究，促进信息技术、数字技术、人工智能技术等的应用，改善环境卫生劳动作业条件，提高环境卫生水平。
并列四项任务
-/
def check_58291c31fa99_6 : Rule := ⟨"市、县（市、区）人民政府及其环境卫生主管部门和镇人民政府", "开展环境卫生事业的科学技术研究", "促进信息技术、数字技术、人工智能技术等的应用", ["改善环境卫生劳动作业条件", "提高环境卫生水平"]⟩
theorem rule_58291c31fa99_6 (x : Record) :
    review check_58291c31fa99_6 x = .missing ↔ gap check_58291c31fa99_6 x :=
  missing_iff check_58291c31fa99_6 x
example : tests check_58291c31fa99_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第八条（节选）　市、县（市、区）人民政府及其环境卫生主管部门和镇人民政府应当加强环境卫生法律、法规和科学知识的宣传，鼓励基层群众性自治组织、社会组织和环境卫生志愿者开展宣传工作，提高公民的环境卫生意识。
并列三项任务
-/
def check_58291c31fa99_8 : Rule := ⟨"市、县（市、区）人民政府及其环境卫生主管部门和镇人民政府", "加强环境卫生法律、法规和科学知识的宣传", "鼓励基层群众性自治组织、社会组织和环境卫生志愿者开展宣传工作", ["提高公民的环境卫生意识"]⟩
theorem rule_58291c31fa99_8 (x : Record) :
    review check_58291c31fa99_8 x = .missing ↔ gap check_58291c31fa99_8 x :=
  missing_iff check_58291c31fa99_8 x
example : tests check_58291c31fa99_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第六条（节选）　市、县（市、区）人民政府及相关主管部门应当加强扬尘污染防治的宣传教育，普及扬尘污染防治的法律法规和科学知识，提高公众扬尘污染防治意识。
并列三项任务
-/
def check_c17c298c4dee_6 : Rule := ⟨"市、县（市、区）人民政府及相关主管部门", "加强扬尘污染防治的宣传教育", "普及扬尘污染防治的法律法规和科学知识", ["提高公众扬尘污染防治意识"]⟩
theorem rule_c17c298c4dee_6 (x : Record) :
    review check_c17c298c4dee_6 x = .missing ↔ gap check_c17c298c4dee_6 x :=
  missing_iff check_c17c298c4dee_6 x
example : tests check_c17c298c4dee_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立举报制度，公布统一的举报电话、电子邮箱等信息。
并列两项任务
-/
def check_c17c298c4dee_11 : Rule := ⟨"市、县（市、区）人民政府", "建立举报制度", "公布统一的举报电话、电子邮箱等信息", []⟩
theorem rule_c17c298c4dee_11 (x : Record) :
    review check_c17c298c4dee_11 x = .missing ↔ gap check_c17c298c4dee_11 x :=
  missing_iff check_c17c298c4dee_11 x
example : tests check_c17c298c4dee_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第六条（节选）　国家机关、企业事业单位、人民团体和其他组织应当发挥各自的职能作用，做好文明行为促进工作。
并列两项任务
-/
def check_e047652abb26_6 : Rule := ⟨"国家机关、企业事业单位、人民团体和其他组织", "发挥各自的职能作用", "做好文明行为促进工作", []⟩
theorem rule_e047652abb26_6 (x : Record) :
    review check_e047652abb26_6 x = .missing ↔ gap check_e047652abb26_6 x :=
  missing_iff check_e047652abb26_6 x
example : tests check_e047652abb26_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门、精神文明建设指导委员会工作机构应当组织开展文明城市、文明村镇、文明单位、文明社区、文明家庭、文明校园等群众性精神文明创建活动，引导和促进文明行为。
并列两项任务
-/
def check_e047652abb26_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、精神文明建设指导委员会工作机构", "组织开展文明城市、文明村镇、文明单位、文明社区、文明家庭、文明校园等群众性精神文明创建活动", "引导和促进文明行为", []⟩
theorem rule_e047652abb26_24 (x : Record) :
    review check_e047652abb26_24 x = .missing ↔ gap check_e047652abb26_24 x :=
  missing_iff check_e047652abb26_24 x
example : tests check_e047652abb26_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第二十九条（节选）　全市各级政务服务、公共服务的窗口单位应当制定服务标准，落实便民措施，公开服务承诺，公示办事流程和指南，建立政务服务评价制度和投诉处理机制，提供文明优质服务；
并列六项任务
-/
def check_e047652abb26_29 : Rule := ⟨"全市各级政务服务、公共服务的窗口单位", "制定服务标准", "落实便民措施", ["公开服务承诺", "公示办事流程和指南", "建立政务服务评价制度和投诉处理机制", "提供文明优质服务"]⟩
theorem rule_e047652abb26_29 (x : Record) :
    review check_e047652abb26_29 x = .missing ↔ gap check_e047652abb26_29 x :=
  missing_iff check_e047652abb26_29 x
example : tests check_e047652abb26_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关执法部门应当建立查处不文明行为的执法信息共享机制和执法合作机制，规范执法行为，改进执法方式，推进文明执法，提高执法效能。
并列五项任务
-/
def check_e047652abb26_30 : Rule := ⟨"市、县（市、区）人民政府及其有关执法部门", "建立查处不文明行为的执法信息共享机制和执法合作机制", "规范执法行为", ["改进执法方式", "推进文明执法", "提高执法效能"]⟩
theorem rule_e047652abb26_30 (x : Record) :
    review check_e047652abb26_30 x = .missing ↔ gap check_e047652abb26_30 x :=
  missing_iff check_e047652abb26_30 x
example : tests check_e047652abb26_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其相关部门应当加强文明行为宣传教育，普及文明行为规范，引导全社会提高文明行为意识。
并列三项任务
-/
def check_e047652abb26_33 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", "加强文明行为宣传教育", "普及文明行为规范", ["引导全社会提高文明行为意识"]⟩
theorem rule_e047652abb26_33 (x : Record) :
    review check_e047652abb26_33 x = .missing ↔ gap check_e047652abb26_33 x :=
  missing_iff check_e047652abb26_33 x
example : tests check_e047652abb26_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织对本行政区域内无定河流域入河排污口开展排查整治，明确责任主体，实施分类管理。
并列三项任务
-/
def check_4454751c6179_21 : Rule := ⟨"市、县（市、区）人民政府", "组织对本行政区域内无定河流域入河排污口开展排查整治", "明确责任主体", ["实施分类管理"]⟩
theorem rule_4454751c6179_21 (x : Record) :
    review check_4454751c6179_21 x = .missing ↔ gap check_4454751c6179_21 x :=
  missing_iff check_4454751c6179_21 x
example : tests check_4454751c6179_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织应当加强生活垃圾减量化、资源化、无害化的宣传教育，普及生活垃圾分类知识，倡导绿色低碳的生活方式。
并列三项任务
-/
def check_470d261d03ac_8 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织", "加强生活垃圾减量化、资源化、无害化的宣传教育", "普及生活垃圾分类知识", ["倡导绿色低碳的生活方式"]⟩
theorem rule_470d261d03ac_8 (x : Record) :
    review check_470d261d03ac_8 x = .missing ↔ gap check_470d261d03ac_8 x :=
  missing_iff check_470d261d03ac_8 x
example : tests check_470d261d03ac_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第九条（节选）　市、靖边县人民政府应当建立健全人才培养、使用、评价和激励机制，加强考古、研究、保护修复、陈列展览、文化创意等专业人才的培养和引进。
并列两项任务
-/
def check_e57a31b82af3_9 : Rule := ⟨"市、靖边县人民政府", "建立健全人才培养、使用、评价和激励机制", "加强考古、研究、保护修复、陈列展览、文化创意等专业人才的培养和引进", []⟩
theorem rule_e57a31b82af3_9 (x : Record) :
    review check_e57a31b82af3_9 x = .missing ↔ gap check_e57a31b82af3_9 x :=
  missing_iff check_e57a31b82af3_9 x
example : tests check_e57a31b82af3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全节约用水投入机制，构建多元化投融资渠道，引导、鼓励社会资本投入节约用水工作；
并列三项任务
-/
def check_749cf656eb43_6 : Rule := ⟨"市、县（市、区）人民政府", "建立健全节约用水投入机制", "构建多元化投融资渠道", ["引导、鼓励社会资本投入节约用水工作"]⟩
theorem rule_749cf656eb43_6 (x : Record) :
    review check_749cf656eb43_6 x = .missing ↔ gap check_749cf656eb43_6 x :=
  missing_iff check_749cf656eb43_6 x
example : tests check_749cf656eb43_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强陕北民歌保护传承发展与农业、文化、旅游、体育等产业融合发展，推动陕北民歌创造性转化、创新性发展。
并列两项任务
-/
def check_ec45eede29ec_25 : Rule := ⟨"市、县（市、区）人民政府", "加强陕北民歌保护传承发展与农业、文化、旅游、体育等产业融合发展", "推动陕北民歌创造性转化、创新性发展", []⟩
theorem rule_ec45eede29ec_25 (x : Record) :
    review check_ec45eede29ec_25 x = .missing ↔ gap check_ec45eede29ec_25 x :=
  missing_iff check_ec45eede29ec_25 x
example : tests check_ec45eede29ec_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
原文节选
第二十八条（节选）　文化和旅游、市场监督管理等部门应当加强对陕北民歌演出市场、演出内容的监督管理，保障陕北民歌演出市场健康有序发展。
并列两项任务
-/
def check_ec45eede29ec_28 : Rule := ⟨"文化和旅游、市场监督管理等部门", "加强对陕北民歌演出市场、演出内容的监督管理", "保障陕北民歌演出市场健康有序发展", []⟩
theorem rule_ec45eede29ec_28 (x : Record) :
    review check_ec45eede29ec_28 x = .missing ↔ gap check_ec45eede29ec_28 x :=
  missing_iff check_ec45eede29ec_28 x
example : tests check_ec45eede29ec_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
