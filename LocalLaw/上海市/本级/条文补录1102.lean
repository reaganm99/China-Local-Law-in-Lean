import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第九条（节选）　气象主管机构应当加强与国际、国内其他地区的气象工作交流和合作，支持开展跨行业、跨领域气象学术交流和合作。
并列两项任务
-/
def check_3d1bc764b829_9 : Rule := ⟨"气象主管机构", "加强与国际、国内其他地区的气象工作交流和合作", "支持开展跨行业、跨领域气象学术交流和合作", []⟩
theorem rule_3d1bc764b829_9 (x : Record) :
    review check_3d1bc764b829_9 x = .missing ↔ gap check_3d1bc764b829_9 x :=
  missing_iff check_3d1bc764b829_9 x
example : tests check_3d1bc764b829_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第四条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，运用现代信息技术手段，加强法律援助申请材料转交、文书交换等方面的衔接。
并列三项任务
-/
def check_3d46e120560d_4 : Rule := ⟨"人民法院、人民检察院、公安机关、司法行政部门", "建立健全沟通协调机制", "运用现代信息技术手段", ["加强法律援助申请材料转交、文书交换等方面的衔接"]⟩
theorem rule_3d46e120560d_4 (x : Record) :
    review check_3d46e120560d_4 x = .missing ↔ gap check_3d46e120560d_4 x :=
  missing_iff check_3d46e120560d_4 x
example : tests check_3d46e120560d_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七条（节选）　市、区人民代表大会常务委员会应当充分发挥各级人大代表作用，组织人大代表开展专题调研和视察等活动，督促有关方面落实消费者权益保护的各项工作。
并列三项任务
-/
def check_f4f5dee5a30b_7 : Rule := ⟨"市、区人民代表大会常务委员会", "充分发挥各级人大代表作用", "组织人大代表开展专题调研和视察等活动", ["督促有关方面落实消费者权益保护的各项工作"]⟩
theorem rule_f4f5dee5a30b_7 (x : Record) :
    review check_f4f5dee5a30b_7 x = .missing ↔ gap check_f4f5dee5a30b_7 x :=
  missing_iff check_f4f5dee5a30b_7 x
example : tests check_f4f5dee5a30b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第五十条（节选）　燃气企业应当制定本企业的燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练；
并列三项任务
-/
def check_177d5a71248a_50 : Rule := ⟨"燃气企业", "制定本企业的燃气安全事故应急预案", "配备应急人员和必要的应急装备、器材", ["并定期组织演练"]⟩
theorem rule_177d5a71248a_50 (x : Record) :
    review check_177d5a71248a_50 x = .missing ↔ gap check_177d5a71248a_50 x :=
  missing_iff check_177d5a71248a_50 x
example : tests check_177d5a71248a_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第六条（节选）　机关、团体、企业事业单位及其他组织应当建立健全相关管理制度，充实工作力量，组织开展本系统、本单位的爱国卫生与健康促进工作。
并列三项任务
-/
def check_998b11a0c8b4_6 : Rule := ⟨"机关、团体、企业事业单位及其他组织", "建立健全相关管理制度", "充实工作力量", ["组织开展本系统、本单位的爱国卫生与健康促进工作"]⟩
theorem rule_998b11a0c8b4_6 (x : Record) :
    review check_998b11a0c8b4_6 x = .missing ↔ gap check_998b11a0c8b4_6 x :=
  missing_iff check_998b11a0c8b4_6 x
example : tests check_998b11a0c8b4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织和居（村）民委员会应当组织动员相关群体、居（村）民，协助政府及有关部门做好爱国卫生与健康促进相关工作。
并列两项任务
-/
def check_998b11a0c8b4_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织和居（村）民委员会", "组织动员相关群体、居（村）民", "协助政府及有关部门做好爱国卫生与健康促进相关工作", []⟩
theorem rule_998b11a0c8b4_8 (x : Record) :
    review check_998b11a0c8b4_8 x = .missing ↔ gap check_998b11a0c8b4_8 x :=
  missing_iff check_998b11a0c8b4_8 x
example : tests check_998b11a0c8b4_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第十九条（节选）　卫生健康部门应当加强对病媒生物预防控制工作的指导监督，完善相关标准和规范，并做好日常宣传。
并列三项任务
-/
def check_998b11a0c8b4_19 : Rule := ⟨"卫生健康部门", "加强对病媒生物预防控制工作的指导监督", "完善相关标准和规范", ["并做好日常宣传"]⟩
theorem rule_998b11a0c8b4_19 (x : Record) :
    review check_998b11a0c8b4_19 x = .missing ↔ gap check_998b11a0c8b4_19 x :=
  missing_iff check_998b11a0c8b4_19 x
example : tests check_998b11a0c8b4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十二条（节选）　机关、团体、企业事业单位及其他组织应当建立健全单位职工健康管理规章制度，完善健康服务设施设备，支持职工参加体育健身活动，提升健康服务水平。
并列四项任务
-/
def check_998b11a0c8b4_32 : Rule := ⟨"机关、团体、企业事业单位及其他组织", "建立健全单位职工健康管理规章制度", "完善健康服务设施设备", ["支持职工参加体育健身活动", "提升健康服务水平"]⟩
theorem rule_998b11a0c8b4_32 (x : Record) :
    review check_998b11a0c8b4_32 x = .missing ↔ gap check_998b11a0c8b4_32 x :=
  missing_iff check_998b11a0c8b4_32 x
example : tests check_998b11a0c8b4_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第三十九条（节选）　卫生健康、教育、科技、人力资源社会保障等部门应当加强爱国卫生与健康促进专业学科和人才队伍建设，支持高等院校和科研机构开设相关专业课程，开展理论研究和实践活动，并完善相关专业技术职称评审制度。
并列四项任务
-/
def check_998b11a0c8b4_39 : Rule := ⟨"卫生健康、教育、科技、人力资源社会保障等部门", "加强爱国卫生与健康促进专业学科和人才队伍建设", "支持高等院校和科研机构开设相关专业课程", ["开展理论研究和实践活动", "并完善相关专业技术职称评审制度"]⟩
theorem rule_998b11a0c8b4_39 (x : Record) :
    review check_998b11a0c8b4_39 x = .missing ↔ gap check_998b11a0c8b4_39 x :=
  missing_iff check_998b11a0c8b4_39 x
