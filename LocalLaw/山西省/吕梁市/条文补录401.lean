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

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十条（节选）　市、县（市、区）人民政府进行新城区开发、旧城区改造规划建设居民住宅区的，应当配套建设中小学校、幼儿园。
条件义务
-/
def check_937947e8bcaf_10 : Clause := .duty "市、县（市、区）人民政府进行新城区开发、旧城区改造规划建设居民住宅区的" "" "配套建设中小学校、幼儿园"
theorem rule_937947e8bcaf_10 (f : Key → Fact) :
    evaluate check_937947e8bcaf_10 f = .opposed ↔ Opposed check_937947e8bcaf_10 f :=
  opposed_iff _ _
example : probes check_937947e8bcaf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第二十条（节选）　市、县（市、区）人民政府在居民住宅区配套建设中小学校、幼儿园的，应当与首期建设的住宅项目同步设计、同步施工、同步验收、同步交付使用。
条件义务
-/
def check_937947e8bcaf_20 : Clause := .duty "市、县（市、区）人民政府在居民住宅区配套建设中小学校、幼儿园的" "" "与首期建设的住宅项目同步设计、同步施工、同步验收、同步交付使用"
theorem rule_937947e8bcaf_20 (f : Key → Fact) :
    evaluate check_937947e8bcaf_20 f = .opposed ↔ Opposed check_937947e8bcaf_20 f :=
  opposed_iff _ _
example : probes check_937947e8bcaf_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十七条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_d5f91d80b5c7_27 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_d5f91d80b5c7_27 (f : Key → Fact) :
    evaluate check_d5f91d80b5c7_27 f = .opposed ↔ Opposed check_d5f91d80b5c7_27 f :=
  opposed_iff _ _
example : probes check_d5f91d80b5c7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第十条（节选）　有关部门应当对投诉举报的内容及时调查核实、依法处理，并按照规定予以回复。
并列义务
-/
def check_704841aea4cf_10 : Clause := .both "有关部门" "对投诉举报的内容及时调查核实、依法处理" "按照规定予以回复"
theorem rule_704841aea4cf_10 (f : Key → Fact) :
    evaluate check_704841aea4cf_10 f = .opposed ↔ Opposed check_704841aea4cf_10 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第二十七条（节选）　物业服务人将部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_704841aea4cf_27 : Clause := .duty "物业服务人将部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_704841aea4cf_27 (f : Key → Fact) :
    evaluate check_704841aea4cf_27 f = .opposed ↔ Opposed check_704841aea4cf_27 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三十七条（节选）　物业服务人受委托代收的，不得向业主、物业使用人额外加收费用。
条件禁止
-/
def check_704841aea4cf_37 : Clause := .ban "物业服务人受委托代收的" "" "向业主、物业使用人额外加收费用"
theorem rule_704841aea4cf_37 (f : Key → Fact) :
    evaluate check_704841aea4cf_37 f = .opposed ↔ Opposed check_704841aea4cf_37 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十二条（节选）　物业服务人按照有关规定享受相应优惠扶持政策的，民政部门和街道办事处、乡镇人民政府、居（村）民委员会应当予以指导、协助。
条件义务
-/
def check_704841aea4cf_42 : Clause := .duty "物业服务人按照有关规定享受相应优惠扶持政策的" "民政部门和街道办事处、乡镇人民政府、居（村）民委员会" "予以指导、协助"
theorem rule_704841aea4cf_42 (f : Key → Fact) :
    evaluate check_704841aea4cf_42 f = .opposed ↔ Opposed check_704841aea4cf_42 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十四条（节选）　业主转让、出租专有部分、设立居住权或者依法改变共有部分用途的，应当及时告知物业服务人。
条件义务
-/
def check_704841aea4cf_44 : Clause := .duty "业主转让、出租专有部分、设立居住权或者依法改变共有部分用途的" "" "及时告知物业服务人"
theorem rule_704841aea4cf_44 (f : Key → Fact) :
    evaluate check_704841aea4cf_44 f = .opposed ↔ Opposed check_704841aea4cf_44 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十五条（节选）　已投入使用但未配建物业服务用房的，应当通过新建、改建等方式予以完善。
条件义务
-/
def check_704841aea4cf_45 : Clause := .duty "已投入使用但未配建物业服务用房的" "" "通过新建、改建等方式予以完善"
theorem rule_704841aea4cf_45 (f : Key → Fact) :
    evaluate check_704841aea4cf_45 f = .opposed ↔ Opposed check_704841aea4cf_45 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十六条（节选）　物业服务人确需临时挖掘道路、其他场地的，应当征得业主委员会的同意。
