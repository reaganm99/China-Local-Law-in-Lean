import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第二十六条（节选）　市、县（区）财政主管部门应当统筹安排国家、省、市涉及传统村落保护的各类资金，支持传统村落保护发展。
并列两项任务
-/
def check_ef7065c37e97_26 : Rule := ⟨"市、县（区）财政主管部门", "统筹安排国家、省、市涉及传统村落保护的各类资金", "支持传统村落保护发展", []⟩
theorem rule_ef7065c37e97_26 (x : Record) :
    review check_ef7065c37e97_26 x = .missing ↔ gap check_ef7065c37e97_26 x :=
  missing_iff check_ef7065c37e97_26 x
example : tests check_ef7065c37e97_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十三条（节选）　物业服务人应当积极参与社会治理，配合有关主管部门、街道办事处、乡镇人民政府、居（村）民委员会做好物业管理相关工作。
并列两项任务
-/
def check_f56bef3f9b7c_23 : Rule := ⟨"物业服务人", "积极参与社会治理", "配合有关主管部门、街道办事处、乡镇人民政府、居（村）民委员会做好物业管理相关工作", []⟩
theorem rule_f56bef3f9b7c_23 (x : Record) :
    review check_f56bef3f9b7c_23 x = .missing ↔ gap check_f56bef3f9b7c_23 x :=
  missing_iff check_f56bef3f9b7c_23 x
example : tests check_f56bef3f9b7c_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十四条（节选）　物业服务人应当遵守安全生产、公共卫生、治安、消防、防灾管理等有关法律、法规的规定，制定物业管理区域安全防范应急预案，做好物业管理区域的安全宣传、隐患排查、应急演练等安全防范工作，并接受相关部门的指导。
并列四项任务
-/
def check_f56bef3f9b7c_24 : Rule := ⟨"物业服务人", "遵守安全生产、公共卫生、治安、消防、防灾管理等有关法律、法规的规定", "制定物业管理区域安全防范应急预案", ["做好物业管理区域的安全宣传、隐患排查、应急演练等安全防范工作", "并接受相关部门的指导"]⟩
theorem rule_f56bef3f9b7c_24 (x : Record) :
    review check_f56bef3f9b7c_24 x = .missing ↔ gap check_f56bef3f9b7c_24 x :=
  missing_iff check_f56bef3f9b7c_24 x
example : tests check_f56bef3f9b7c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十六条（节选）　县、区人民政府应当制定老旧小区整治改造计划，改善基础设施条件，推动实施基本物业服务的老旧小区向市场化物业服务过渡。
并列三项任务
-/
def check_f56bef3f9b7c_26 : Rule := ⟨"县、区人民政府", "制定老旧小区整治改造计划", "改善基础设施条件", ["推动实施基本物业服务的老旧小区向市场化物业服务过渡"]⟩
theorem rule_f56bef3f9b7c_26 (x : Record) :
    review check_f56bef3f9b7c_26 x = .missing ↔ gap check_f56bef3f9b7c_26 x :=
  missing_iff check_f56bef3f9b7c_26 x
example : tests check_f56bef3f9b7c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第九条（节选）　市、县、区人民政府应当制定相关政策，支持生产经营者建设绿色、有机茶园。
并列两项任务
-/
def check_c7aa218003b2_9 : Rule := ⟨"市、县、区人民政府", "制定相关政策", "支持生产经营者建设绿色、有机茶园", []⟩
theorem rule_c7aa218003b2_9 (x : Record) :
    review check_c7aa218003b2_9 x = .missing ↔ gap check_c7aa218003b2_9 x :=
  missing_iff check_c7aa218003b2_9 x
example : tests check_c7aa218003b2_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第四条（节选）　市、县、区人民政府应当加强对城乡人居环境综合治理工作的领导，建立联动协调机制和定期考评机制，统筹推进城乡人居环境综合治理工作。
并列三项任务
-/
def check_37343e54f7f2_4 : Rule := ⟨"市、县、区人民政府", "加强对城乡人居环境综合治理工作的领导", "建立联动协调机制和定期考评机制", ["统筹推进城乡人居环境综合治理工作"]⟩
theorem rule_37343e54f7f2_4 (x : Record) :
    review check_37343e54f7f2_4 x = .missing ↔ gap check_37343e54f7f2_4 x :=
  missing_iff check_37343e54f7f2_4 x