example : tests check_998b11a0c8b4_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十五条（节选）　卫生健康、疾控部门与相关行业主管部门应当建立信息共享、执法联动工作机制，提高监督执法效能。
并列两项任务
-/
def check_998b11a0c8b4_45 : Rule := ⟨"卫生健康、疾控部门与相关行业主管部门", "建立信息共享、执法联动工作机制", "提高监督执法效能", []⟩
theorem rule_998b11a0c8b4_45 (x : Record) :
    review check_998b11a0c8b4_45 x = .missing ↔ gap check_998b11a0c8b4_45 x :=
  missing_iff check_998b11a0c8b4_45 x
example : tests check_998b11a0c8b4_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十四条（节选）　本市发展改革、经济信息化和规划资源行政管理部门应当推进产业结构调整和布局优化，推动清洁生产。
并列两项任务
-/
def check_5065a928fc91_24 : Rule := ⟨"本市发展改革、经济信息化和规划资源行政管理部门", "推进产业结构调整和布局优化", "推动清洁生产", []⟩
theorem rule_5065a928fc91_24 (x : Record) :
    review check_5065a928fc91_24 x = .missing ↔ gap check_5065a928fc91_24 x :=
  missing_iff check_5065a928fc91_24 x
example : tests check_5065a928fc91_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十六条（节选）　市、区人民政府应当统筹环境保护、资源节约与生产生活安全等要求，建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制。
并列两项任务
-/
def check_247de5fb2342_16 : Rule := ⟨"市、区人民政府", "统筹环境保护、资源节约与生产生活安全等要求", "建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制", []⟩
theorem rule_247de5fb2342_16 (x : Record) :
    review check_247de5fb2342_16 x = .missing ↔ gap check_247de5fb2342_16 x :=
  missing_iff check_247de5fb2342_16 x
example : tests check_247de5fb2342_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十一条（节选）　市、区绿化市容部门应当完善可回收物回收体系建设，加强对可回收物回收签约单位以及其他回收经营者回收活动的指导、管理和监督。
并列两项任务
-/
def check_247de5fb2342_31 : Rule := ⟨"市、区绿化市容部门", "完善可回收物回收体系建设", "加强对可回收物回收签约单位以及其他回收经营者回收活动的指导、管理和监督", []⟩
theorem rule_247de5fb2342_31 (x : Record) :
    review check_247de5fb2342_31 x = .missing ↔ gap check_247de5fb2342_31 x :=
  missing_iff check_247de5fb2342_31 x
example : tests check_247de5fb2342_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十八条（节选）　本市相关政府部门应当支持在公共绿地、公益林的土壤改良中优先使用湿垃圾资源化利用产品，支持符合标准的湿垃圾资源化利用产品在农业生产领域的推广应用。
并列两项任务
-/
def check_247de5fb2342_38 : Rule := ⟨"本市相关政府部门", "支持在公共绿地、公益林的土壤改良中优先使用湿垃圾资源化利用产品", "支持符合标准的湿垃圾资源化利用产品在农业生产领域的推广应用", []⟩
theorem rule_247de5fb2342_38 (x : Record) :
    review check_247de5fb2342_38 x = .missing ↔ gap check_247de5fb2342_38 x :=
  missing_iff check_247de5fb2342_38 x
example : tests check_247de5fb2342_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第五十一条（节选）　市、区绿化市容部门应当编制生活垃圾处理应急预案，建立生活垃圾收集、运输和处置应急机制。
并列两项任务
-/
def check_247de5fb2342_51 : Rule := ⟨"市、区绿化市容部门", "编制生活垃圾处理应急预案", "建立生活垃圾收集、运输和处置应急机制", []⟩
theorem rule_247de5fb2342_51 (x : Record) :
    review check_247de5fb2342_51 x = .missing ↔ gap check_247de5fb2342_51 x :=
  missing_iff check_247de5fb2342_51 x
example : tests check_247de5fb2342_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十条（节选）　各类知识产权公共服务机构应当拓展服务领域，开展知识产权快速审查、快速登记、快速确权、快速监测预警、快速维权和检索查询等相关服务。
并列两项任务
-/
def check_e20ebd3c05f8_20 : Rule := ⟨"各类知识产权公共服务机构", "拓展服务领域", "开展知识产权快速审查、快速登记、快速确权、快速监测预警、快速维权和检索查询等相关服务", []⟩
theorem rule_e20ebd3c05f8_20 (x : Record) :
    review check_e20ebd3c05f8_20 x = .missing ↔ gap check_e20ebd3c05f8_20 x :=
  missing_iff check_e20ebd3c05f8_20 x
example : tests check_e20ebd3c05f8_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十七条（节选）　知识产权部门应当支持知识产权服务行业组织发展，推动建立行业服务标准，提升服务能级，提高服务质量。
并列四项任务
-/
def check_e20ebd3c05f8_37 : Rule := ⟨"知识产权部门", "支持知识产权服务行业组织发展", "推动建立行业服务标准", ["提升服务能级", "提高服务质量"]⟩
theorem rule_e20ebd3c05f8_37 (x : Record) :
    review check_e20ebd3c05f8_37 x = .missing ↔ gap check_e20ebd3c05f8_37 x :=
  missing_iff check_e20ebd3c05f8_37 x
example : tests check_e20ebd3c05f8_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十六条（节选）　本市各级行政机关应当完善决策机制和程序，提高决策透明度；
并列两项任务
-/
def check_a75a1106ebe2_46 : Rule := ⟨"本市各级行政机关", "完善决策机制和程序", "提高决策透明度", []⟩
theorem rule_a75a1106ebe2_46 (x : Record) :
    review check_a75a1106ebe2_46 x = .missing ↔ gap check_a75a1106ebe2_46 x :=
  missing_iff check_a75a1106ebe2_46 x