条件义务
-/
def check_704841aea4cf_46 : Clause := .duty "物业服务人确需临时挖掘道路、其他场地的" "" "征得业主委员会的同意"
theorem rule_704841aea4cf_46 (f : Key → Fact) :
    evaluate check_704841aea4cf_46 f = .opposed ↔ Opposed check_704841aea4cf_46 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四十八条（节选）　增建、改建、加装充电设施的，供电专业经营单位和有关部门应当对供电设施增容改造给予指导和支持。
条件义务
-/
def check_704841aea4cf_48 : Clause := .duty "增建、改建、加装充电设施的" "供电专业经营单位和有关部门" "对供电设施增容改造给予指导和支持"
theorem rule_704841aea4cf_48 (f : Key → Fact) :
    evaluate check_704841aea4cf_48 f = .opposed ↔ Opposed check_704841aea4cf_48 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十条（节选）　专项维修资金余额不足首期筹集金额百分之三十的，业主委员会、物业管理委员会或者居（村）民委员会应当及时通知、督促业主续交。
条件义务
-/
def check_704841aea4cf_50 : Clause := .duty "专项维修资金余额不足首期筹集金额百分之三十的" "业主委员会、物业管理委员会或者居（村）民委员会" "及时通知、督促业主续交"
theorem rule_704841aea4cf_50 (f : Key → Fact) :
    evaluate check_704841aea4cf_50 f = .opposed ↔ Opposed check_704841aea4cf_50 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十二条（节选）　业主大会或者业主委员会要求对利用物业共有部分、共用设施设备开展经营活动收支情况进行审计的，物业服务人应当予以配合。
条件义务
-/
def check_704841aea4cf_52 : Clause := .duty "业主大会或者业主委员会要求对利用物业共有部分、共用设施设备开展经营活动收支情况进行审计的" "物业服务人" "予以配合"
theorem rule_704841aea4cf_52 (f : Key → Fact) :
    evaluate check_704841aea4cf_52 f = .opposed ↔ Opposed check_704841aea4cf_52 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二十四条（节选）　实行政府定价、政府指导价的，应当按照城市中心区域高于非中心区域、白天高于夜间、拥堵路段高于空闲路段、路内高于路外等原则实行停车服务差别收费。
条件义务
-/
def check_c0ab153d938a_24 : Clause := .duty "实行政府定价、政府指导价的" "" "按照城市中心区域高于非中心区域、白天高于夜间、拥堵路段高于空闲路段、路内高于路外等原则实行停车服务差别收费"
theorem rule_c0ab153d938a_24 (f : Key → Fact) :
    evaluate check_c0ab153d938a_24 f = .opposed ↔ Opposed check_c0ab153d938a_24 f :=
  opposed_iff _ _
example : probes check_c0ab153d938a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十六条（节选）　古树名木养护责任人发生变更的，应当到县（市、区）人民政府古树名木主管部门办理养护责任转移手续。
条件义务
-/
def check_b1187f136563_16 : Clause := .duty "古树名木养护责任人发生变更的" "" "到县（市、区）人民政府古树名木主管部门办理养护责任转移手续"
theorem rule_b1187f136563_16 (f : Key → Fact) :
    evaluate check_b1187f136563_16 f = .opposed ↔ Opposed check_b1187f136563_16 f :=
  opposed_iff _ _
example : probes check_b1187f136563_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十七条（节选）　因建设施工对古树名木生长造成损害的，建设单位应当承担相应的复壮、养护费用。
条件义务
-/
def check_b1187f136563_27 : Clause := .duty "因建设施工对古树名木生长造成损害的" "建设单位" "承担相应的复壮、养护费用"
theorem rule_b1187f136563_27 (f : Key → Fact) :
    evaluate check_b1187f136563_27 f = .opposed ↔ Opposed check_b1187f136563_27 f :=
  opposed_iff _ _
example : probes check_b1187f136563_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十八条（节选）　国家、省、市重点建设工程项目确需移植古树名木的，建设单位应当依照相关规定办理审批手续。
条件义务
-/
def check_b1187f136563_28 : Clause := .duty "国家、省、市重点建设工程项目确需移植古树名木的" "建设单位" "依照相关规定办理审批手续"
theorem rule_b1187f136563_28 (f : Key → Fact) :
    evaluate check_b1187f136563_28 f = .opposed ↔ Opposed check_b1187f136563_28 f :=
  opposed_iff _ _
