import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十三条（节选）　省和州、县人民政府应当维护青海湖流域河道和湖岸的自然生态，采取措施，加强水源涵养区域的保护，增加入湖水量。
并列四项任务
-/
def check_4ca40e61779d_13 : Rule := ⟨"省和州、县人民政府", "维护青海湖流域河道和湖岸的自然生态", "采取措施", ["加强水源涵养区域的保护", "增加入湖水量"]⟩
theorem rule_4ca40e61779d_13 (x : Record) :
    review check_4ca40e61779d_13 x = .missing ↔ gap check_4ca40e61779d_13 x :=
  missing_iff check_4ca40e61779d_13 x
example : tests check_4ca40e61779d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第四十六条（节选）　乡（镇）人民政府应当指导村民委员会开展有关突发事件应急知识的宣传普及活动和必要的应急演练，提高村民自救互救能力。
并列两项任务
-/
def check_442e73224606_46 : Rule := ⟨"乡（镇）人民政府", "指导村民委员会开展有关突发事件应急知识的宣传普及活动和必要的应急演练", "提高村民自救互救能力", []⟩
theorem rule_442e73224606_46 (x : Record) :
    review check_442e73224606_46 x = .missing ↔ gap check_442e73224606_46 x :=
  missing_iff check_442e73224606_46 x
example : tests check_442e73224606_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第二十五条（节选）　省人民政府应当建设全省一体化政务服务平台，建立全省统一的政务服务数据管理标准规范体系，推动政务信息系统整合，优化政务流程，促进政务服务跨地区、跨部门、跨层级数据共享和业务协同。
并列五项任务
-/
def check_b0874dab98fa_25 : Rule := ⟨"省人民政府", "建设全省一体化政务服务平台", "建立全省统一的政务服务数据管理标准规范体系", ["推动政务信息系统整合", "优化政务流程", "促进政务服务跨地区、跨部门、跨层级数据共享和业务协同"]⟩
theorem rule_b0874dab98fa_25 (x : Record) :
    review check_b0874dab98fa_25 x = .missing ↔ gap check_b0874dab98fa_25 x :=
  missing_iff check_b0874dab98fa_25 x
example : tests check_b0874dab98fa_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第九条（节选）　工会、共青团、妇联、工商联、文联、残联、红十字会、科协等社会团体应当发挥各自特点和优势，开展促进民族团结进步工作。
并列两项任务
-/
def check_6692b44af5fb_9 : Rule := ⟨"工会、共青团、妇联、工商联、文联、残联、红十字会、科协等社会团体", "发挥各自特点和优势", "开展促进民族团结进步工作", []⟩
theorem rule_6692b44af5fb_9 (x : Record) :
    review check_6692b44af5fb_9 x = .missing ↔ gap check_6692b44af5fb_9 x :=
  missing_iff check_6692b44af5fb_9 x
example : tests check_6692b44af5fb_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第十一条（节选）　各级人民政府应当加强民族地区农村社区基本公共服务建设，推动公共服务均等化；
并列两项任务
-/
def check_6692b44af5fb_11 : Rule := ⟨"各级人民政府", "加强民族地区农村社区基本公共服务建设", "推动公共服务均等化", []⟩
theorem rule_6692b44af5fb_11 (x : Record) :
    review check_6692b44af5fb_11 x = .missing ↔ gap check_6692b44af5fb_11 x :=
  missing_iff check_6692b44af5fb_11 x
example : tests check_6692b44af5fb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第十七条（节选）　省人民政府科学技术主管部门应当建立健全科技服务管理制度，完善技术类无形资产挂牌交易、公开拍卖与成交信息公示制度，建立科技成果市场化定价机制，健全科技成果评价体系，加强对科技服务机构的管理和服务；
并列五项任务
-/
def check_ea0b539ec18d_17 : Rule := ⟨"省人民政府科学技术主管部门", "建立健全科技服务管理制度", "完善技术类无形资产挂牌交易、公开拍卖与成交信息公示制度", ["建立科技成果市场化定价机制", "健全科技成果评价体系", "加强对科技服务机构的管理和服务"]⟩
theorem rule_ea0b539ec18d_17 (x : Record) :
    review check_ea0b539ec18d_17 x = .missing ↔ gap check_ea0b539ec18d_17 x :=
  missing_iff check_ea0b539ec18d_17 x