example : tests check_a75a1106ebe2_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十九条（节选）　市、区人民政府及其社会救助管理部门应当加强对社会救助工作的监督检查，完善相关监督管理制度。
并列两项任务
-/
def check_f63336d1b683_49 : Rule := ⟨"市、区人民政府及其社会救助管理部门", "加强对社会救助工作的监督检查", "完善相关监督管理制度", []⟩
theorem rule_f63336d1b683_49 (x : Record) :
    review check_f63336d1b683_49 x = .missing ↔ gap check_f63336d1b683_49 x :=
  missing_iff check_f63336d1b683_49 x
example : tests check_f63336d1b683_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十六条（节选）　商业楼宇的业主、使用方、物业服务企业应当接受乡镇、街道综治委以及公安机关的指导，落实本楼宇社会治安综合治理的各项措施。
并列两项任务
-/
def check_b665fd80fd95_16 : Rule := ⟨"商业楼宇的业主、使用方、物业服务企业", "接受乡镇、街道综治委以及公安机关的指导", "落实本楼宇社会治安综合治理的各项措施", []⟩
theorem rule_b665fd80fd95_16 (x : Record) :
    review check_b665fd80fd95_16 x = .missing ↔ gap check_b665fd80fd95_16 x :=
  missing_iff check_b665fd80fd95_16 x
example : tests check_b665fd80fd95_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十七条（节选）　公安机关、司法行政机关应当加强对管制、缓刑、假释、暂予监外执行以及剥夺政治权利并在社会上服刑人员的刑罚执行工作，健全制度、规范管理、严格执法，并指导居（村）民委员会以及专业社会组织协助开展社区矫正的相关工作。
并列三项任务
-/
def check_b665fd80fd95_27 : Rule := ⟨"公安机关、司法行政机关", "加强对管制、缓刑、假释、暂予监外执行以及剥夺政治权利并在社会上服刑人员的刑罚执行工作", "健全制度、规范管理、严格执法", ["并指导居（村）民委员会以及专业社会组织协助开展社区矫正的相关工作"]⟩
theorem rule_b665fd80fd95_27 (x : Record) :
    review check_b665fd80fd95_27 x = .missing ↔ gap check_b665fd80fd95_27 x :=
  missing_iff check_b665fd80fd95_27 x
example : tests check_b665fd80fd95_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十条（节选）　禁毒委员会应当完善禁毒宣传教育考核评估机制，提高禁毒宣传教育效果。
并列两项任务
-/
def check_65323869b786_10 : Rule := ⟨"禁毒委员会", "完善禁毒宣传教育考核评估机制", "提高禁毒宣传教育效果", []⟩
theorem rule_65323869b786_10 (x : Record) :
    review check_65323869b786_10 x = .missing ↔ gap check_65323869b786_10 x :=
  missing_iff check_65323869b786_10 x
example : tests check_65323869b786_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第四十八条（节选）　市和区人民政府及公安、司法行政、卫生健康、人力资源社会保障、财政等部门应当采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险。
并列三项任务
-/
def check_65323869b786_48 : Rule := ⟨"市和区人民政府及公安、司法行政、卫生健康、人力资源社会保障、财政等部门", "采取措施", "加强对禁毒工作人员的职业保护", ["防范和减少禁毒工作中的职业风险"]⟩
theorem rule_65323869b786_48 (x : Record) :
    review check_65323869b786_48 x = .missing ↔ gap check_65323869b786_48 x :=
  missing_iff check_65323869b786_48 x
example : tests check_65323869b786_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四条（节选）　市、相关区人民政府应当加强种子管理和专业技术人才队伍建设，健全种子管理和技术服务体系。
并列两项任务
-/
def check_9e25e61ea8fc_4 : Rule := ⟨"市、相关区人民政府", "加强种子管理和专业技术人才队伍建设", "健全种子管理和技术服务体系", []⟩
theorem rule_9e25e61ea8fc_4 (x : Record) :
    review check_9e25e61ea8fc_4 x = .missing ↔ gap check_9e25e61ea8fc_4 x :=
  missing_iff check_9e25e61ea8fc_4 x
example : tests check_9e25e61ea8fc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第九条（节选）　市域外农场行政管理机构和市农业农村、林业部门应当加强与农场所在地人民政府沟通，推进域外农场的种子工作。
并列两项任务
-/
def check_9e25e61ea8fc_9 : Rule := ⟨"市域外农场行政管理机构和市农业农村、林业部门", "加强与农场所在地人民政府沟通", "推进域外农场的种子工作", []⟩
theorem rule_9e25e61ea8fc_9 (x : Record) :
    review check_9e25e61ea8fc_9 x = .missing ↔ gap check_9e25e61ea8fc_9 x :=
  missing_iff check_9e25e61ea8fc_9 x
example : tests check_9e25e61ea8fc_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十一条（节选）　市、区人民政府及农业农村、林业、科技、教育等部门应当支持高等院校、科研机构等加强种业基础性、前沿性和应用技术研究以及生物育种技术研究，开展常规作物、主要造林树种育种和无性繁殖材料选育等公益性研究。
并列两项任务
-/
def check_9e25e61ea8fc_21 : Rule := ⟨"市、区人民政府及农业农村、林业、科技、教育等部门", "支持高等院校、科研机构等加强种业基础性、前沿性和应用技术研究以及生物育种技术研究", "开展常规作物、主要造林树种育种和无性繁殖材料选育等公益性研究", []⟩
theorem rule_9e25e61ea8fc_21 (x : Record) :
    review check_9e25e61ea8fc_21 x = .missing ↔ gap check_9e25e61ea8fc_21 x :=
  missing_iff check_9e25e61ea8fc_21 x
