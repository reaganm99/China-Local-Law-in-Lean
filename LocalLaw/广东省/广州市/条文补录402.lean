import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十四条（节选）　该机动车未维修合格的，不得上道路行驶。
条件禁止
-/
def check_a1515c96c81a_24 : Clause := .ban "该机动车未维修合格的" "" "上道路行驶"
theorem rule_a1515c96c81a_24 (f : Key → Fact) :
    evaluate check_a1515c96c81a_24 f = .opposed ↔ Opposed check_a1515c96c81a_24 f :=
  opposed_iff _ _
example : probes check_a1515c96c81a_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十四条（节选）　已经建设的，应当按照森林公园总体规划逐步迁出。
条件义务
-/
def check_0b64f3448075_14 : Clause := .duty "已经建设的" "" "按照森林公园总体规划逐步迁出"
theorem rule_0b64f3448075_14 (f : Key → Fact) :
    evaluate check_0b64f3448075_14 f = .opposed ↔ Opposed check_0b64f3448075_14 f :=
  opposed_iff _ _
example : probes check_0b64f3448075_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三条（节选）　各级人民政府应当将残疾人事业所需经费列入财政预算，并根据当地社会和经济发展水平逐步增加。
并列义务
-/
def check_44d37c6babfb_3 : Clause := .both "各级人民政府" "将残疾人事业所需经费列入财政预算" "根据当地社会和经济发展水平逐步增加"
theorem rule_44d37c6babfb_3 (f : Key → Fact) :
    evaluate check_44d37c6babfb_3 f = .opposed ↔ Opposed check_44d37c6babfb_3 f :=
  opposed_iff _ _
example : probes check_44d37c6babfb_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十条（节选）　民办特殊教育学校或者机构接受义务教育阶段残疾适龄儿童、少年的，政府应当向其足额拨付义务教育经费。
条件义务
-/
def check_44d37c6babfb_20 : Clause := .duty "民办特殊教育学校或者机构接受义务教育阶段残疾适龄儿童、少年的" "政府" "向其足额拨付义务教育经费"
theorem rule_44d37c6babfb_20 (f : Key → Fact) :
    evaluate check_44d37c6babfb_20 f = .opposed ↔ Opposed check_44d37c6babfb_20 f :=
  opposed_iff _ _
example : probes check_44d37c6babfb_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十二条（节选）　市、区人民政府应当将特殊教育学校的建设纳入教育事业发展总体规划，并根据实际情况组织建设不同类型的特殊教育学校。
并列义务
-/
def check_44d37c6babfb_22 : Clause := .both "市、区人民政府" "将特殊教育学校的建设纳入教育事业发展总体规划" "根据实际情况组织建设不同类型的特殊教育学校"
theorem rule_44d37c6babfb_22 (f : Key → Fact) :
    evaluate check_44d37c6babfb_22 f = .opposed ↔ Opposed check_44d37c6babfb_22 f :=
  opposed_iff _ _
example : probes check_44d37c6babfb_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十五条（节选）　政府举办的各类职业教育、培训机构应当接收具有学习能力的残疾人参加职业技术培训，并且减收一半以上比例的培训费用。
并列义务
-/
def check_44d37c6babfb_25 : Clause := .both "政府举办的各类职业教育、培训机构" "接收具有学习能力的残疾人参加职业技术培训" "减收一半以上比例的培训费用"
theorem rule_44d37c6babfb_25 (f : Key → Fact) :
    evaluate check_44d37c6babfb_25 f = .opposed ↔ Opposed check_44d37c6babfb_25 f :=
  opposed_iff _ _
example : probes check_44d37c6babfb_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十九条（节选）　残疾人联合会发现有关单位未依法履行残疾人权益保障职责的，应当向有关行政管理部门提出意见或者建议。
条件义务
-/
def check_44d37c6babfb_49 : Clause := .duty "残疾人联合会发现有关单位未依法履行残疾人权益保障职责的" "" "向有关行政管理部门提出意见或者建议"
theorem rule_44d37c6babfb_49 (f : Key → Fact) :
    evaluate check_44d37c6babfb_49 f = .opposed ↔ Opposed check_44d37c6babfb_49 f :=
  opposed_iff _ _
example : probes check_44d37c6babfb_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十条（节选）　涉水建设工程以及河道疏浚、港池和航道整治的施工单位应当遵守建设工程文明施工的有关规定和文明施工的管理标准，并在施工现场醒目位置设置施工铭牌、张贴有关许可证件。
并列义务
-/
def check_d3b001ac09d2_20 : Clause := .both "涉水建设工程以及河道疏浚、港池和航道整治的施工单位" "遵守建设工程文明施工的有关规定和文明施工的管理标准" "在施工现场醒目位置设置施工铭牌、张贴有关许可证件"
theorem rule_d3b001ac09d2_20 (f : Key → Fact) :
    evaluate check_d3b001ac09d2_20 f = .opposed ↔ Opposed check_d3b001ac09d2_20 f :=
  opposed_iff _ _