example : probes check_b1187f136563_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第二十条（节选）　管护主体发生变更的，应当办理变更移交手续。
条件义务
-/
def check_a7dab256e405_20 : Clause := .duty "管护主体发生变更的" "" "办理变更移交手续"
theorem rule_a7dab256e405_20 (f : Key → Fact) :
    evaluate check_a7dab256e405_20 f = .opposed ↔ Opposed check_a7dab256e405_20 f :=
  opposed_iff _ _
example : probes check_a7dab256e405_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第九条（节选）　志愿服务组织、提供志愿服务的其他组织使用本组织志愿服务标志的，不得违反法律法规和违背公序良俗。
条件禁止
-/
def check_7909668449e0_9 : Clause := .ban "志愿服务组织、提供志愿服务的其他组织使用本组织志愿服务标志的" "" "违反法律法规和违背公序良俗"
theorem rule_7909668449e0_9 (f : Key → Fact) :
    evaluate check_7909668449e0_9 f = .opposed ↔ Opposed check_7909668449e0_9 f :=
  opposed_iff _ _
example : probes check_7909668449e0_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第七条（节选）　物业服务企业应当制止物业管理区域内的违法建设行为，并及时向有关机关报告。
并列义务
-/
def check_100b8614b602_7 : Clause := .both "物业服务企业" "制止物业管理区域内的违法建设行为" "及时向有关机关报告"
theorem rule_100b8614b602_7 (f : Key → Fact) :
    evaluate check_100b8614b602_7 f = .opposed ↔ Opposed check_100b8614b602_7 f :=
  opposed_iff _ _
example : probes check_100b8614b602_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第九条（节选）　村民自建房用作经营场所经营项目变更的，应当按照经营项目对经营场所的质量安全标准重新进行技术鉴定。
条件义务
-/
def check_5dbc1ac5490f_9 : Clause := .duty "村民自建房用作经营场所经营项目变更的" "" "按照经营项目对经营场所的质量安全标准重新进行技术鉴定"
theorem rule_5dbc1ac5490f_9 (f : Key → Fact) :
    evaluate check_5dbc1ac5490f_9 f = .opposed ↔ Opposed check_5dbc1ac5490f_9 f :=
  opposed_iff _ _
example : probes check_5dbc1ac5490f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第九条（节选）　经批准的规划根据实际情况需要修改的，应当按照规划编制程序报批。
条件义务
-/
def check_c433522ff25f_9 : Clause := .duty "经批准的规划根据实际情况需要修改的" "" "按照规划编制程序报批"
theorem rule_c433522ff25f_9 (f : Key → Fact) :
    evaluate check_c433522ff25f_9 f = .opposed ↔ Opposed check_c433522ff25f_9 f :=
  opposed_iff _ _
example : probes check_c433522ff25f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第十四条（节选）　已经开垦种植农作物的，应当按照国家有关法律法规的规定和耕地保护、生态建设相关政策进行生态保护修复。
条件义务
-/
def check_c433522ff25f_14 : Clause := .duty "已经开垦种植农作物的" "" "按照国家有关法律法规的规定和耕地保护、生态建设相关政策进行生态保护修复"
theorem rule_c433522ff25f_14 (f : Key → Fact) :
    evaluate check_c433522ff25f_14 f = .opposed ↔ Opposed check_c433522ff25f_14 f :=
  opposed_iff _ _
example : probes check_c433522ff25f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十条（节选）　原合同没有约定预防和治理水土流失义务的，应当依法签订补充合同予以明确。
条件义务
-/
def check_c433522ff25f_30 : Clause := .duty "原合同没有约定预防和治理水土流失义务的" "" "依法签订补充合同予以明确"
theorem rule_c433522ff25f_30 (f : Key → Fact) :
    evaluate check_c433522ff25f_30 f = .opposed ↔ Opposed check_c433522ff25f_30 f :=
  opposed_iff _ _
example : probes check_c433522ff25f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十三条（节选）　汛期影响防洪安全的，应当服从水行政主管部门或者防汛指挥机构的紧急处理决定。
条件义务
-/
def check_18b4a453138b_13 : Clause := .duty "汛期影响防洪安全的" "" "服从水行政主管部门或者防汛指挥机构的紧急处理决定"
theorem rule_18b4a453138b_13 (f : Key → Fact) :
    evaluate check_18b4a453138b_13 f = .opposed ↔ Opposed check_18b4a453138b_13 f :=
  opposed_iff _ _