example : tests check_9e25e61ea8fc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十四条（节选）　市人民政府应当落实国家南繁科研育种基地建设规划，支持上海南繁科研育种基地建设，加大科研支持力度，完善相关配套设施，提升服务水平。
并列五项任务
-/
def check_9e25e61ea8fc_24 : Rule := ⟨"市人民政府", "落实国家南繁科研育种基地建设规划", "支持上海南繁科研育种基地建设", ["加大科研支持力度", "完善相关配套设施", "提升服务水平"]⟩
theorem rule_9e25e61ea8fc_24 (x : Record) :
    review check_9e25e61ea8fc_24 x = .missing ↔ gap check_9e25e61ea8fc_24 x :=
  missing_iff check_9e25e61ea8fc_24 x
example : tests check_9e25e61ea8fc_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十九条（节选）　市规划资源、农业农村、林业部门应当支持种业公益性基础设施建设，保障种质资源保护和种子研发、试验示范、生产所必需的农业、林业用地和必要的生产生活用地合理需求；
并列两项任务
-/
def check_9e25e61ea8fc_39 : Rule := ⟨"市规划资源、农业农村、林业部门", "支持种业公益性基础设施建设", "保障种质资源保护和种子研发、试验示范、生产所必需的农业、林业用地和必要的生产生活用地合理需求", []⟩
theorem rule_9e25e61ea8fc_39 (x : Record) :
    review check_9e25e61ea8fc_39 x = .missing ↔ gap check_9e25e61ea8fc_39 x :=
  missing_iff check_9e25e61ea8fc_39 x
example : tests check_9e25e61ea8fc_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十条（节选）　市农业农村、林业部门应当支持研发具有自主知识产权的植物新品种，加强实质性派生品种管理，提升植物新品种保护水平，促进种业自主创新、原始创新。
并列四项任务
-/
def check_9e25e61ea8fc_40 : Rule := ⟨"市农业农村、林业部门", "支持研发具有自主知识产权的植物新品种", "加强实质性派生品种管理", ["提升植物新品种保护水平", "促进种业自主创新、原始创新"]⟩
theorem rule_9e25e61ea8fc_40 (x : Record) :
    review check_9e25e61ea8fc_40 x = .missing ↔ gap check_9e25e61ea8fc_40 x :=
  missing_iff check_9e25e61ea8fc_40 x
example : tests check_9e25e61ea8fc_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十三条（节选）　高等学校、科研院所和职业学校应当建立健全科普工作组织和激励机制，鼓励和动员科技工作者、教师、在校学生创作科普作品，开展面向社会的科普活动。
并列三项任务
-/
def check_0001d21d3106_13 : Rule := ⟨"高等学校、科研院所和职业学校", "建立健全科普工作组织和激励机制", "鼓励和动员科技工作者、教师、在校学生创作科普作品", ["开展面向社会的科普活动"]⟩
theorem rule_0001d21d3106_13 (x : Record) :
    review check_0001d21d3106_13 x = .missing ↔ gap check_0001d21d3106_13 x :=
  missing_iff check_0001d21d3106_13 x
example : tests check_0001d21d3106_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十一条（节选）　市科技部门应当制定上海科技节活动方案，确定科普主题和主要科普活动计划，组织协调和指导相关单位开展主题科普活动。
并列三项任务
-/
def check_0001d21d3106_31 : Rule := ⟨"市科技部门", "制定上海科技节活动方案", "确定科普主题和主要科普活动计划", ["组织协调和指导相关单位开展主题科普活动"]⟩
theorem rule_0001d21d3106_31 (x : Record) :
    review check_0001d21d3106_31 x = .missing ↔ gap check_0001d21d3106_31 x :=
  missing_iff check_0001d21d3106_31 x
example : tests check_0001d21d3106_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十三条（节选）　市、区人民政府应当加强科普队伍建设，扩大队伍规模，优化队伍结构。
并列三项任务
-/
def check_0001d21d3106_33 : Rule := ⟨"市、区人民政府", "加强科普队伍建设", "扩大队伍规模", ["优化队伍结构"]⟩
theorem rule_0001d21d3106_33 (x : Record) :
    review check_0001d21d3106_33 x = .missing ↔ gap check_0001d21d3106_33 x :=
  missing_iff check_0001d21d3106_33 x
example : tests check_0001d21d3106_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十八条（节选）　市、区人民政府应当建立科技服务业支持机制，促进科技服务业专业化、市场化、国际化发展，支持科技服务机构集聚。
并列三项任务
-/
def check_c4b09f2502ad_18 : Rule := ⟨"市、区人民政府", "建立科技服务业支持机制", "促进科技服务业专业化、市场化、国际化发展", ["支持科技服务机构集聚"]⟩
theorem rule_c4b09f2502ad_18 (x : Record) :
    review check_c4b09f2502ad_18 x = .missing ↔ gap check_c4b09f2502ad_18 x :=
  missing_iff check_c4b09f2502ad_18 x
example : tests check_c4b09f2502ad_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十二条（节选）　市、区人民政府及其相关部门应当创新方式支持投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研发机构发展，建立分类支持机制。
并列两项任务
-/
def check_c4b09f2502ad_22 : Rule := ⟨"市、区人民政府及其相关部门", "创新方式支持投入主体多元化、管理制度现代化、运行机制市场化、用人机制灵活化的新型研发机构发展", "建立分类支持机制", []⟩
theorem rule_c4b09f2502ad_22 (x : Record) :
    review check_c4b09f2502ad_22 x = .missing ↔ gap check_c4b09f2502ad_22 x :=
  missing_iff check_c4b09f2502ad_22 x
example : tests check_c4b09f2502ad_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四十一条（节选）　市、区人民政府应当加强财政科技投入的统筹与联动管理，优化整合财政科技投入资金，提高资金使用效益。
并列三项任务
-/
def check_c4b09f2502ad_41 : Rule := ⟨"市、区人民政府", "加强财政科技投入的统筹与联动管理", "优化整合财政科技投入资金", ["提高资金使用效益"]⟩
theorem rule_c4b09f2502ad_41 (x : Record) :
    review check_c4b09f2502ad_41 x = .missing ↔ gap check_c4b09f2502ad_41 x :=
  missing_iff check_c4b09f2502ad_41 x