example : probes check_d3b001ac09d2_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第三十五条（节选）　水域保洁需要增设水域环境卫生设施涉及控制性详细规划调整的，应当按照法定程序修改控制性详细规划。
条件义务
-/
def check_d3b001ac09d2_35 : Clause := .duty "水域保洁需要增设水域环境卫生设施涉及控制性详细规划调整的" "" "按照法定程序修改控制性详细规划"
theorem rule_d3b001ac09d2_35 (f : Key → Fact) :
    evaluate check_d3b001ac09d2_35 f = .opposed ↔ Opposed check_d3b001ac09d2_35 f :=
  opposed_iff _ _
example : probes check_d3b001ac09d2_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第三十七条（节选）　未经验收或者验收不合格的，不得使用。
条件禁止
-/
def check_d3b001ac09d2_37 : Clause := .ban "未经验收或者验收不合格的" "" "使用"
theorem rule_d3b001ac09d2_37 (f : Key → Fact) :
    evaluate check_d3b001ac09d2_37 f = .opposed ↔ Opposed check_d3b001ac09d2_37 f :=
  opposed_iff _ _
example : probes check_d3b001ac09d2_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十三条（节选）　生态环境行政管理部门应当依法对水功能区的水质状况进行监测，并及时向水务行政主管部门通报水质监测数据。
并列义务
-/
def check_d74ff28c1361_23 : Clause := .both "生态环境行政管理部门" "依法对水功能区的水质状况进行监测" "及时向水务行政主管部门通报水质监测数据"
theorem rule_d74ff28c1361_23 (f : Key → Fact) :
    evaluate check_d74ff28c1361_23 f = .opposed ↔ Opposed check_d74ff28c1361_23 f :=
  opposed_iff _ _
example : probes check_d74ff28c1361_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第二十七条（节选）　市生态环境行政管理部门应当将水污染物排放控制指标分解落实到排污单位，并向社会公布。
并列义务
-/
def check_d74ff28c1361_27 : Clause := .both "市生态环境行政管理部门" "将水污染物排放控制指标分解落实到排污单位" "向社会公布"
theorem rule_d74ff28c1361_27 (f : Key → Fact) :
    evaluate check_d74ff28c1361_27 f = .opposed ↔ Opposed check_d74ff28c1361_27 f :=
  opposed_iff _ _
example : probes check_d74ff28c1361_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十条（节选）　重点排污单位应当将自动监测设备与生态环境行政管理部门的监控设备联网，并保证自动监测设备正常运行。
并列义务
-/
def check_d74ff28c1361_30 : Clause := .both "重点排污单位" "将自动监测设备与生态环境行政管理部门的监控设备联网" "保证自动监测设备正常运行"
theorem rule_d74ff28c1361_30 (f : Key → Fact) :
    evaluate check_d74ff28c1361_30 f = .opposed ↔ Opposed check_d74ff28c1361_30 f :=
  opposed_iff _ _
example : probes check_d74ff28c1361_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十五条（节选）　在流溪河流域河道岸线功能分区、饮用水水源保护区从事建设活动的，应当符合河道岸线、饮用水水源保护、水污染防治等有关法律、法规和规划的要求。
条件义务
-/
def check_d74ff28c1361_35 : Clause := .duty "在流溪河流域河道岸线功能分区、饮用水水源保护区从事建设活动的" "" "符合河道岸线、饮用水水源保护、水污染防治等有关法律、法规和规划的要求"
theorem rule_d74ff28c1361_35 (f : Key → Fact) :
    evaluate check_d74ff28c1361_35 f = .opposed ↔ Opposed check_d74ff28c1361_35 f :=
  opposed_iff _ _
example : probes check_d74ff28c1361_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十九条（节选）　流溪河流域内区农业农村、林业园林行政管理部门应当会同同级生态环境、规划和自然资源行政管理部门定期监测本辖区内农业用地土壤污染情况，并及时将有关情况上报市农业农村、林业园林行政管理部门。
并列义务
-/
def check_d74ff28c1361_39 : Clause := .both "流溪河流域内区农业农村、林业园林行政管理部门" "会同同级生态环境、规划和自然资源行政管理部门定期监测本辖区内农业用地土壤污染情况" "及时将有关情况上报市农业农村、林业园林行政管理部门"
theorem rule_d74ff28c1361_39 (f : Key → Fact) :
    evaluate check_d74ff28c1361_39 f = .opposed ↔ Opposed check_d74ff28c1361_39 f :=
  opposed_iff _ _
example : probes check_d74ff28c1361_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五十三条（节选）　水务行政主管部门因堤防防汛抢险需要采取限制通行等措施的，交通运输、公安机关交通管理等有关部门应当配合。
条件义务
-/
def check_d74ff28c1361_53 : Clause := .duty "水务行政主管部门因堤防防汛抢险需要采取限制通行等措施的" "交通运输、公安机关交通管理等有关部门" "配合"
theorem rule_d74ff28c1361_53 (f : Key → Fact) :
    evaluate check_d74ff28c1361_53 f = .opposed ↔ Opposed check_d74ff28c1361_53 f :=
  opposed_iff _ _