example : tests check_37343e54f7f2_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第八条（节选）　各级人民政府及有关机关、团体、企业事业单位、村居民委员会应当加强城乡人居环境综合治理的宣传教育，鼓励和引导公民参与城乡人居环境综合治理活动。
并列两项任务
-/
def check_37343e54f7f2_8 : Rule := ⟨"各级人民政府及有关机关、团体、企业事业单位、村居民委员会", "加强城乡人居环境综合治理的宣传教育", "鼓励和引导公民参与城乡人居环境综合治理活动", []⟩
theorem rule_37343e54f7f2_8 (x : Record) :
    review check_37343e54f7f2_8 x = .missing ↔ gap check_37343e54f7f2_8 x :=
  missing_iff check_37343e54f7f2_8 x
example : tests check_37343e54f7f2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十四条（节选）　市、县、区人民政府应当完善社会治理数字化平台建设，加强社会治理数字化平台在城乡社区的推广应用，提高城乡社区治理科学化、精细化、智能化水平。
并列三项任务
-/
def check_dc728825f41d_14 : Rule := ⟨"市、县、区人民政府", "完善社会治理数字化平台建设", "加强社会治理数字化平台在城乡社区的推广应用", ["提高城乡社区治理科学化、精细化、智能化水平"]⟩
theorem rule_dc728825f41d_14 (x : Record) :
    review check_dc728825f41d_14 x = .missing ↔ gap check_dc728825f41d_14 x :=
  missing_iff check_dc728825f41d_14 x
example : tests check_dc728825f41d_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十五条（节选）　市、县、区人民政府应当加强12345政务服务便民热线服务能力建设，推动热线与综治、信访、网信、司法等信息互通共享，建立部门协同联动机制，运用大数据技术对热线数据进行分析研判，推进居（村）民合理诉求和城乡社区治理共性问题及时有效解决。
并列五项任务
-/
def check_dc728825f41d_15 : Rule := ⟨"市、县、区人民政府", "加强12345政务服务便民热线服务能力建设", "推动热线与综治、信访、网信、司法等信息互通共享", ["建立部门协同联动机制", "运用大数据技术对热线数据进行分析研判", "推进居（村）民合理诉求和城乡社区治理共性问题及时有效解决"]⟩
theorem rule_dc728825f41d_15 (x : Record) :
    review check_dc728825f41d_15 x = .missing ↔ gap check_dc728825f41d_15 x :=
  missing_iff check_dc728825f41d_15 x
example : tests check_dc728825f41d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十七条（节选）　市、县、区人民政府应当加强城乡社区社会保障、卫生健康、文化教育体育、公共法律服务等公共服务体系建设，促进城乡社区基本公共服务均等化、普惠化、便捷化。
并列两项任务
-/
def check_dc728825f41d_17 : Rule := ⟨"市、县、区人民政府", "加强城乡社区社会保障、卫生健康、文化教育体育、公共法律服务等公共服务体系建设", "促进城乡社区基本公共服务均等化、普惠化、便捷化", []⟩
theorem rule_dc728825f41d_17 (x : Record) :
    review check_dc728825f41d_17 x = .missing ↔ gap check_dc728825f41d_17 x :=
  missing_iff check_dc728825f41d_17 x
example : tests check_dc728825f41d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十一条（节选）　市、县、区人民政府应当健全城乡社区医疗卫生健康服务体系，加强城乡社区医疗保障服务能力建设，建立城乡社区医疗卫生人才资源库，开展公立医院、疾病预防控制机构和卫生院（服务中心）定期下沉城乡社区巡诊、坐诊等服务，推广互联网医院在城乡社区的应用，提高居（村）民健康水平。
并列六项任务
-/
def check_dc728825f41d_21 : Rule := ⟨"市、县、区人民政府", "健全城乡社区医疗卫生健康服务体系", "加强城乡社区医疗保障服务能力建设", ["建立城乡社区医疗卫生人才资源库", "开展公立医院、疾病预防控制机构和卫生院（服务中心）定期下沉城乡社区巡诊、坐诊等服务", "推广互联网医院在城乡社区的应用", "提高居（村）民健康水平"]⟩
theorem rule_dc728825f41d_21 (x : Record) :
    review check_dc728825f41d_21 x = .missing ↔ gap check_dc728825f41d_21 x :=
  missing_iff check_dc728825f41d_21 x