example : tests check_c4b09f2502ad_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十六条（节选）　农业农村部门应当提供良种信息服务，引导粮食生产者种植优质、高产的粮食品种，提高粮食单产和效益。
并列三项任务
-/
def check_184b7bdb6999_16 : Rule := ⟨"农业农村部门", "提供良种信息服务", "引导粮食生产者种植优质、高产的粮食品种", ["提高粮食单产和效益"]⟩
theorem rule_184b7bdb6999_16 (x : Record) :
    review check_184b7bdb6999_16 x = .missing ↔ gap check_184b7bdb6999_16 x :=
  missing_iff check_184b7bdb6999_16 x
example : tests check_184b7bdb6999_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十九条（节选）　市、区人民政府应当建立健全引导激励与惩戒教育相结合的机制，加强对粮食节约工作的领导和监督管理。
并列两项任务
-/
def check_184b7bdb6999_49 : Rule := ⟨"市、区人民政府", "建立健全引导激励与惩戒教育相结合的机制", "加强对粮食节约工作的领导和监督管理", []⟩
theorem rule_184b7bdb6999_49 (x : Record) :
    review check_184b7bdb6999_49 x = .missing ↔ gap check_184b7bdb6999_49 x :=
  missing_iff check_184b7bdb6999_49 x
example : tests check_184b7bdb6999_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第五十六条（节选）　有关科研院所、大专院校、医疗机构应当加强精神障碍的预防、诊断、治疗、康复的基础研究和临床研究，提高精神卫生服务水平。
并列两项任务
-/
def check_fa1fa3a5574d_56 : Rule := ⟨"有关科研院所、大专院校、医疗机构", "加强精神障碍的预防、诊断、治疗、康复的基础研究和临床研究", "提高精神卫生服务水平", []⟩
theorem rule_fa1fa3a5574d_56 (x : Record) :
    review check_fa1fa3a5574d_56 x = .missing ↔ gap check_fa1fa3a5574d_56 x :=
  missing_iff check_fa1fa3a5574d_56 x
example : tests check_fa1fa3a5574d_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十条（节选）　市和区、县人民政府应当采取措施促进福利企业发展，扶持有劳动能力的精神障碍患者从事力所能及的工作，帮助精神障碍患者融入社会。
并列三项任务
-/
def check_fa1fa3a5574d_60 : Rule := ⟨"市和区、县人民政府", "采取措施促进福利企业发展", "扶持有劳动能力的精神障碍患者从事力所能及的工作", ["帮助精神障碍患者融入社会"]⟩
theorem rule_fa1fa3a5574d_60 (x : Record) :
    review check_fa1fa3a5574d_60 x = .missing ↔ gap check_fa1fa3a5574d_60 x :=
  missing_iff check_fa1fa3a5574d_60 x
example : tests check_fa1fa3a5574d_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第六十二条（节选）　行业自律组织应当加强本行业从业机构和人员的自我监督和管理，促进本行业服务水平的提高。
并列两项任务
-/
def check_fa1fa3a5574d_62 : Rule := ⟨"行业自律组织", "加强本行业从业机构和人员的自我监督和管理", "促进本行业服务水平的提高", []⟩
theorem rule_fa1fa3a5574d_62 (x : Record) :
    review check_fa1fa3a5574d_62 x = .missing ↔ gap check_fa1fa3a5574d_62 x :=
  missing_iff check_fa1fa3a5574d_62 x
example : tests check_fa1fa3a5574d_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第二十六条（节选）　宣传、文化旅游等部门应当加强红色资源相关信息应用平台建设，推进红色资源的在线集中推广和宣传展示。
并列两项任务
-/
def check_37432314a98e_26 : Rule := ⟨"宣传、文化旅游等部门", "加强红色资源相关信息应用平台建设", "推进红色资源的在线集中推广和宣传展示", []⟩
theorem rule_37432314a98e_26 (x : Record) :
    review check_37432314a98e_26 x = .missing ↔ gap check_37432314a98e_26 x :=
  missing_iff check_37432314a98e_26 x
example : tests check_37432314a98e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第三十九条（节选）　市和区绿化管理部门应当加强对绿化建设和养护的监督检查，及时处理对破坏绿化和绿化设施行为的投诉和举报。
并列两项任务
-/
def check_56ed3d6c96c9_39 : Rule := ⟨"市和区绿化管理部门", "加强对绿化建设和养护的监督检查", "及时处理对破坏绿化和绿化设施行为的投诉和举报", []⟩
theorem rule_56ed3d6c96c9_39 (x : Record) :
    review check_56ed3d6c96c9_39 x = .missing ↔ gap check_56ed3d6c96c9_39 x :=
  missing_iff check_56ed3d6c96c9_39 x
example : tests check_56ed3d6c96c9_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域内绿色建筑工作的领导，统筹推进绿色建筑相关工作。
并列两项任务
-/
def check_83b95ecc25f1_4 : Rule := ⟨"市、区人民政府", "加强对本行政区域内绿色建筑工作的领导", "统筹推进绿色建筑相关工作", []⟩
theorem rule_83b95ecc25f1_4 (x : Record) :
    review check_83b95ecc25f1_4 x = .missing ↔ gap check_83b95ecc25f1_4 x :=
  missing_iff check_83b95ecc25f1_4 x
example : tests check_83b95ecc25f1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十五条（节选）　市住房城乡建设管理、市场监管、经济信息化等部门应当加强绿色建材的监督管理，加快推进绿色建材的应用推广。
并列两项任务
-/
def check_83b95ecc25f1_15 : Rule := ⟨"市住房城乡建设管理、市场监管、经济信息化等部门", "加强绿色建材的监督管理", "加快推进绿色建材的应用推广", []⟩
theorem rule_83b95ecc25f1_15 (x : Record) :
    review check_83b95ecc25f1_15 x = .missing ↔ gap check_83b95ecc25f1_15 x :=
  missing_iff check_83b95ecc25f1_15 x