example : probes check_d74ff28c1361_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十三条（节选）　机关、团体、企业、事业等单位应当结合场所特点编制、更新灭火和应急疏散预案，并每年至少组织一次有针对性的消防演练。
并列义务
-/
def check_6ed59a425910_23 : Clause := .both "机关、团体、企业、事业等单位" "结合场所特点编制、更新灭火和应急疏散预案" "每年至少组织一次有针对性的消防演练"
theorem rule_6ed59a425910_23 (f : Key → Fact) :
    evaluate check_6ed59a425910_23 f = .opposed ↔ Opposed check_6ed59a425910_23 f :=
  opposed_iff _ _
example : probes check_6ed59a425910_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第十二条（节选）　管护责任单位应当在湿地周边设立界标标示区界，并标明湿地类型、保护级别、湿地的行政主管部门和管护责任单位以及投诉举报电话。
并列义务
-/
def check_67d15eb20b3b_12 : Clause := .both "管护责任单位" "在湿地周边设立界标标示区界" "标明湿地类型、保护级别、湿地的行政主管部门和管护责任单位以及投诉举报电话"
theorem rule_67d15eb20b3b_12 (f : Key → Fact) :
    evaluate check_67d15eb20b3b_12 f = .opposed ↔ Opposed check_67d15eb20b3b_12 f :=
  opposed_iff _ _
example : probes check_67d15eb20b3b_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十九条（节选）　因国家、省重点建设项目和国防、水利、能源、交通等涉及公共利益的建设项目确需占用市级重要湿地或者改变其用途的，应当依法办理相应手续。
条件义务
-/
def check_67d15eb20b3b_39 : Clause := .duty "因国家、省重点建设项目和国防、水利、能源、交通等涉及公共利益的建设项目确需占用市级重要湿地或者改变其用途的" "" "依法办理相应手续"
theorem rule_67d15eb20b3b_39 (f : Key → Fact) :
    evaluate check_67d15eb20b3b_39 f = .opposed ↔ Opposed check_67d15eb20b3b_39 f :=
  opposed_iff _ _
example : probes check_67d15eb20b3b_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第四十六条（节选）　因农业生产需要建设有关生产设施、附属设施或者配套设施的，应当符合设施农用地管理有关规定。
条件义务
-/
def check_67d15eb20b3b_46 : Clause := .duty "因农业生产需要建设有关生产设施、附属设施或者配套设施的" "" "符合设施农用地管理有关规定"
theorem rule_67d15eb20b3b_46 (f : Key → Fact) :
    evaluate check_67d15eb20b3b_46 f = .opposed ↔ Opposed check_67d15eb20b3b_46 f :=
  opposed_iff _ _
example : probes check_67d15eb20b3b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第十一条（节选）　十四周岁以下未成年人燃放烟花爆竹的，应当由监护人陪同看护。
条件义务
-/
def check_f869bbc21598_11 : Clause := .duty "十四周岁以下未成年人燃放烟花爆竹的" "" "由监护人陪同看护"
theorem rule_f869bbc21598_11 (f : Key → Fact) :
    evaluate check_f869bbc21598_11 f = .opposed ↔ Opposed check_f869bbc21598_11 f :=
  opposed_iff _ _
example : probes check_f869bbc21598_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第十六条（节选）　燃气管理部门应当组织既有管道燃气设施普查，并督促管道燃气经营者落实更新改造方案。
并列义务
-/
def check_bec106dd19b2_16 : Clause := .both "燃气管理部门" "组织既有管道燃气设施普查" "督促管道燃气经营者落实更新改造方案"
theorem rule_bec106dd19b2_16 (f : Key → Fact) :
    evaluate check_bec106dd19b2_16 f = .opposed ↔ Opposed check_bec106dd19b2_16 f :=
  opposed_iff _ _
example : probes check_bec106dd19b2_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二十条（节选）　新建建筑使用管道燃气的，建设单位应当在燃气使用终端安装具有异常情况下切断供气并报警等功能的物联网智能燃气计量装置。
条件义务
-/
def check_bec106dd19b2_20 : Clause := .duty "新建建筑使用管道燃气的" "建设单位" "在燃气使用终端安装具有异常情况下切断供气并报警等功能的物联网智能燃气计量装置"
theorem rule_bec106dd19b2_20 (f : Key → Fact) :
    evaluate check_bec106dd19b2_20 f = .opposed ↔ Opposed check_bec106dd19b2_20 f :=
  opposed_iff _ _