example : tests check_ea0b539ec18d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第十九条（节选）　各类产业园区管理机构应当采取有利于促进科技成果转化的具体措施，发挥园区示范引领作用，推动科技成果转化。
并列三项任务
-/
def check_ea0b539ec18d_19 : Rule := ⟨"各类产业园区管理机构", "采取有利于促进科技成果转化的具体措施", "发挥园区示范引领作用", ["推动科技成果转化"]⟩
theorem rule_ea0b539ec18d_19 (x : Record) :
    review check_ea0b539ec18d_19 x = .missing ↔ gap check_ea0b539ec18d_19 x :=
  missing_iff check_ea0b539ec18d_19 x
example : tests check_ea0b539ec18d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第七条（节选）　国家机关及其工作人员应当依法履行职责，提高守法履约的意识，发挥示范表率作用。
并列三项任务
-/
def check_5798ff94b3e4_7 : Rule := ⟨"国家机关及其工作人员", "依法履行职责", "提高守法履约的意识", ["发挥示范表率作用"]⟩
theorem rule_5798ff94b3e4_7 (x : Record) :
    review check_5798ff94b3e4_7 x = .missing ↔ gap check_5798ff94b3e4_7 x :=
  missing_iff check_5798ff94b3e4_7 x
example : tests check_5798ff94b3e4_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第六条（节选）　农业机械管理部门应当建立举报制度，接受社会监督。
并列两项任务
-/
def check_1da674b2f354_6 : Rule := ⟨"农业机械管理部门", "建立举报制度", "接受社会监督", []⟩
theorem rule_1da674b2f354_6 (x : Record) :
    review check_1da674b2f354_6 x = .missing ↔ gap check_1da674b2f354_6 x :=
  missing_iff check_1da674b2f354_6 x
example : tests check_1da674b2f354_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第十一条（节选）　省人民政府卫生健康、农业农村、科技等部门应当支持包虫病防治领域科技创新和成果转化，促进包虫病防治科学研究、技术开发和成果引进，加强包虫病防治技术推广体系建设，提高包虫病防治的科学技术水平。
并列四项任务
-/
def check_98067b9f4748_11 : Rule := ⟨"省人民政府卫生健康、农业农村、科技等部门", "支持包虫病防治领域科技创新和成果转化", "促进包虫病防治科学研究、技术开发和成果引进", ["加强包虫病防治技术推广体系建设", "提高包虫病防治的科学技术水平"]⟩
theorem rule_98067b9f4748_11 (x : Record) :
    review check_98067b9f4748_11 x = .missing ↔ gap check_98067b9f4748_11 x :=
  missing_iff check_98067b9f4748_11 x
example : tests check_98067b9f4748_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第六十四条（节选）　县级以上人民政府应当加大对国家生态文明高地建设领域的科研投入，强化科技支撑，建设科技创新平台，构建生态环境保护科技创新体系；
并列四项任务
-/
def check_725980c6b219_64 : Rule := ⟨"县级以上人民政府", "加大对国家生态文明高地建设领域的科研投入", "强化科技支撑", ["建设科技创新平台", "构建生态环境保护科技创新体系"]⟩
theorem rule_725980c6b219_64 (x : Record) :
    review check_725980c6b219_64 x = .missing ↔ gap check_725980c6b219_64 x :=
  missing_iff check_725980c6b219_64 x
example : tests check_725980c6b219_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第九条（节选）　行业协会应当加强行业自律，开展大气污染防治法律法规和相关知识的宣传，督促会员单位采取有效措施防止和减少大气污染。
并列三项任务
-/
def check_938f4dc14bcd_9 : Rule := ⟨"行业协会", "加强行业自律", "开展大气污染防治法律法规和相关知识的宣传", ["督促会员单位采取有效措施防止和减少大气污染"]⟩
theorem rule_938f4dc14bcd_9 (x : Record) :
    review check_938f4dc14bcd_9 x = .missing ↔ gap check_938f4dc14bcd_9 x :=
  missing_iff check_938f4dc14bcd_9 x