example : tests check_dc728825f41d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十三条（节选）　市、县、区人民政府应当加强城乡社区公共文化服务体系建设，培育优秀文化人才队伍，增加公共文化产品和服务供给，传承和发展地方特色文化，提升公共文化服务水平。
并列五项任务
-/
def check_dc728825f41d_23 : Rule := ⟨"市、县、区人民政府", "加强城乡社区公共文化服务体系建设", "培育优秀文化人才队伍", ["增加公共文化产品和服务供给", "传承和发展地方特色文化", "提升公共文化服务水平"]⟩
theorem rule_dc728825f41d_23 (x : Record) :
    review check_dc728825f41d_23 x = .missing ↔ gap check_dc728825f41d_23 x :=
  missing_iff check_dc728825f41d_23 x
example : tests check_dc728825f41d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十七条（节选）　市、县、区人民政府和街道办事处、乡镇人民政府应当完善社会力量参与社区服务的激励政策，建立健全城乡社区、社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制，引导社会力量参与城乡社区服务。
并列三项任务
-/
def check_dc728825f41d_27 : Rule := ⟨"市、县、区人民政府和街道办事处、乡镇人民政府", "完善社会力量参与社区服务的激励政策", "建立健全城乡社区、社会组织、社会工作者、社区志愿者、社会慈善资源的联动机制", ["引导社会力量参与城乡社区服务"]⟩
theorem rule_dc728825f41d_27 (x : Record) :
    review check_dc728825f41d_27 x = .missing ↔ gap check_dc728825f41d_27 x :=
  missing_iff check_dc728825f41d_27 x
example : tests check_dc728825f41d_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第二十八条（节选）　街道办事处、乡镇人民政府应当创新组织化管理和联络动员工作机制，引导快递员、外卖送餐员、网约车司机等新就业形态劳动者参与城乡社区服务。
并列两项任务
-/
def check_dc728825f41d_28 : Rule := ⟨"街道办事处、乡镇人民政府", "创新组织化管理和联络动员工作机制", "引导快递员、外卖送餐员、网约车司机等新就业形态劳动者参与城乡社区服务", []⟩
theorem rule_dc728825f41d_28 (x : Record) :
    review check_dc728825f41d_28 x = .missing ↔ gap check_dc728825f41d_28 x :=
  missing_iff check_dc728825f41d_28 x
example : tests check_dc728825f41d_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十一条（节选）　市、县、区人民政府及其有关部门应当加强城乡社区法治建设，开展法治宣传教育，培育法治文化，提高居（村）民法治意识，引导居（村）民合法表达诉求。
并列五项任务
-/
def check_dc728825f41d_31 : Rule := ⟨"市、县、区人民政府及其有关部门", "加强城乡社区法治建设", "开展法治宣传教育", ["培育法治文化", "提高居（村）民法治意识", "引导居（村）民合法表达诉求"]⟩
theorem rule_dc728825f41d_31 (x : Record) :
    review check_dc728825f41d_31 x = .missing ↔ gap check_dc728825f41d_31 x :=
  missing_iff check_dc728825f41d_31 x
example : tests check_dc728825f41d_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十四条（节选）　县、区人民政府应当建立健全城乡社区网格化管理制度，组织街道办事处、乡镇人民政府科学划分网格，优化网格管理运行机制，提升网格化治理效能。
并列四项任务
-/
def check_dc728825f41d_34 : Rule := ⟨"县、区人民政府", "建立健全城乡社区网格化管理制度", "组织街道办事处、乡镇人民政府科学划分网格", ["优化网格管理运行机制", "提升网格化治理效能"]⟩
theorem rule_dc728825f41d_34 (x : Record) :
    review check_dc728825f41d_34 x = .missing ↔ gap check_dc728825f41d_34 x :=
  missing_iff check_dc728825f41d_34 x