example : probes check_bec106dd19b2_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二十四条（节选）　存放气瓶总重量超过一百千克的，应当设置符合国家、省要求的专用气瓶间。
条件义务
-/
def check_bec106dd19b2_24 : Clause := .duty "存放气瓶总重量超过一百千克的" "" "设置符合国家、省要求的专用气瓶间"
theorem rule_bec106dd19b2_24 (f : Key → Fact) :
    evaluate check_bec106dd19b2_24 f = .opposed ↔ Opposed check_bec106dd19b2_24 f :=
  opposed_iff _ _
example : probes check_bec106dd19b2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第二十七条（节选）　承租人向燃气经营者提出缴费申请并办理缴费手续的，出租人应当予以配合。
条件义务
-/
def check_bec106dd19b2_27 : Clause := .duty "承租人向燃气经营者提出缴费申请并办理缴费手续的" "出租人" "予以配合"
theorem rule_bec106dd19b2_27 (f : Key → Fact) :
    evaluate check_bec106dd19b2_27 f = .opposed ↔ Opposed check_bec106dd19b2_27 f :=
  opposed_iff _ _
example : probes check_bec106dd19b2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第七十四条（节选）　专营服务单位应当服务到物业服务区域内的最终用户，并向最终用户收取费用。
并列义务
-/
def check_0297df22a88d_74 : Clause := .both "专营服务单位" "服务到物业服务区域内的最终用户" "向最终用户收取费用"
theorem rule_0297df22a88d_74 (f : Key → Fact) :
    evaluate check_0297df22a88d_74 f = .opposed ↔ Opposed check_0297df22a88d_74 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_74 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第八十三条（节选）　维修、更新共用部位、共用设施设备的，相关业主、物业使用人应当予以配合。
条件义务
-/
def check_0297df22a88d_83 : Clause := .duty "维修、更新共用部位、共用设施设备的" "相关业主、物业使用人" "予以配合"
theorem rule_0297df22a88d_83 (f : Key → Fact) :
    evaluate check_0297df22a88d_83 f = .opposed ↔ Opposed check_0297df22a88d_83 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第八十四条（节选）　物业服务人确需临时挖掘道路、绿地、其他场地的，应当征得业主委员会的同意。
条件义务
-/
def check_0297df22a88d_84 : Clause := .duty "物业服务人确需临时挖掘道路、绿地、其他场地的" "" "征得业主委员会的同意"
theorem rule_0297df22a88d_84 (f : Key → Fact) :
    evaluate check_0297df22a88d_84 f = .opposed ↔ Opposed check_0297df22a88d_84 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第八十八条（节选）　装饰装修造成共用部位、共用设施设备损坏的，业主、物业使用人、装饰装修企业应当及时修复。
条件义务
-/
def check_0297df22a88d_88 : Clause := .duty "装饰装修造成共用部位、共用设施设备损坏的" "业主、物业使用人、装饰装修企业" "及时修复"
theorem rule_0297df22a88d_88 (f : Key → Fact) :
    evaluate check_0297df22a88d_88 f = .opposed ↔ Opposed check_0297df22a88d_88 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九十一条（节选）　业主拒不交纳维修资金的，业主委员会应当督促其限期交纳。
条件义务
-/
def check_0297df22a88d_91 : Clause := .duty "业主拒不交纳维修资金的" "业主委员会" "督促其限期交纳"
theorem rule_0297df22a88d_91 (f : Key → Fact) :
    evaluate check_0297df22a88d_91 f = .opposed ↔ Opposed check_0297df22a88d_91 f :=
  opposed_iff _ _
example : probes check_0297df22a88d_91 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第七条（节选）　市、区人民政府应当将生态环境保护目标完成情况纳入对本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下一级人民政府及其负责人的考核内容，并作为考核评价的重要依据。
并列义务
-/
def check_369481497de3_7 : Clause := .both "市、区人民政府" "将生态环境保护目标完成情况纳入对本级人民政府负有生态环境保护监督管理职责的部门及其负责人和下一级人民政府及其负责人的考核内容" "作为考核评价的重要依据"
theorem rule_369481497de3_7 (f : Key → Fact) :
    evaluate check_369481497de3_7 f = .opposed ↔ Opposed check_369481497de3_7 f :=
  opposed_iff _ _
example : probes check_369481497de3_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十一条（节选）　排污单位委托第三方机构运营其防治污染设施或者实施污染治理的，不免除或者减轻排污单位应当承担的法律责任。
条件义务
-/
def check_369481497de3_41 : Clause := .duty "排污单位委托第三方机构运营其防治污染设施或者实施污染治理的" "不免除或者减轻排污单位" "承担的法律责任"
theorem rule_369481497de3_41 (f : Key → Fact) :
    evaluate check_369481497de3_41 f = .opposed ↔ Opposed check_369481497de3_41 f :=
  opposed_iff _ _
example : probes check_369481497de3_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十六条（节选）　不具备自行监测能力的，应当委托具备相应资质和能力的监测机构代为开展自行监测。
条件义务
-/
def check_369481497de3_46 : Clause := .duty "不具备自行监测能力的" "" "委托具备相应资质和能力的监测机构代为开展自行监测"
theorem rule_369481497de3_46 (f : Key → Fact) :
    evaluate check_369481497de3_46 f = .opposed ↔ Opposed check_369481497de3_46 f :=
  opposed_iff _ _