example : tests check_938f4dc14bcd_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第十一条（节选）　乡、民族乡、镇的人民代表大会主席团和街道人大工作机构应当建立健全代表联络机制，加强工作力量建设。
并列两项任务
-/
def check_934efe060df5_11 : Rule := ⟨"乡、民族乡、镇的人民代表大会主席团和街道人大工作机构", "建立健全代表联络机制", "加强工作力量建设", []⟩
theorem rule_934efe060df5_11 (x : Record) :
    review check_934efe060df5_11 x = .missing ↔ gap check_934efe060df5_11 x :=
  missing_iff check_934efe060df5_11 x
example : tests check_934efe060df5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第四十一条（节选）　家庭教育服务机构应当接受教育行政、民政、卫生健康、市场监督管理等有关部门的管理，加强行业自律管理，制定家庭教育服务规范，组织从业人员培训，提高从业人员的业务素质和能力。
并列五项任务
-/
def check_640598eb8fb8_41 : Rule := ⟨"家庭教育服务机构", "接受教育行政、民政、卫生健康、市场监督管理等有关部门的管理", "加强行业自律管理", ["制定家庭教育服务规范", "组织从业人员培训", "提高从业人员的业务素质和能力"]⟩
theorem rule_640598eb8fb8_41 (x : Record) :
    review check_640598eb8fb8_41 x = .missing ↔ gap check_640598eb8fb8_41 x :=
  missing_iff check_640598eb8fb8_41 x
example : tests check_640598eb8fb8_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十四条（节选）　枸杞产区的市、县级人民政府农业农村主管部门应当完善相关政策，加强枸杞标准化生产基地建设，推进枸杞机械化生产，优化枸杞生产结构，推动枸杞绿色生产。
并列五项任务
-/
def check_bc22e5c01edd_14 : Rule := ⟨"枸杞产区的市、县级人民政府农业农村主管部门", "完善相关政策", "加强枸杞标准化生产基地建设", ["推进枸杞机械化生产", "优化枸杞生产结构", "推动枸杞绿色生产"]⟩
theorem rule_bc22e5c01edd_14 (x : Record) :
    review check_bc22e5c01edd_14 x = .missing ↔ gap check_bc22e5c01edd_14 x :=
  missing_iff check_bc22e5c01edd_14 x
example : tests check_bc22e5c01edd_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十条（节选）　涉及枸杞产业的市、县级人民政府应当加强绿色、有机和地理标志保护产品培育，加强枸杞品牌培育、推介，推进枸杞产业升级。
并列三项任务
-/
def check_bc22e5c01edd_30 : Rule := ⟨"涉及枸杞产业的市、县级人民政府", "加强绿色、有机和地理标志保护产品培育", "加强枸杞品牌培育、推介", ["推进枸杞产业升级"]⟩
theorem rule_bc22e5c01edd_30 (x : Record) :
    review check_bc22e5c01edd_30 x = .missing ↔ gap check_bc22e5c01edd_30 x :=
  missing_iff check_bc22e5c01edd_30 x
example : tests check_bc22e5c01edd_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十一条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府应当落实产业扶持政策，建立财政投资机制，加强对科学研究、基地建设、标准化体系建设、社会化服务等方面的扶持，支持开展良种选育、品牌建设、仓储物流等，推动枸杞全产业链高质量发展。
并列五项任务
-/
def check_bc22e5c01edd_31 : Rule := ⟨"省人民政府和涉及枸杞产业的市、县级人民政府", "落实产业扶持政策", "建立财政投资机制", ["加强对科学研究、基地建设、标准化体系建设、社会化服务等方面的扶持", "支持开展良种选育、品牌建设、仓储物流等", "推动枸杞全产业链高质量发展"]⟩
theorem rule_bc22e5c01edd_31 (x : Record) :
    review check_bc22e5c01edd_31 x = .missing ↔ gap check_bc22e5c01edd_31 x :=
  missing_iff check_bc22e5c01edd_31 x