example : probes check_18b4a453138b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第十七条（节选）　电动自行车号牌、行驶证灭失、丢失、损毁的，车辆所有人应当持本人身份证明向原登记地公安机关交通管理部门申请补领或者换领。
条件义务
-/
def check_a5576143d476_17 : Clause := .duty "电动自行车号牌、行驶证灭失、丢失、损毁的" "车辆所有人" "持本人身份证明向原登记地公安机关交通管理部门申请补领或者换领"
theorem rule_a5576143d476_17 (f : Key → Fact) :
    evaluate check_a5576143d476_17 f = .opposed ↔ Opposed check_a5576143d476_17 f :=
  opposed_iff _ _
example : probes check_a5576143d476_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十条（节选）　集中供热管网需要穿越单位、厂区、宅院等区域的，有关单位和个人应当予以配合。
条件义务
-/
def check_a3c4bd92e616_10 : Clause := .duty "集中供热管网需要穿越单位、厂区、宅院等区域的" "有关单位和个人" "予以配合"
theorem rule_a3c4bd92e616_10 (f : Key → Fact) :
    evaluate check_a3c4bd92e616_10 f = .opposed ↔ Opposed check_a3c4bd92e616_10 f :=
  opposed_iff _ _
example : probes check_a3c4bd92e616_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第三十六条（节选）　因供热单位原因温度未达标的，供热单位应当及时采取改进措施。
条件义务
-/
def check_a3c4bd92e616_36 : Clause := .duty "因供热单位原因温度未达标的" "供热单位" "及时采取改进措施"
theorem rule_a3c4bd92e616_36 (f : Key → Fact) :
    evaluate check_a3c4bd92e616_36 f = .opposed ↔ Opposed check_a3c4bd92e616_36 f :=
  opposed_iff _ _
example : probes check_a3c4bd92e616_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十一条（节选）　热源单位、供热单位应当对其管理的重要设施设置明显的安全警示标志，并采取相应的安全保障措施。
并列义务
-/
def check_a3c4bd92e616_41 : Clause := .both "热源单位、供热单位" "对其管理的重要设施设置明显的安全警示标志" "采取相应的安全保障措施"
theorem rule_a3c4bd92e616_41 (f : Key → Fact) :
    evaluate check_a3c4bd92e616_41 f = .opposed ↔ Opposed check_a3c4bd92e616_41 f :=
  opposed_iff _ _
example : probes check_a3c4bd92e616_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十三条（节选）　因工程建设确需改建、拆除、迁移供热设施的，建设单位应当与供热单位协商确定方案报供热行政主管部门同意后方可施工。
条件义务
-/
def check_a3c4bd92e616_43 : Clause := .duty "因工程建设确需改建、拆除、迁移供热设施的" "建设单位" "与供热单位协商确定方案报供热行政主管部门同意后方可施工"
theorem rule_a3c4bd92e616_43 (f : Key → Fact) :
    evaluate check_a3c4bd92e616_43 f = .opposed ↔ Opposed check_a3c4bd92e616_43 f :=
  opposed_iff _ _
example : probes check_a3c4bd92e616_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十五条（节选）　任何单位和个人发现供热安全事故、安全隐患或者造成供热设施损坏的，应当立即向供热单位报告。
条件义务
-/
def check_a3c4bd92e616_45 : Clause := .duty "任何单位和个人发现供热安全事故、安全隐患或者造成供热设施损坏的" "" "立即向供热单位报告"
theorem rule_a3c4bd92e616_45 (f : Key → Fact) :
    evaluate check_a3c4bd92e616_45 f = .opposed ↔ Opposed check_a3c4bd92e616_45 f :=
  opposed_iff _ _
example : probes check_a3c4bd92e616_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十二条（节选）　对列入非物质文化遗产代表性项目名录的，市、县（市、区）文化主管部门应当组织保护单位制定项目保护规划。
条件义务
-/
def check_ee9e0fdf7f8b_12 : Clause := .duty "对列入非物质文化遗产代表性项目名录的" "市、县（市、区）文化主管部门" "组织保护单位制定项目保护规划"
theorem rule_ee9e0fdf7f8b_12 (f : Key → Fact) :
    evaluate check_ee9e0fdf7f8b_12 f = .opposed ↔ Opposed check_ee9e0fdf7f8b_12 f :=
  opposed_iff _ _
example : probes check_ee9e0fdf7f8b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