example : probes check_369481497de3_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十八条（节选）　生态环境、市场监督管理等部门应当加强对生态环境监测机构的监督检查，并共享有关信息。
并列义务
-/
def check_369481497de3_48 : Clause := .both "生态环境、市场监督管理等部门" "加强对生态环境监测机构的监督检查" "共享有关信息"
theorem rule_369481497de3_48 (f : Key → Fact) :
    evaluate check_369481497de3_48 f = .opposed ↔ Opposed check_369481497de3_48 f :=
  opposed_iff _ _
example : probes check_369481497de3_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第五十一条（节选）　镇人民政府、街道办事处、村民委员会、居民委员会发现生产经营活动违反生态环境保护法律、法规规定的，应当予以制止并及时向所在地生态环境主管部门报告。
条件义务
-/
def check_369481497de3_51 : Clause := .duty "镇人民政府、街道办事处、村民委员会、居民委员会发现生产经营活动违反生态环境保护法律、法规规定的" "" "予以制止并及时向所在地生态环境主管部门报告"
theorem rule_369481497de3_51 (f : Key → Fact) :
    evaluate check_369481497de3_51 f = .opposed ↔ Opposed check_369481497de3_51 f :=
  opposed_iff _ _
example : probes check_369481497de3_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二十一条（节选）　生活垃圾分类管理责任人和收集、运输单位拒绝投放、接收不符合分类标准的生活垃圾的，应当及时报告所在地的区城市管理行政主管部门。
条件义务
-/
def check_b0306e9adc9d_21 : Clause := .duty "生活垃圾分类管理责任人和收集、运输单位拒绝投放、接收不符合分类标准的生活垃圾的" "" "及时报告所在地的区城市管理行政主管部门"
theorem rule_b0306e9adc9d_21 (f : Key → Fact) :
    evaluate check_b0306e9adc9d_21 f = .opposed ↔ Opposed check_b0306e9adc9d_21 f :=
  opposed_iff _ _
example : probes check_b0306e9adc9d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第二十三条（节选）　采购分割肉不能取得检疫、检验合格证明的，应当索取销售凭据。
条件义务
-/
def check_03f283a6cda7_23 : Clause := .duty "采购分割肉不能取得检疫、检验合格证明的" "" "索取销售凭据"
theorem rule_03f283a6cda7_23 (f : Key → Fact) :
    evaluate check_03f283a6cda7_23 f = .opposed ↔ Opposed check_03f283a6cda7_23 f :=
  opposed_iff _ _
example : probes check_03f283a6cda7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第九条（节选）　更换电动机的，应当在发票中载明更换的电动机编码。
条件义务
-/
def check_4d4de3aad202_9 : Clause := .duty "更换电动机的" "" "在发票中载明更换的电动机编码"
theorem rule_4d4de3aad202_9 (f : Key → Fact) :
    evaluate check_4d4de3aad202_9 f = .opposed ↔ Opposed check_4d4de3aad202_9 f :=
  opposed_iff _ _
example : probes check_4d4de3aad202_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第七条（节选）　白云山风景名胜区详细规划确需修改的，应当报原批准部门批准。
条件义务
-/
def check_3eb914793bf4_7 : Clause := .duty "白云山风景名胜区详细规划确需修改的" "" "报原批准部门批准"
theorem rule_3eb914793bf4_7 (f : Key → Fact) :
    evaluate check_3eb914793bf4_7 f = .opposed ↔ Opposed check_3eb914793bf4_7 f :=
  opposed_iff _ _
example : probes check_3eb914793bf4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第二十六条（节选）　当事人同意调解的，行政机关应当根据争议纠纷解决的进程和需要进行调解。
条件义务
-/
def check_ebb6bed89426_26 : Clause := .duty "当事人同意调解的" "行政机关" "根据争议纠纷解决的进程和需要进行调解"
theorem rule_ebb6bed89426_26 (f : Key → Fact) :
    evaluate check_ebb6bed89426_26 f = .opposed ↔ Opposed check_ebb6bed89426_26 f :=
  opposed_iff _ _
example : probes check_ebb6bed89426_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第三十一条（节选）　当事人明确拒绝非诉讼解决方式的，人民法院应当依法登记立案。
条件义务
-/
def check_ebb6bed89426_31 : Clause := .duty "当事人明确拒绝非诉讼解决方式的" "人民法院" "依法登记立案"
theorem rule_ebb6bed89426_31 (f : Key → Fact) :
    evaluate check_ebb6bed89426_31 f = .opposed ↔ Opposed check_ebb6bed89426_31 f :=
  opposed_iff _ _