example : tests check_bc22e5c01edd_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十五条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府应当加强枸杞现代产业园建设，完善园区功能，优化园区布局，促进枸杞产业融合发展。
并列四项任务
-/
def check_bc22e5c01edd_35 : Rule := ⟨"省人民政府和涉及枸杞产业的市、县级人民政府", "加强枸杞现代产业园建设", "完善园区功能", ["优化园区布局", "促进枸杞产业融合发展"]⟩
theorem rule_bc22e5c01edd_35 (x : Record) :
    review check_bc22e5c01edd_35 x = .missing ↔ gap check_bc22e5c01edd_35 x :=
  missing_iff check_bc22e5c01edd_35 x
example : tests check_bc22e5c01edd_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十六条（节选）　涉及枸杞产业的市、县级人民政府应当支持培育枸杞产业社会化服务组织，开展农资供应、农机作业、技术指导、疫病防治、市场信息、产品营销等各类服务。
并列两项任务
-/
def check_bc22e5c01edd_36 : Rule := ⟨"涉及枸杞产业的市、县级人民政府", "支持培育枸杞产业社会化服务组织", "开展农资供应、农机作业、技术指导、疫病防治、市场信息、产品营销等各类服务", []⟩
theorem rule_bc22e5c01edd_36 (x : Record) :
    review check_bc22e5c01edd_36 x = .missing ↔ gap check_bc22e5c01edd_36 x :=
  missing_iff check_bc22e5c01edd_36 x
example : tests check_bc22e5c01edd_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第三十七条（节选）　省人民政府和涉及枸杞产业的市、县级人民政府应当制定枸杞采摘等劳务用工奖补政策，引导鼓励劳动力从事枸杞采摘等劳务活动，增加劳务收入。
并列三项任务
-/
def check_bc22e5c01edd_37 : Rule := ⟨"省人民政府和涉及枸杞产业的市、县级人民政府", "制定枸杞采摘等劳务用工奖补政策", "引导鼓励劳动力从事枸杞采摘等劳务活动", ["增加劳务收入"]⟩
theorem rule_bc22e5c01edd_37 (x : Record) :
    review check_bc22e5c01edd_37 x = .missing ↔ gap check_bc22e5c01edd_37 x :=
  missing_iff check_bc22e5c01edd_37 x
example : tests check_bc22e5c01edd_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第二十三条（节选）　电网经营企业应当优化储能调度运行，建立科学调度机制，发挥储能调峰作用。
并列三项任务
-/
def check_949359fca10f_23 : Rule := ⟨"电网经营企业", "优化储能调度运行", "建立科学调度机制", ["发挥储能调峰作用"]⟩
theorem rule_949359fca10f_23 (x : Record) :
    review check_949359fca10f_23 x = .missing ↔ gap check_949359fca10f_23 x :=
  missing_iff check_949359fca10f_23 x
example : tests check_949359fca10f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十三条（节选）　县级人民政府房地产行政主管部门、街道办事处、乡（镇）人民政府和社区居（村）民委员会应当指导帮助本辖区内自行管理的小区做好物业服务工作，协调物业管理与社区建设的关系。
并列两项任务
-/
def check_e5747f0801cf_63 : Rule := ⟨"县级人民政府房地产行政主管部门、街道办事处、乡（镇）人民政府和社区居（村）民委员会", "指导帮助本辖区内自行管理的小区做好物业服务工作", "协调物业管理与社区建设的关系", []⟩
theorem rule_e5747f0801cf_63 (x : Record) :
    review check_e5747f0801cf_63 x = .missing ↔ gap check_e5747f0801cf_63 x :=
  missing_iff check_e5747f0801cf_63 x
example : tests check_e5747f0801cf_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第二十八条（节选）　省人民政府和涉及盐湖产业的市（州）人民政府及其工业和信息化、科技、数据等部门应当推动盐湖产业数字化转型，推进盐湖工业互联网平台建设及应用，加强信息技术与盐湖产业融合应用，提高盐湖企业研发设计、生产制造、经营管理、市场服务、环境保护等数字化、网络化、智能化水平；
并列四项任务
-/
def check_39a728ffefc6_28 : Rule := ⟨"省人民政府和涉及盐湖产业的市（州）人民政府及其工业和信息化、科技、数据等部门", "推动盐湖产业数字化转型", "推进盐湖工业互联网平台建设及应用", ["加强信息技术与盐湖产业融合应用", "提高盐湖企业研发设计、生产制造、经营管理、市场服务、环境保护等数字化、网络化、智能化水平"]⟩
theorem rule_39a728ffefc6_28 (x : Record) :
    review check_39a728ffefc6_28 x = .missing ↔ gap check_39a728ffefc6_28 x :=
  missing_iff check_39a728ffefc6_28 x