example : tests check_dc728825f41d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十七条（节选）　市、县、区人民政府应当建立城乡社区突发事件应急指挥调度系统，完善与110、119、120、12345等热线的协同联动，做好突发事件应急处置工作。
并列三项任务
-/
def check_dc728825f41d_37 : Rule := ⟨"市、县、区人民政府", "建立城乡社区突发事件应急指挥调度系统", "完善与110、119、120、12345等热线的协同联动", ["做好突发事件应急处置工作"]⟩
theorem rule_dc728825f41d_37 (x : Record) :
    review check_dc728825f41d_37 x = .missing ↔ gap check_dc728825f41d_37 x :=
  missing_iff check_dc728825f41d_37 x
example : tests check_dc728825f41d_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第四条（节选）　市、县（区）人民政府应当强化对城市市容和环境卫生管理工作的领导，加强城市市容和环境卫生基础设施建设，完善城市市容和环境卫生管理体制，提高城市市容和环境卫生公共服务能力。
并列四项任务
-/
def check_e96b4b3ef705_4 : Rule := ⟨"市、县（区）人民政府", "强化对城市市容和环境卫生管理工作的领导", "加强城市市容和环境卫生基础设施建设", ["完善城市市容和环境卫生管理体制", "提高城市市容和环境卫生公共服务能力"]⟩
theorem rule_e96b4b3ef705_4 (x : Record) :
    review check_e96b4b3ef705_4 x = .missing ↔ gap check_e96b4b3ef705_4 x :=
  missing_iff check_e96b4b3ef705_4 x
example : tests check_e96b4b3ef705_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十三条（节选）　市、县排水主管部门应当建立排水设施信息管理系统，实施实时监测和信息化管理。
并列两项任务
-/
def check_667813961dc9_23 : Rule := ⟨"市、县排水主管部门", "建立排水设施信息管理系统", "实施实时监测和信息化管理", []⟩
theorem rule_667813961dc9_23 (x : Record) :
    review check_667813961dc9_23 x = .missing ↔ gap check_667813961dc9_23 x :=
  missing_iff check_667813961dc9_23 x
example : tests check_667813961dc9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十五条（节选）　县（区）人民政府应当组织建立健全秸秆收集、贮存、运输、处置和综合利用服务体系，采取有效措施支持农村集体经济组织、农民专业合作社、企业等开展秸秆收集、贮存、运输、处置和综合利用服务。
并列两项任务
-/
def check_ea33ca1693db_25 : Rule := ⟨"县（区）人民政府", "组织建立健全秸秆收集、贮存、运输、处置和综合利用服务体系", "采取有效措施支持农村集体经济组织、农民专业合作社、企业等开展秸秆收集、贮存、运输、处置和综合利用服务", []⟩
theorem rule_ea33ca1693db_25 (x : Record) :
    review check_ea33ca1693db_25 x = .missing ↔ gap check_ea33ca1693db_25 x :=
  missing_iff check_ea33ca1693db_25 x
example : tests check_ea33ca1693db_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十五条（节选）　市、县（区）人民政府、精神文明建设指导委员会及其办事机构应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，推动文明行为促进工作。
并列两项任务
-/
def check_75bcef496782_25 : Rule := ⟨"市、县（区）人民政府、精神文明建设指导委员会及其办事机构", "定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动", "推动文明行为促进工作", []⟩
theorem rule_75bcef496782_25 (x : Record) :
    review check_75bcef496782_25 x = .missing ↔ gap check_75bcef496782_25 x :=
  missing_iff check_75bcef496782_25 x
example : tests check_75bcef496782_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第八条（节选）　市、县（区）人民政府水行政主管部门应当建立河道采砂违法行为举报制度，公开举报电话。
并列两项任务
-/
def check_2438e3e147ed_8 : Rule := ⟨"市、县（区）人民政府水行政主管部门", "建立河道采砂违法行为举报制度", "公开举报电话", []⟩
theorem rule_2438e3e147ed_8 (x : Record) :
    review check_2438e3e147ed_8 x = .missing ↔ gap check_2438e3e147ed_8 x :=
  missing_iff check_2438e3e147ed_8 x
example : tests check_2438e3e147ed_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