example : probes check_ebb6bed89426_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第二十条（节选）　社会保险经办机构和社会保险费征收机构应当采取适当方式告知参保人员缴费的具体时间，并提醒参保人员在规定时间内缴费。
并列义务
-/
def check_c44b958f285e_20 : Clause := .both "社会保险经办机构和社会保险费征收机构" "采取适当方式告知参保人员缴费的具体时间" "提醒参保人员在规定时间内缴费"
theorem rule_c44b958f285e_20 (f : Key → Fact) :
    evaluate check_c44b958f285e_20 f = .opposed ↔ Opposed check_c44b958f285e_20 f :=
  opposed_iff _ _
example : probes check_c44b958f285e_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十条（节选）　定点的三级医疗机构应当内设社会医疗保险专职管理机构，并配备专职人员。
并列义务
-/
def check_c44b958f285e_40 : Clause := .both "定点的三级医疗机构" "内设社会医疗保险专职管理机构" "配备专职人员"
theorem rule_c44b958f285e_40 (f : Key → Fact) :
    evaluate check_c44b958f285e_40 f = .opposed ↔ Opposed check_c44b958f285e_40 f :=
  opposed_iff _ _
example : probes check_c44b958f285e_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十一条（节选）　参保人员到定点医疗机构就医或者定点零售药店购药的，应当遵守社会医疗保险的有关规定。
条件义务
-/
def check_c44b958f285e_41 : Clause := .duty "参保人员到定点医疗机构就医或者定点零售药店购药的" "" "遵守社会医疗保险的有关规定"
theorem rule_c44b958f285e_41 (f : Key → Fact) :
    evaluate check_c44b958f285e_41 f = .opposed ↔ Opposed check_c44b958f285e_41 f :=
  opposed_iff _ _
example : probes check_c44b958f285e_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第七条（节选）　未经依法登记的，不得以社会工作服务机构的名义从事社会工作服务。
条件禁止
-/
def check_6b7cfa451e48_7 : Clause := .ban "未经依法登记的" "" "以社会工作服务机构的名义从事社会工作服务"
theorem rule_6b7cfa451e48_7 (f : Key → Fact) :
    evaluate check_6b7cfa451e48_7 f = .opposed ↔ Opposed check_6b7cfa451e48_7 f :=
  opposed_iff _ _
example : probes check_6b7cfa451e48_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十三条（节选）　承接财政资金购买社会工作服务的，社会工作服务机构应当按照国家、省、市有关规定开展社会工作服务。
条件义务
-/
def check_6b7cfa451e48_23 : Clause := .duty "承接财政资金购买社会工作服务的" "社会工作服务机构" "按照国家、省、市有关规定开展社会工作服务"
theorem rule_6b7cfa451e48_23 (f : Key → Fact) :
    evaluate check_6b7cfa451e48_23 f = .opposed ↔ Opposed check_6b7cfa451e48_23 f :=
  opposed_iff _ _
example : probes check_6b7cfa451e48_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十一条（节选）　使用财政资金购买社会工作服务项目的，应当在社会工作服务项目库中选择项目。
条件义务
-/
def check_6b7cfa451e48_31 : Clause := .duty "使用财政资金购买社会工作服务项目的" "" "在社会工作服务项目库中选择项目"
theorem rule_6b7cfa451e48_31 (f : Key → Fact) :
    evaluate check_6b7cfa451e48_31 f = .opposed ↔ Opposed check_6b7cfa451e48_31 f :=
  opposed_iff _ _
example : probes check_6b7cfa451e48_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四十条（节选）　市、区民政部门应当及时将社会工作服务机构遵纪守法、诚实守信情况、社会组织评估结果、社会工作服务项目实施效果评估结果等信息在市社会组织信息发布平台公布，并依法纳入本市公共信用信息管理系统。
并列义务
-/
def check_6b7cfa451e48_40 : Clause := .both "市、区民政部门" "及时将社会工作服务机构遵纪守法、诚实守信情况、社会组织评估结果、社会工作服务项目实施效果评估结果等信息在市社会组织信息发布平台公布" "依法纳入本市公共信用信息管理系统"
theorem rule_6b7cfa451e48_40 (f : Key → Fact) :
    evaluate check_6b7cfa451e48_40 f = .opposed ↔ Opposed check_6b7cfa451e48_40 f :=
  opposed_iff _ _
example : probes check_6b7cfa451e48_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第十五条（节选）　有关部门应当根据规定及时处理，并将处理情况反馈给投诉举报者。
并列义务
-/
def check_3a5b581ffc8d_15 : Clause := .both "有关部门" "根据规定及时处理" "将处理情况反馈给投诉举报者"
theorem rule_3a5b581ffc8d_15 (f : Key → Fact) :
    evaluate check_3a5b581ffc8d_15 f = .opposed ↔ Opposed check_3a5b581ffc8d_15 f :=
  opposed_iff _ _