example : tests check_39a728ffefc6_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第四十六条（节选）　强制隔离戒毒场所主管部门和人民检察院应当加强对强制隔离戒毒场所的监督检查，制止和纠正侵犯戒毒人员人身安全和其他合法权益的行为。
并列两项任务
-/
def check_dc3f6704bba5_46 : Rule := ⟨"强制隔离戒毒场所主管部门和人民检察院", "加强对强制隔离戒毒场所的监督检查", "制止和纠正侵犯戒毒人员人身安全和其他合法权益的行为", []⟩
theorem rule_dc3f6704bba5_46 (x : Record) :
    review check_dc3f6704bba5_46 x = .missing ↔ gap check_dc3f6704bba5_46 x :=
  missing_iff check_dc3f6704bba5_46 x
example : tests check_dc3f6704bba5_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十条（节选）　科学技术协会应当发挥科普工作主要社会力量的作用，参与制定科普规划和计划；
并列两项任务
-/
def check_1c0ae4883950_10 : Rule := ⟨"科学技术协会", "发挥科普工作主要社会力量的作用", "参与制定科普规划和计划", []⟩
theorem rule_1c0ae4883950_10 (x : Record) :
    review check_1c0ae4883950_10 x = .missing ↔ gap check_1c0ae4883950_10 x :=
  missing_iff check_1c0ae4883950_10 x
example : tests check_1c0ae4883950_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第六条（节选）　县级以上人民政府应当制定发展绿化事业的优惠政策，组织单位和个人大力开展植树、种草；
并列两项任务
-/
def check_485e4db4bdc5_6 : Rule := ⟨"县级以上人民政府", "制定发展绿化事业的优惠政策", "组织单位和个人大力开展植树、种草", []⟩
theorem rule_485e4db4bdc5_6 (x : Record) :
    review check_485e4db4bdc5_6 x = .missing ↔ gap check_485e4db4bdc5_6 x :=
  missing_iff check_485e4db4bdc5_6 x
example : tests check_485e4db4bdc5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第二十三条（节选）　公安机关、市场监督管理部门和金融监督管理机构应当依法查处针对老年人的传销、诈骗和非法集资等违法犯罪行为，保护老年人人身和财产安全。
并列两项任务
-/
def check_c62b7ada4f1a_23 : Rule := ⟨"公安机关、市场监督管理部门和金融监督管理机构", "依法查处针对老年人的传销、诈骗和非法集资等违法犯罪行为", "保护老年人人身和财产安全", []⟩
theorem rule_c62b7ada4f1a_23 (x : Record) :
    review check_c62b7ada4f1a_23 x = .missing ↔ gap check_c62b7ada4f1a_23 x :=
  missing_iff check_c62b7ada4f1a_23 x
example : tests check_c62b7ada4f1a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第四条（节选）　上级行政机关应当加强对下级行政机关实施行政许可的监督管理，及时纠正行政许可实施中的违纪违法行为。
并列两项任务
-/
def check_3b67ee5ada2f_4 : Rule := ⟨"上级行政机关", "加强对下级行政机关实施行政许可的监督管理", "及时纠正行政许可实施中的违纪违法行为", []⟩
theorem rule_3b67ee5ada2f_4 (x : Record) :
    review check_3b67ee5ada2f_4 x = .missing ↔ gap check_3b67ee5ada2f_4 x :=
  missing_iff check_3b67ee5ada2f_4 x
example : tests check_3b67ee5ada2f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二十一条（节选）　行政许可实施机关应当建立健全行政许可内部监管制度，规范行政许可工作程序，明确内部许可职责权限，加强对行政许可实施行为的内部监督。
并列四项任务
-/
def check_3b67ee5ada2f_21 : Rule := ⟨"行政许可实施机关", "建立健全行政许可内部监管制度", "规范行政许可工作程序", ["明确内部许可职责权限", "加强对行政许可实施行为的内部监督"]⟩
theorem rule_3b67ee5ada2f_21 (x : Record) :
    review check_3b67ee5ada2f_21 x = .missing ↔ gap check_3b67ee5ada2f_21 x :=
  missing_iff check_3b67ee5ada2f_21 x
