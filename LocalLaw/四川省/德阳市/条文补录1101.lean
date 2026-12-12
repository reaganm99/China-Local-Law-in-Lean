import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第十一条（节选）　市和区（市、县）人民政府及其有关部门应当建立政府、银行间的信息推送、联动办理机制，推动公共信息平台的建立；
并列两项任务
-/
def check_493a3e7989c6_11 : Rule := ⟨"市和区（市、县）人民政府及其有关部门", "建立政府、银行间的信息推送、联动办理机制", "推动公共信息平台的建立", []⟩
theorem rule_493a3e7989c6_11 (x : Record) :
    review check_493a3e7989c6_11 x = .missing ↔ gap check_493a3e7989c6_11 x :=
  missing_iff check_493a3e7989c6_11 x
example : tests check_493a3e7989c6_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第十三条（节选）　市和区（市、县）人民政府及其有关部门应当加大对科技型企业和高新技术企业金融支持力度，引导新型研发机构、科技企业孵化器、众创空间等各类创新创业载体提质增效。
并列两项任务
-/
def check_493a3e7989c6_13 : Rule := ⟨"市和区（市、县）人民政府及其有关部门", "加大对科技型企业和高新技术企业金融支持力度", "引导新型研发机构、科技企业孵化器、众创空间等各类创新创业载体提质增效", []⟩
theorem rule_493a3e7989c6_13 (x : Record) :
    review check_493a3e7989c6_13 x = .missing ↔ gap check_493a3e7989c6_13 x :=
  missing_iff check_493a3e7989c6_13 x
example : tests check_493a3e7989c6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十二条（节选）　本市有关国家机关应当健全信用修复机制，规范失信信息修复的条件、标准、流程等要素，鼓励有关失信主体自我纠错。
并列三项任务
-/
def check_493a3e7989c6_22 : Rule := ⟨"本市有关国家机关", "健全信用修复机制", "规范失信信息修复的条件、标准、流程等要素", ["鼓励有关失信主体自我纠错"]⟩
theorem rule_493a3e7989c6_22 (x : Record) :
    review check_493a3e7989c6_22 x = .missing ↔ gap check_493a3e7989c6_22 x :=
  missing_iff check_493a3e7989c6_22 x
example : tests check_493a3e7989c6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十四条（节选）　市和区（市、县）人民政府应当发挥政府引导作用，加强产业聚集、集群发展，支持产业补链、延链、强链，推进产业链、供应链现代化发展。
并列四项任务
-/
def check_493a3e7989c6_24 : Rule := ⟨"市和区（市、县）人民政府", "发挥政府引导作用", "加强产业聚集、集群发展", ["支持产业补链、延链、强链", "推进产业链、供应链现代化发展"]⟩
theorem rule_493a3e7989c6_24 (x : Record) :
    review check_493a3e7989c6_24 x = .missing ↔ gap check_493a3e7989c6_24 x :=
  missing_iff check_493a3e7989c6_24 x
example : tests check_493a3e7989c6_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第二十五条（节选）　市和区（市、县）人民政府及其有关部门应当支持综合保税区、保税物流中心等口岸开放平台建设，促进跨境贸易自由化、便利化。
并列两项任务
-/
def check_493a3e7989c6_25 : Rule := ⟨"市和区（市、县）人民政府及其有关部门", "支持综合保税区、保税物流中心等口岸开放平台建设", "促进跨境贸易自由化、便利化", []⟩
theorem rule_493a3e7989c6_25 (x : Record) :
    review check_493a3e7989c6_25 x = .missing ↔ gap check_493a3e7989c6_25 x :=
  missing_iff check_493a3e7989c6_25 x
example : tests check_493a3e7989c6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第六条（节选）　德阳市人民政府应当建立华强沟水库饮用水水源保护生态补偿机制，促进饮用水水源保护区和其他地区协调发展。
并列两项任务
-/
def check_423f8109b586_6 : Rule := ⟨"德阳市人民政府", "建立华强沟水库饮用水水源保护生态补偿机制", "促进饮用水水源保护区和其他地区协调发展", []⟩
theorem rule_423f8109b586_6 (x : Record) :
    review check_423f8109b586_6 x = .missing ↔ gap check_423f8109b586_6 x :=
  missing_iff check_423f8109b586_6 x
example : tests check_423f8109b586_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当统筹规划建设城市应急避难场所，完善突发事件应急处理机制，做好应对自然灾害、事故灾难、公共卫生、社会安全等突发事件的准备，保障公共安全。
并列四项任务
-/
def check_44fc5c5e9d0f_24 : Rule := ⟨"市、县（市、区）人民政府", "统筹规划建设城市应急避难场所", "完善突发事件应急处理机制", ["做好应对自然灾害、事故灾难、公共卫生、社会安全等突发事件的准备", "保障公共安全"]⟩
theorem rule_44fc5c5e9d0f_24 (x : Record) :
    review check_44fc5c5e9d0f_24 x = .missing ↔ gap check_44fc5c5e9d0f_24 x :=
  missing_iff check_44fc5c5e9d0f_24 x