example : tests check_83b95ecc25f1_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十一条（节选）　职业学校应当建立和完善教职工代表大会等组织形式，支持保障教师和学生依法、依章程参与学校管理。
并列两项任务
-/
def check_e2b9ecad8a81_21 : Rule := ⟨"职业学校", "建立和完善教职工代表大会等组织形式", "支持保障教师和学生依法、依章程参与学校管理", []⟩
theorem rule_e2b9ecad8a81_21 (x : Record) :
    review check_e2b9ecad8a81_21 x = .missing ↔ gap check_e2b9ecad8a81_21 x :=
  missing_iff check_e2b9ecad8a81_21 x
example : tests check_e2b9ecad8a81_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第五十七条（节选）　职业学校和职业培训机构应当发布职业教育质量年度报告，接受社会监督。
并列两项任务
-/
def check_e2b9ecad8a81_57 : Rule := ⟨"职业学校和职业培训机构", "发布职业教育质量年度报告", "接受社会监督", []⟩
theorem rule_e2b9ecad8a81_57 (x : Record) :
    review check_e2b9ecad8a81_57 x = .missing ↔ gap check_e2b9ecad8a81_57 x :=
  missing_iff check_e2b9ecad8a81_57 x
example : tests check_e2b9ecad8a81_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第六条（节选）　市、区交通行政管理部门应当推进航道信息化、智能化建设，运用先进科技手段，建立航道河床、航标、水文、船舶流量等数据的收集、分析系统和公共服务平台，提升航道服务和管理水平。
并列四项任务
-/
def check_3b2b686147cd_6 : Rule := ⟨"市、区交通行政管理部门", "推进航道信息化、智能化建设", "运用先进科技手段", ["建立航道河床、航标、水文、船舶流量等数据的收集、分析系统和公共服务平台", "提升航道服务和管理水平"]⟩
theorem rule_3b2b686147cd_6 (x : Record) :
    review check_3b2b686147cd_6 x = .missing ↔ gap check_3b2b686147cd_6 x :=
  missing_iff check_3b2b686147cd_6 x
example : tests check_3b2b686147cd_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十九条（节选）　市、区交通行政管理部门应当推进内河航道图的数字化建设，运用现代科技手段为通航船舶提供水深变化、碍航物、桥区通航净空等航道公共服务信息。
并列两项任务
-/
def check_3b2b686147cd_19 : Rule := ⟨"市、区交通行政管理部门", "推进内河航道图的数字化建设", "运用现代科技手段为通航船舶提供水深变化、碍航物、桥区通航净空等航道公共服务信息", []⟩
theorem rule_3b2b686147cd_19 (x : Record) :
    review check_3b2b686147cd_19 x = .missing ↔ gap check_3b2b686147cd_19 x :=
  missing_iff check_3b2b686147cd_19 x
example : tests check_3b2b686147cd_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十七条（节选）　市、区交通行政管理部门和国家海事管理机构应当加强对桥区水域船舶通行的监管，保护桥梁安全和桥区水域的良好通航环境。
并列两项任务
-/
def check_3b2b686147cd_27 : Rule := ⟨"市、区交通行政管理部门和国家海事管理机构", "加强对桥区水域船舶通行的监管", "保护桥梁安全和桥区水域的良好通航环境", []⟩
theorem rule_3b2b686147cd_27 (x : Record) :
    review check_3b2b686147cd_27 x = .missing ↔ gap check_3b2b686147cd_27 x :=
  missing_iff check_3b2b686147cd_27 x
example : tests check_3b2b686147cd_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第二十三条（节选）　产业园区管理机构应当建立完善园区节水工作制度，督促园区内企业落实节水要求。
并列两项任务
-/
def check_00e95d6e8d64_23 : Rule := ⟨"产业园区管理机构", "建立完善园区节水工作制度", "督促园区内企业落实节水要求", []⟩
theorem rule_00e95d6e8d64_23 (x : Record) :
    review check_00e95d6e8d64_23 x = .missing ↔ gap check_00e95d6e8d64_23 x :=
  missing_iff check_00e95d6e8d64_23 x
example : tests check_00e95d6e8d64_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第四十条（节选）　使用细胞治疗药品的医疗机构应当设置符合细胞治疗药品交接、验收等要求的场所和设备，建立完善交接验收制度，做好过程记录并留档备查。
并列三项任务
-/
def check_0b9a2e7e1cb4_40 : Rule := ⟨"使用细胞治疗药品的医疗机构", "设置符合细胞治疗药品交接、验收等要求的场所和设备", "建立完善交接验收制度", ["做好过程记录并留档备查"]⟩
theorem rule_0b9a2e7e1cb4_40 (x : Record) :
    review check_0b9a2e7e1cb4_40 x = .missing ↔ gap check_0b9a2e7e1cb4_40 x :=
  missing_iff check_0b9a2e7e1cb4_40 x
example : tests check_0b9a2e7e1cb4_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第七条（节选）　本市各级人民政府应当加强野生动物保护的宣传教育和科学知识普及工作，鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护法律法规、生态保护等知识的宣传活动；
并列两项任务
-/
def check_60f84f94d5f0_7 : Rule := ⟨"本市各级人民政府", "加强野生动物保护的宣传教育和科学知识普及工作", "鼓励和支持基层群众性自治组织、社会组织、企业事业单位、志愿者开展野生动物保护法律法规、生态保护等知识的宣传活动", []⟩
theorem rule_60f84f94d5f0_7 (x : Record) :
    review check_60f84f94d5f0_7 x = .missing ↔ gap check_60f84f94d5f0_7 x :=
  missing_iff check_60f84f94d5f0_7 x