example : tests check_3b67ee5ada2f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十一条（节选）　县级以上人民政府及预算部门单位应当构建全方位、全过程、全覆盖的预算绩效管理体系，推进预算和绩效管理一体化；
并列两项任务
-/
def check_0da8de37db15_41 : Rule := ⟨"县级以上人民政府及预算部门单位", "构建全方位、全过程、全覆盖的预算绩效管理体系", "推进预算和绩效管理一体化", []⟩
theorem rule_0da8de37db15_41 (x : Record) :
    review check_0da8de37db15_41 x = .missing ↔ gap check_0da8de37db15_41 x :=
  missing_iff check_0da8de37db15_41 x
example : tests check_0da8de37db15_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十八条（节选）　各级人民政府、各部门、各单位应当建立健全绩效结果反馈、问题整改、通报、报告等机制，加强绩效结果应用。
并列两项任务
-/
def check_90d2ae39de53_28 : Rule := ⟨"各级人民政府、各部门、各单位", "建立健全绩效结果反馈、问题整改、通报、报告等机制", "加强绩效结果应用", []⟩
theorem rule_90d2ae39de53_28 (x : Record) :
    review check_90d2ae39de53_28 x = .missing ↔ gap check_90d2ae39de53_28 x :=
  missing_iff check_90d2ae39de53_28 x
example : tests check_90d2ae39de53_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第六条（节选）　食品行业协会应当加强行业自律，引导督促食品小作坊和食品摊贩依法诚信生产经营，宣传、普及食品安全知识。
并列三项任务
-/
def check_356f829d330f_6 : Rule := ⟨"食品行业协会", "加强行业自律", "引导督促食品小作坊和食品摊贩依法诚信生产经营", ["宣传、普及食品安全知识"]⟩
theorem rule_356f829d330f_6 (x : Record) :
    review check_356f829d330f_6 x = .missing ↔ gap check_356f829d330f_6 x :=
  missing_iff check_356f829d330f_6 x
example : tests check_356f829d330f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第三十八条（节选）　食品安全监管、城市管理、卫生健康、公安等部门应当配合协作、共享信息，依法查处食品小作坊和食品摊贩的食品生产经营违法行为。
并列两项任务
-/
def check_356f829d330f_38 : Rule := ⟨"食品安全监管、城市管理、卫生健康、公安等部门", "配合协作、共享信息", "依法查处食品小作坊和食品摊贩的食品生产经营违法行为", []⟩
theorem rule_356f829d330f_38 (x : Record) :
    review check_356f829d330f_38 x = .missing ↔ gap check_356f829d330f_38 x :=
  missing_iff check_356f829d330f_38 x
example : tests check_356f829d330f_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第三十五条（节选）　饮用水水源管理单位、供水单位应当建立健全饮用水水源日常维护、管理和保护制度，定期检查本单位各项安全防范措施的落实情况。
并列两项任务
-/
def check_138ffd036f79_35 : Rule := ⟨"饮用水水源管理单位、供水单位", "建立健全饮用水水源日常维护、管理和保护制度", "定期检查本单位各项安全防范措施的落实情况", []⟩
theorem rule_138ffd036f79_35 (x : Record) :
    review check_138ffd036f79_35 x = .missing ↔ gap check_138ffd036f79_35 x :=
  missing_iff check_138ffd036f79_35 x
example : tests check_138ffd036f79_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十七条（节选）　市、县级人民政府应当加快城镇污水和雨水管网建设改造，提升城镇污水、雨水处理能力；
并列两项任务
-/
def check_c25e3eea7ada_17 : Rule := ⟨"市、县级人民政府", "加快城镇污水和雨水管网建设改造", "提升城镇污水、雨水处理能力", []⟩
theorem rule_c25e3eea7ada_17 (x : Record) :
    review check_c25e3eea7ada_17 x = .missing ↔ gap check_c25e3eea7ada_17 x :=
  missing_iff check_c25e3eea7ada_17 x