example : tests check_44fc5c5e9d0f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第五条（节选）　市和区（市、县）人民政府应当优化调整产业、能源、运输结构和布局，发展新能源、新材料、清洁能源装备制造等战略性新兴产业，支持传统行业清洁化、循环化、低碳化改造；
并列三项任务
-/
def check_2f28138581ab_5 : Rule := ⟨"市和区（市、县）人民政府", "优化调整产业、能源、运输结构和布局", "发展新能源、新材料、清洁能源装备制造等战略性新兴产业", ["支持传统行业清洁化、循环化、低碳化改造"]⟩
theorem rule_2f28138581ab_5 (x : Record) :
    review check_2f28138581ab_5 x = .missing ↔ gap check_2f28138581ab_5 x :=
  missing_iff check_2f28138581ab_5 x
example : tests check_2f28138581ab_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十一条（节选）　市、县（市、区）人民政府及有关部门应当整合公共服务资源，建设新时代文明实践中心（所、站）、市民学校等平台，推动开展文明实践活动，培育具有地方特色的文明品牌。
并列四项任务
-/
def check_75944c281c74_31 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "整合公共服务资源", "建设新时代文明实践中心（所、站）、市民学校等平台", ["推动开展文明实践活动", "培育具有地方特色的文明品牌"]⟩
theorem rule_75944c281c74_31 (x : Record) :
    review check_75944c281c74_31 x = .missing ↔ gap check_75944c281c74_31 x :=
  missing_iff check_75944c281c74_31 x
example : tests check_75944c281c74_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第三条（节选）　居民委员会应当依法履行基层群众性自治组织职责，协助人民政府及其派出机关做好社区治理工作。
并列两项任务
-/
def check_62f0ed91e0b8_3 : Rule := ⟨"居民委员会", "依法履行基层群众性自治组织职责", "协助人民政府及其派出机关做好社区治理工作", []⟩
theorem rule_62f0ed91e0b8_3 (x : Record) :
    review check_62f0ed91e0b8_3 x = .missing ↔ gap check_62f0ed91e0b8_3 x :=
  missing_iff check_62f0ed91e0b8_3 x
example : tests check_62f0ed91e0b8_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第六条（节选）　市、县（市、区）人民政府应当完善公共法律服务体系，加强公共法律服务平台建设，开展法治宣传教育，培育社区法治文化，引导和支持社区居民运用法治方式表达诉求，依法维护合法权益。
并列六项任务
-/
def check_62f0ed91e0b8_6 : Rule := ⟨"市、县（市、区）人民政府", "完善公共法律服务体系", "加强公共法律服务平台建设", ["开展法治宣传教育", "培育社区法治文化", "引导和支持社区居民运用法治方式表达诉求", "依法维护合法权益"]⟩
theorem rule_62f0ed91e0b8_6 (x : Record) :
    review check_62f0ed91e0b8_6 x = .missing ↔ gap check_62f0ed91e0b8_6 x :=
  missing_iff check_62f0ed91e0b8_6 x
example : tests check_62f0ed91e0b8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第八条（节选）　市、县（市、区）人民政府应当统筹推进智慧社区基础设施、综合信息平台和应用终端建设，加快人工智能、大数据、区块链等信息技术与社区治理融合。
并列两项任务
-/
def check_62f0ed91e0b8_8 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进智慧社区基础设施、综合信息平台和应用终端建设", "加快人工智能、大数据、区块链等信息技术与社区治理融合", []⟩
theorem rule_62f0ed91e0b8_8 (x : Record) :
    review check_62f0ed91e0b8_8 x = .missing ↔ gap check_62f0ed91e0b8_8 x :=
  missing_iff check_62f0ed91e0b8_8 x
example : tests check_62f0ed91e0b8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当创新社区与社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制，推动社区治理水平提升。
并列两项任务
-/
def check_62f0ed91e0b8_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "创新社区与社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制", "推动社区治理水平提升", []⟩
theorem rule_62f0ed91e0b8_9 (x : Record) :
    review check_62f0ed91e0b8_9 x = .missing ↔ gap check_62f0ed91e0b8_9 x :=
  missing_iff check_62f0ed91e0b8_9 x
example : tests check_62f0ed91e0b8_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十条（节选）　县（市、区）人民政府应当编制社区权责事项清单，建立清单外事项准入制度。
并列两项任务
-/
def check_62f0ed91e0b8_10 : Rule := ⟨"县（市、区）人民政府", "编制社区权责事项清单", "建立清单外事项准入制度", []⟩
theorem rule_62f0ed91e0b8_10 (x : Record) :
    review check_62f0ed91e0b8_10 x = .missing ↔ gap check_62f0ed91e0b8_10 x :=
  missing_iff check_62f0ed91e0b8_10 x
example : tests check_62f0ed91e0b8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加快社区公共服务体系建设，编制指导目录，健全服务机构，统筹劳动就业、社会保障、教育卫生、文化体育等公共服务供给。
并列四项任务
-/
def check_62f0ed91e0b8_12 : Rule := ⟨"市、县（市、区）人民政府", "加快社区公共服务体系建设", "编制指导目录", ["健全服务机构", "统筹劳动就业、社会保障、教育卫生、文化体育等公共服务供给"]⟩
theorem rule_62f0ed91e0b8_12 (x : Record) :
    review check_62f0ed91e0b8_12 x = .missing ↔ gap check_62f0ed91e0b8_12 x :=
  missing_iff check_62f0ed91e0b8_12 x
example : tests check_62f0ed91e0b8_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