example : probes check_3a5b581ffc8d_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十条（节选）　高等学校、科研机构、企业等主体及其科技人员开展涉及生命健康、人工智能等方面研究的，应当按照国家有关规定进行伦理、安全审查。
条件义务
-/
def check_ff3556877d73_10 : Clause := .duty "高等学校、科研机构、企业等主体及其科技人员开展涉及生命健康、人工智能等方面研究的" "" "按照国家有关规定进行伦理、安全审查"
theorem rule_ff3556877d73_10 (f : Key → Fact) :
    evaluate check_ff3556877d73_10 f = .opposed ↔ Opposed check_ff3556877d73_10 f :=
  opposed_iff _ _
example : probes check_ff3556877d73_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五十条（节选）　成果完成人所在单位对职务科技成果实施转化的，应当告知成果完成人。
条件义务
-/
def check_ff3556877d73_50 : Clause := .duty "成果完成人所在单位对职务科技成果实施转化的" "" "告知成果完成人"
theorem rule_ff3556877d73_50 (f : Key → Fact) :
    evaluate check_ff3556877d73_50 f = .opposed ↔ Opposed check_ff3556877d73_50 f :=
  opposed_iff _ _
example : probes check_ff3556877d73_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十二条（节选）　采用划拨方式供应科研用地的，应当严格限制使用人的条件和土地使用用途等。
条件义务
-/
def check_ff3556877d73_72 : Clause := .duty "采用划拨方式供应科研用地的" "" "严格限制使用人的条件和土地使用用途等"
theorem rule_ff3556877d73_72 (f : Key → Fact) :
    evaluate check_ff3556877d73_72 f = .opposed ↔ Opposed check_ff3556877d73_72 f :=
  opposed_iff _ _
example : probes check_ff3556877d73_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第七条（节选）　因客观原因确需对工作进度、完成时限作出延期调整的，应当及时作出调整并报告。
条件义务
-/
def check_7daeeaac5c0a_7 : Clause := .duty "因客观原因确需对工作进度、完成时限作出延期调整的" "" "及时作出调整并报告"
theorem rule_7daeeaac5c0a_7 (f : Key → Fact) :
    evaluate check_7daeeaac5c0a_7 f = .opposed ↔ Opposed check_7daeeaac5c0a_7 f :=
  opposed_iff _ _
example : probes check_7daeeaac5c0a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第八条（节选）　相关单位和部门应当对公众提出的意见建议进行研究处理，并反馈研究处理情况。
并列义务
-/
def check_7daeeaac5c0a_8 : Clause := .both "相关单位和部门" "对公众提出的意见建议进行研究处理" "反馈研究处理情况"
theorem rule_7daeeaac5c0a_8 (f : Key → Fact) :
    evaluate check_7daeeaac5c0a_8 f = .opposed ↔ Opposed check_7daeeaac5c0a_8 f :=
  opposed_iff _ _
example : probes check_7daeeaac5c0a_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十六条（节选）　无法避免的，应当在树木保护专章中提出保护利用方案。
条件义务
-/
def check_68e198947cb1_16 : Clause := .duty "无法避免的" "" "在树木保护专章中提出保护利用方案"
theorem rule_68e198947cb1_16 (f : Key → Fact) :
    evaluate check_68e198947cb1_16 f = .opposed ↔ Opposed check_68e198947cb1_16 f :=
  opposed_iff _ _
example : probes check_68e198947cb1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十九条（节选）　公共建筑、市政公用设施、办公楼、居民住宅楼等建（构）筑物适宜立体绿化的，各级人民政府应当采取措施鼓励进行立体绿化。
条件义务
-/
def check_68e198947cb1_19 : Clause := .duty "公共建筑、市政公用设施、办公楼、居民住宅楼等建（构）筑物适宜立体绿化的" "各级人民政府" "采取措施鼓励进行立体绿化"
theorem rule_68e198947cb1_19 (f : Key → Fact) :
    evaluate check_68e198947cb1_19 f = .opposed ↔ Opposed check_68e198947cb1_19 f :=
  opposed_iff _ _
example : probes check_68e198947cb1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第四十二条（节选）　经批准临时占用绿地或者迁移、砍伐、修剪树木的，施工单位应当在现场显著位置设置告示牌进行公示。
条件义务
-/
def check_68e198947cb1_42 : Clause := .duty "经批准临时占用绿地或者迁移、砍伐、修剪树木的" "施工单位" "在现场显著位置设置告示牌进行公示"
theorem rule_68e198947cb1_42 (f : Key → Fact) :
    evaluate check_68e198947cb1_42 f = .opposed ↔ Opposed check_68e198947cb1_42 f :=
  opposed_iff _ _
example : probes check_68e198947cb1_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十三条（节选）　古树名木、古树后续资源死亡的，保护和管理责任人应当及时向区绿化行政主管部门报告。
条件义务
-/
def check_68e198947cb1_53 : Clause := .duty "古树名木、古树后续资源死亡的" "保护和管理责任人" "及时向区绿化行政主管部门报告"
theorem rule_68e198947cb1_53 (f : Key → Fact) :
    evaluate check_68e198947cb1_53 f = .opposed ↔ Opposed check_68e198947cb1_53 f :=
  opposed_iff _ _