example : tests check_c25e3eea7ada_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十二条（节选）　市、县级人民政府应当加强城镇绿化美化建设，提升城镇人均公园绿地面积和绿地率；
并列两项任务
-/
def check_c25e3eea7ada_22 : Rule := ⟨"市、县级人民政府", "加强城镇绿化美化建设", "提升城镇人均公园绿地面积和绿地率", []⟩
theorem rule_c25e3eea7ada_22 (x : Record) :
    review check_c25e3eea7ada_22 x = .missing ↔ gap check_c25e3eea7ada_22 x :=
  missing_iff check_c25e3eea7ada_22 x
example : tests check_c25e3eea7ada_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第七条（节选）　省人民政府交通运输主管部门、公安机关应当加强高速公路路警联动体系建设，建立健全路警联动管理工作机制，完善路警联动协作措施，保障高速公路安全畅通。
并列四项任务
-/
def check_32250ed8d37c_7 : Rule := ⟨"省人民政府交通运输主管部门、公安机关", "加强高速公路路警联动体系建设", "建立健全路警联动管理工作机制", ["完善路警联动协作措施", "保障高速公路安全畅通"]⟩
theorem rule_32250ed8d37c_7 (x : Record) :
    review check_32250ed8d37c_7 x = .missing ↔ gap check_32250ed8d37c_7 x :=
  missing_iff check_32250ed8d37c_7 x
example : tests check_32250ed8d37c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第八条（节选）　高速公路沿线乡（镇）人民政府应当建立健全基层交通安全协助机制，开展道路交通安全宣传，协助做好本辖区高速公路交通安全工作。
并列三项任务
-/
def check_32250ed8d37c_8 : Rule := ⟨"高速公路沿线乡（镇）人民政府", "建立健全基层交通安全协助机制", "开展道路交通安全宣传", ["协助做好本辖区高速公路交通安全工作"]⟩
theorem rule_32250ed8d37c_8 (x : Record) :
    review check_32250ed8d37c_8 x = .missing ↔ gap check_32250ed8d37c_8 x :=
  missing_iff check_32250ed8d37c_8 x
example : tests check_32250ed8d37c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第二十七条（节选）　省人民政府交通运输主管部门、公安机关和高速公路经营者应当推进路况信息资源共享，完善高速公路联合指挥调度服务平台，开展高速公路指挥调度、运行监测、信息研判、预报预警等工作；
并列三项任务
-/
def check_32250ed8d37c_27 : Rule := ⟨"省人民政府交通运输主管部门、公安机关和高速公路经营者", "推进路况信息资源共享", "完善高速公路联合指挥调度服务平台", ["开展高速公路指挥调度、运行监测、信息研判、预报预警等工作"]⟩
theorem rule_32250ed8d37c_27 (x : Record) :
    review check_32250ed8d37c_27 x = .missing ↔ gap check_32250ed8d37c_27 x :=
  missing_iff check_32250ed8d37c_27 x
example : tests check_32250ed8d37c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十条（节选）　省人民政府交通运输主管部门应当建设完善高速公路收费体系，推广应用不停车收费系统；
并列两项任务
-/
def check_32250ed8d37c_30 : Rule := ⟨"省人民政府交通运输主管部门", "建设完善高速公路收费体系", "推广应用不停车收费系统", []⟩
theorem rule_32250ed8d37c_30 (x : Record) :
    review check_32250ed8d37c_30 x = .missing ↔ gap check_32250ed8d37c_30 x :=
  missing_iff check_32250ed8d37c_30 x
example : tests check_32250ed8d37c_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第三十六条（节选）　省人民政府交通运输、公安等部门应当制定高速公路突发事件应急预案，加强应急演练，提高处置突发事件综合能力。
并列三项任务
-/
def check_32250ed8d37c_36 : Rule := ⟨"省人民政府交通运输、公安等部门", "制定高速公路突发事件应急预案", "加强应急演练", ["提高处置突发事件综合能力"]⟩
theorem rule_32250ed8d37c_36 (x : Record) :
    review check_32250ed8d37c_36 x = .missing ↔ gap check_32250ed8d37c_36 x :=
  missing_iff check_32250ed8d37c_36 x
example : tests check_32250ed8d37c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