example : tests check_60f84f94d5f0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第十八条（节选）　野生动物保护主管部门应当加强对有关活动的指导、监督，提升市野生动物栖息地生态服务功能，促进与周边社区的协调发展。
并列三项任务
-/
def check_60f84f94d5f0_18 : Rule := ⟨"野生动物保护主管部门", "加强对有关活动的指导、监督", "提升市野生动物栖息地生态服务功能", ["促进与周边社区的协调发展"]⟩
theorem rule_60f84f94d5f0_18 (x : Record) :
    review check_60f84f94d5f0_18 x = .missing ↔ gap check_60f84f94d5f0_18 x :=
  missing_iff check_60f84f94d5f0_18 x
example : tests check_60f84f94d5f0_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第三十二条（节选）　餐饮、养殖、广告、电子商务、快递、会展等相关行业协会应当加强行业自律，依法制定和组织实施本行业自律规范，开展业务培训，督促会员单位落实野生动物保护要求。
并列四项任务
-/
def check_60f84f94d5f0_32 : Rule := ⟨"餐饮、养殖、广告、电子商务、快递、会展等相关行业协会", "加强行业自律", "依法制定和组织实施本行业自律规范", ["开展业务培训", "督促会员单位落实野生动物保护要求"]⟩
theorem rule_60f84f94d5f0_32 (x : Record) :
    review check_60f84f94d5f0_32 x = .missing ↔ gap check_60f84f94d5f0_32 x :=
  missing_iff check_60f84f94d5f0_32 x
example : tests check_60f84f94d5f0_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第二十八条（节选）　铁路安全监管部门、铁路运输企业应当加强与本市应急、公安、卫生健康、生态环境、规划资源、水务、气象等部门以及消防救援机构的协作，建立健全预警信息互通机制。
并列两项任务
-/
def check_3e5067337c17_28 : Rule := ⟨"铁路安全监管部门、铁路运输企业", "加强与本市应急、公安、卫生健康、生态环境、规划资源、水务、气象等部门以及消防救援机构的协作", "建立健全预警信息互通机制", []⟩
theorem rule_3e5067337c17_28 (x : Record) :
    review check_3e5067337c17_28 x = .missing ↔ gap check_3e5067337c17_28 x :=
  missing_iff check_3e5067337c17_28 x
example : tests check_3e5067337c17_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第九条（节选）　市和区、县人民政府应当加强对非物质文化遗产保护工作的宣传，提高全社会保护非物质文化遗产的意识。
并列两项任务
-/
def check_866ab8169fa6_9 : Rule := ⟨"市和区、县人民政府", "加强对非物质文化遗产保护工作的宣传", "提高全社会保护非物质文化遗产的意识", []⟩
theorem rule_866ab8169fa6_9 (x : Record) :
    review check_866ab8169fa6_9 x = .missing ↔ gap check_866ab8169fa6_9 x :=
  missing_iff check_866ab8169fa6_9 x
example : tests check_866ab8169fa6_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十七条（节选）　市、区人大常委会和乡、镇人民代表大会应当监督本级政府及其部门的预算绩效管理情况，加强对重点支出和重大项目绩效目标、绩效评价结果的审查监督。
并列两项任务
-/
def check_9b22b1f1488f_17 : Rule := ⟨"市、区人大常委会和乡、镇人民代表大会", "监督本级政府及其部门的预算绩效管理情况", "加强对重点支出和重大项目绩效目标、绩效评价结果的审查监督", []⟩
theorem rule_9b22b1f1488f_17 (x : Record) :
    review check_9b22b1f1488f_17 x = .missing ↔ gap check_9b22b1f1488f_17 x :=
  missing_iff check_9b22b1f1488f_17 x
example : tests check_9b22b1f1488f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第五十三条（节选）　市和区人民代表大会、人大常委会应当加强对本级政府债务风险管控的监督，推进政府债务信息公开透明，加强对本级政府及其部门、地方国有企业融资行为的监督。
并列三项任务
-/
def check_9b22b1f1488f_53 : Rule := ⟨"市和区人民代表大会、人大常委会", "加强对本级政府债务风险管控的监督", "推进政府债务信息公开透明", ["加强对本级政府及其部门、地方国有企业融资行为的监督"]⟩
theorem rule_9b22b1f1488f_53 (x : Record) :
    review check_9b22b1f1488f_53 x = .missing ↔ gap check_9b22b1f1488f_53 x :=
  missing_iff check_9b22b1f1488f_53 x
example : tests check_9b22b1f1488f_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十六条（节选）　专业服务机构应当建立信用承诺制度，接受审计监督、社会监督和舆论监督。
并列两项任务
-/
def check_861079669184_16 : Rule := ⟨"专业服务机构", "建立信用承诺制度", "接受审计监督、社会监督和舆论监督", []⟩
theorem rule_861079669184_16 (x : Record) :
    review check_861079669184_16 x = .missing ↔ gap check_861079669184_16 x :=
  missing_iff check_861079669184_16 x
example : tests check_861079669184_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十三条（节选）　市、区公安机关应当确定专门机构，指导、监督和管理未成年人保护及预防未成年人犯罪工作。
并列两项任务
-/
def check_861079669184_43 : Rule := ⟨"市、区公安机关", "确定专门机构", "指导、监督和管理未成年人保护及预防未成年人犯罪工作", []⟩
theorem rule_861079669184_43 (x : Record) :
    review check_861079669184_43 x = .missing ↔ gap check_861079669184_43 x :=
  missing_iff check_861079669184_43 x
example : tests check_861079669184_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十八条（节选）　市、区人民政府应当制定食用农产品生产基地规划，加强食用农产品生产基地标准化建设。
并列两项任务
-/
def check_aabc3adf7d85_48 : Rule := ⟨"市、区人民政府", "制定食用农产品生产基地规划", "加强食用农产品生产基地标准化建设", []⟩
theorem rule_aabc3adf7d85_48 (x : Record) :
    review check_aabc3adf7d85_48 x = .missing ↔ gap check_aabc3adf7d85_48 x :=
  missing_iff check_aabc3adf7d85_48 x