example : probes check_68e198947cb1_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第七条（节选）　查处机关需要利用与违法建设查处工作有关的规划、土地、房屋等档案的，相关档案机构应当提供。
条件义务
-/
def check_a4f4e0273283_7 : Clause := .duty "查处机关需要利用与违法建设查处工作有关的规划、土地、房屋等档案的" "相关档案机构" "提供"
theorem rule_a4f4e0273283_7 (f : Key → Fact) :
    evaluate check_a4f4e0273283_7 f = .opposed ↔ Opposed check_a4f4e0273283_7 f :=
  opposed_iff _ _
example : probes check_a4f4e0273283_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第六条（节选）　因特殊原因需要改变使用性质的，必须经城乡规划行政管理部门批准。
条件义务
-/
def check_34af9452b85c_6 : Clause := .duty "因特殊原因需要改变使用性质的" "" "经城乡规划行政管理部门批准"
theorem rule_34af9452b85c_6 (f : Key → Fact) :
    evaluate check_34af9452b85c_6 f = .opposed ↔ Opposed check_34af9452b85c_6 f :=
  opposed_iff _ _
example : probes check_34af9452b85c_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十二条（节选）　信报箱出现破损或者不能满足投递条件的，邮政企业应当及时告知产权人、使用人或者物业服务单位。
条件义务
-/
def check_34af9452b85c_12 : Clause := .duty "信报箱出现破损或者不能满足投递条件的" "邮政企业" "及时告知产权人、使用人或者物业服务单位"
theorem rule_34af9452b85c_12 (f : Key → Fact) :
    evaluate check_34af9452b85c_12 f = .opposed ↔ Opposed check_34af9452b85c_12 f :=
  opposed_iff _ _
example : probes check_34af9452b85c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文节选
第六条（节选）　市林业部门、市农业农村部门应当会同各区人民政府依法划定公布适合野生动物放生的区域，并在放生区域设置指引科学放生的宣传栏。
并列义务
-/
def check_6e6f504ab947_6 : Clause := .both "市林业部门、市农业农村部门" "会同各区人民政府依法划定公布适合野生动物放生的区域" "在放生区域设置指引科学放生的宣传栏"
theorem rule_6e6f504ab947_6 (f : Key → Fact) :
    evaluate check_6e6f504ab947_6 f = .opposed ↔ Opposed check_6e6f504ab947_6 f :=
  opposed_iff _ _
example : probes check_6e6f504ab947_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第四条（节选）　相关行业协会应当加强行业自律，并协助有关行政管理部门做好非机动车和摩托车管理工作。
并列义务
-/
def check_670724c0a563_4 : Clause := .both "相关行业协会" "加强行业自律" "协助有关行政管理部门做好非机动车和摩托车管理工作"
theorem rule_670724c0a563_4 (f : Key → Fact) :
    evaluate check_670724c0a563_4 f = .opposed ↔ Opposed check_670724c0a563_4 f :=
  opposed_iff _ _
example : probes check_670724c0a563_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十九条（节选）　当事人在三十日内前来接受处理的，公安机关交通管理部门应当予以发还。
条件义务
-/
def check_670724c0a563_39 : Clause := .duty "当事人在三十日内前来接受处理的" "公安机关交通管理部门" "予以发还"
theorem rule_670724c0a563_39 (f : Key → Fact) :
    evaluate check_670724c0a563_39 f = .opposed ↔ Opposed check_670724c0a563_39 f :=
  opposed_iff _ _
example : probes check_670724c0a563_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第四十八条（节选）　当事人在三十日内提供相应的合法证明或者补办相应手续的，公安机关交通管理部门应当发还车辆。
条件义务
-/
def check_670724c0a563_48 : Clause := .duty "当事人在三十日内提供相应的合法证明或者补办相应手续的" "公安机关交通管理部门" "发还车辆"
theorem rule_670724c0a563_48 (f : Key → Fact) :
    evaluate check_670724c0a563_48 f = .opposed ↔ Opposed check_670724c0a563_48 f :=
  opposed_iff _ _
example : probes check_670724c0a563_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第十二条（节选）　网络餐饮服务平台经营者发现入驻平台的餐饮场所实际地址与经营许可证登记地址不相符的，应当及时报告市生态环境主管部门、市场监督管理部门或者镇人民政府、街道办事处。
条件义务
-/
def check_daa0d0b27457_12 : Clause := .duty "网络餐饮服务平台经营者发现入驻平台的餐饮场所实际地址与经营许可证登记地址不相符的" "" "及时报告市生态环境主管部门、市场监督管理部门或者镇人民政府、街道办事处"
theorem rule_daa0d0b27457_12 (f : Key → Fact) :
    evaluate check_daa0d0b27457_12 f = .opposed ↔ Opposed check_daa0d0b27457_12 f :=
  opposed_iff _ _
example : probes check_daa0d0b27457_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