example : tests check_aabc3adf7d85_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第六条（节选）　市和区人民政府应当建立饮用水水源保护生态补偿财政转移支付等相关制度，促进饮用水水源保护地区和其他地区的协调发展。
并列两项任务
-/
def check_7cffcf441d6c_6 : Rule := ⟨"市和区人民政府", "建立饮用水水源保护生态补偿财政转移支付等相关制度", "促进饮用水水源保护地区和其他地区的协调发展", []⟩
theorem rule_7cffcf441d6c_6 (x : Record) :
    review check_7cffcf441d6c_6 x = .missing ↔ gap check_7cffcf441d6c_6 x :=
  missing_iff check_7cffcf441d6c_6 x
example : tests check_7cffcf441d6c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第七条（节选）　市生态环境、水务等有关行政管理部门应当加强与太湖流域、长江流域的管理机构以及有关省市相关部门的联系和沟通，协调做好本市饮用水水源的污染防治工作。
并列两项任务
-/
def check_7cffcf441d6c_7 : Rule := ⟨"市生态环境、水务等有关行政管理部门", "加强与太湖流域、长江流域的管理机构以及有关省市相关部门的联系和沟通", "协调做好本市饮用水水源的污染防治工作", []⟩
theorem rule_7cffcf441d6c_7 (x : Record) :
    review check_7cffcf441d6c_7 x = .missing ↔ gap check_7cffcf441d6c_7 x :=
  missing_iff check_7cffcf441d6c_7 x
example : tests check_7cffcf441d6c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第十四条（节选）　市教育、发展改革、人力资源社会保障、经济信息化等部门应当采取措施，促进校企合作、产教融合，引导高等专科学校和高等职业学校特色发展，推动应用型本科高等学校建设，深化专业学位研究生教育综合改革，并建立和完善高等专科和高等职业、应用型本科、专业学位研究生教育相衔接的应用型人才培养体系。
并列六项任务
-/
def check_5afeaa5b644d_14 : Rule := ⟨"市教育、发展改革、人力资源社会保障、经济信息化等部门", "采取措施", "促进校企合作、产教融合", ["引导高等专科学校和高等职业学校特色发展", "推动应用型本科高等学校建设", "深化专业学位研究生教育综合改革", "并建立和完善高等专科和高等职业、应用型本科、专业学位研究生教育相衔接的应用型人才培养体系"]⟩
theorem rule_5afeaa5b644d_14 (x : Record) :
    review check_5afeaa5b644d_14 x = .missing ↔ gap check_5afeaa5b644d_14 x :=
  missing_iff check_5afeaa5b644d_14 x
example : tests check_5afeaa5b644d_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第十七条（节选）　高等学校应当开展诚信教育，加强学生思想品德考核。
并列两项任务
-/
def check_5afeaa5b644d_17 : Rule := ⟨"高等学校", "开展诚信教育", "加强学生思想品德考核", []⟩
theorem rule_5afeaa5b644d_17 (x : Record) :
    review check_5afeaa5b644d_17 x = .missing ↔ gap check_5afeaa5b644d_17 x :=
  missing_iff check_5afeaa5b644d_17 x
example : tests check_5afeaa5b644d_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十七条（节选）　高等学校应当维护学校教育教学秩序和生活秩序，保障学生正常学习和生活；
并列两项任务
-/
def check_5afeaa5b644d_27 : Rule := ⟨"高等学校", "维护学校教育教学秩序和生活秩序", "保障学生正常学习和生活", []⟩
theorem rule_5afeaa5b644d_27 (x : Record) :
    review check_5afeaa5b644d_27 x = .missing ↔ gap check_5afeaa5b644d_27 x :=
  missing_iff check_5afeaa5b644d_27 x
example : tests check_5afeaa5b644d_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第二十八条（节选）　高等学校应当健全职业指导和服务体系，加强创新创业教学和实践，提升学生就业和创业能力；
并列三项任务
-/
def check_5afeaa5b644d_28 : Rule := ⟨"高等学校", "健全职业指导和服务体系", "加强创新创业教学和实践", ["提升学生就业和创业能力"]⟩
theorem rule_5afeaa5b644d_28 (x : Record) :
    review check_5afeaa5b644d_28 x = .missing ↔ gap check_5afeaa5b644d_28 x :=
  missing_iff check_5afeaa5b644d_28 x
example : tests check_5afeaa5b644d_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第四十九条（节选）　市教育、经济信息化等部门应当采取措施，推进本市高等教育信息化建设，建立以现代信息网络技术为支撑的教育教学和管理服务体系。
并列三项任务
-/
def check_5afeaa5b644d_49 : Rule := ⟨"市教育、经济信息化等部门", "采取措施", "推进本市高等教育信息化建设", ["建立以现代信息网络技术为支撑的教育教学和管理服务体系"]⟩
theorem rule_5afeaa5b644d_49 (x : Record) :
    review check_5afeaa5b644d_49 x = .missing ↔ gap check_5afeaa5b644d_49 x :=
  missing_iff check_5afeaa5b644d_49 x
example : tests check_5afeaa5b644d_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十九条（节选）　市港口行政管理部门应当依法制定可能危及社会公共安全的港口危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系。
并列两项任务
-/
def check_f3a39d0f87f2_29 : Rule := ⟨"市港口行政管理部门", "依法制定可能危及社会公共安全的港口危险货物事故应急预案、重大生产安全事故的旅客紧急疏散和救援预案以及预防自然灾害预案", "建立健全港口重大生产安全事故的应急救援体系", []⟩
theorem rule_f3a39d0f87f2_29 (x : Record) :
    review check_f3a39d0f87f2_29 x = .missing ↔ gap check_f3a39d0f87f2_29 x :=
  missing_iff check_f3a39d0f87f2_29 x
example : tests check_f3a39d0f87f2_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
