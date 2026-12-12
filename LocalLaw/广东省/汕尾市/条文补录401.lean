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

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第十一条（节选）　查询企业非公开的公共信用信息的，应当经企业同意并约定用途。
条件义务
-/
def check_80f3ed62bca2_11 : Clause := .duty "查询企业非公开的公共信用信息的" "" "经企业同意并约定用途"
theorem rule_80f3ed62bca2_11 (f : Key → Fact) :
    evaluate check_80f3ed62bca2_11 f = .opposed ↔ Opposed check_80f3ed62bca2_11 f :=
  opposed_iff _ _
example : probes check_80f3ed62bca2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二十四条（节选）　已线上收取规范化电子材料的，有关部门不得要求申请人再提供纸质材料。
条件禁止
-/
def check_485ca466dd1f_24 : Clause := .ban "已线上收取规范化电子材料的" "有关部门" "要求申请人再提供纸质材料"
theorem rule_485ca466dd1f_24 (f : Key → Fact) :
    evaluate check_485ca466dd1f_24 f = .opposed ↔ Opposed check_485ca466dd1f_24 f :=
  opposed_iff _ _
example : probes check_485ca466dd1f_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_689b32c685c6_33 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_689b32c685c6_33 (f : Key → Fact) :
    evaluate check_689b32c685c6_33 f = .opposed ↔ Opposed check_689b32c685c6_33 f :=
  opposed_iff _ _
example : probes check_689b32c685c6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十六条（节选）　附修改意见批准的，应当依照修改意见进行修改后予以公布。
条件义务
-/
def check_689b32c685c6_46 : Clause := .duty "附修改意见批准的" "" "依照修改意见进行修改后予以公布"
theorem rule_689b32c685c6_46 (f : Key → Fact) :
    evaluate check_689b32c685c6_46 f = .opposed ↔ Opposed check_689b32c685c6_46 f :=
  opposed_iff _ _
example : probes check_689b32c685c6_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第二十八条（节选）　三线运营企业应当主动参与年度整治计划编制，并根据年度整治计划推进三线整治工作。
并列义务
-/
def check_7ff37d4643af_28 : Clause := .both "三线运营企业" "主动参与年度整治计划编制" "根据年度整治计划推进三线整治工作"
theorem rule_7ff37d4643af_28 (f : Key → Fact) :
    evaluate check_7ff37d4643af_28 f = .opposed ↔ Opposed check_7ff37d4643af_28 f :=
  opposed_iff _ _
example : probes check_7ff37d4643af_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十一条（节选）　市容和环境卫生行政主管部门应当设立举报电话、举报网络平台，并向社会公布。
并列义务
-/
def check_54e14f82404f_11 : Clause := .both "市容和环境卫生行政主管部门" "设立举报电话、举报网络平台" "向社会公布"
theorem rule_54e14f82404f_11 (f : Key → Fact) :
    evaluate check_54e14f82404f_11 f = .opposed ↔ Opposed check_54e14f82404f_11 f :=
  opposed_iff _ _
example : probes check_54e14f82404f_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第四十条（节选）　街道办事处、镇人民政府应当结合实际情况确定投放、收集生活垃圾的时间、地点、方式，并予以公布。
并列义务
-/
def check_54e14f82404f_40 : Clause := .both "街道办事处、镇人民政府" "结合实际情况确定投放、收集生活垃圾的时间、地点、方式" "予以公布"
theorem rule_54e14f82404f_40 (f : Key → Fact) :
    evaluate check_54e14f82404f_40 f = .opposed ↔ Opposed check_54e14f82404f_40 f :=
  opposed_iff _ _
example : probes check_54e14f82404f_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第十五条（节选）　城市建设中新建、改建、扩建道路交通安全设施的，应当在设计审查和竣工验收时征求公安交通管理部门和有关部门意见。
条件义务
-/
def check_a24f30ef88c4_15 : Clause := .duty "城市建设中新建、改建、扩建道路交通安全设施的" "" "在设计审查和竣工验收时征求公安交通管理部门和有关部门意见"
theorem rule_a24f30ef88c4_15 (f : Key → Fact) :
    evaluate check_a24f30ef88c4_15 f = .opposed ↔ Opposed check_a24f30ef88c4_15 f :=
  opposed_iff _ _
example : probes check_a24f30ef88c4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第十六条（节选）　按照设计施工规范不能入地或者现场不具备入地条件的，应当规范设置。
条件义务
-/
def check_a24f30ef88c4_16 : Clause := .duty "按照设计施工规范不能入地或者现场不具备入地条件的" "" "规范设置"
theorem rule_a24f30ef88c4_16 (f : Key → Fact) :
    evaluate check_a24f30ef88c4_16 f = .opposed ↔ Opposed check_a24f30ef88c4_16 f :=
  opposed_iff _ _
example : probes check_a24f30ef88c4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第十九条（节选）　建筑垃圾主管部门应当依法核准建筑垃圾处置，并及时向社会公布。
并列义务
-/
def check_a24f30ef88c4_19 : Clause := .both "建筑垃圾主管部门" "依法核准建筑垃圾处置" "及时向社会公布"
theorem rule_a24f30ef88c4_19 (f : Key → Fact) :
    evaluate check_a24f30ef88c4_19 f = .opposed ↔ Opposed check_a24f30ef88c4_19 f :=
  opposed_iff _ _
example : probes check_a24f30ef88c4_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二十七条（节选）　低空飞行活动依法需经批准或者备案的，应当在批准或者备案的空域范围和飞行时间内进行。
条件义务
-/
def check_a24f30ef88c4_27 : Clause := .duty "低空飞行活动依法需经批准或者备案的" "" "在批准或者备案的空域范围和飞行时间内进行"
theorem rule_a24f30ef88c4_27 (f : Key → Fact) :
    evaluate check_a24f30ef88c4_27 f = .opposed ↔ Opposed check_a24f30ef88c4_27 f :=
  opposed_iff _ _
example : probes check_a24f30ef88c4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第三十二条（节选）　公立非基层医疗卫生机构和社会办医疗机构承担基本公共卫生服务的，县级卫生健康、财政主管部门应当按照基本公共卫生服务项目财政补助标准给予补助。
条件义务
-/
def check_e4d13a3da7b5_32 : Clause := .duty "公立非基层医疗卫生机构和社会办医疗机构承担基本公共卫生服务的" "县级卫生健康、财政主管部门" "按照基本公共卫生服务项目财政补助标准给予补助"
theorem rule_e4d13a3da7b5_32 (f : Key → Fact) :
    evaluate check_e4d13a3da7b5_32 f = .opposed ↔ Opposed check_e4d13a3da7b5_32 f :=
  opposed_iff _ _
example : probes check_e4d13a3da7b5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第三十三条（节选）　新建社区按照医疗机构设置规划要求需要设置社区医疗卫生设施的，应当与住宅建设项目同步规划建设、同步验收、同步交付使用。
条件义务
-/
def check_e4d13a3da7b5_33 : Clause := .duty "新建社区按照医疗机构设置规划要求需要设置社区医疗卫生设施的" "" "与住宅建设项目同步规划建设、同步验收、同步交付使用"
theorem rule_e4d13a3da7b5_33 (f : Key → Fact) :
    evaluate check_e4d13a3da7b5_33 f = .opposed ↔ Opposed check_e4d13a3da7b5_33 f :=
  opposed_iff _ _
example : probes check_e4d13a3da7b5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第三十二条（节选）　消防管理部门应当依法作出是否解除查封的决定，并送达当事人。
并列义务
-/
def check_1f7a8b958c6a_32 : Clause := .both "消防管理部门" "依法作出是否解除查封的决定" "送达当事人"
theorem rule_1f7a8b958c6a_32 (f : Key → Fact) :
    evaluate check_1f7a8b958c6a_32 f = .opposed ↔ Opposed check_1f7a8b958c6a_32 f :=
  opposed_iff _ _
example : probes check_1f7a8b958c6a_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第十二条（节选）　市、县级人民政府应当统一规划设置通往各景区的路标指示、公共信息图形符号、历史文化街区或建（构）筑物说明标牌等文化旅游引导标识，并根据实际需要及时更新和增补。
并列义务
-/
def check_fb670b6773b9_12 : Clause := .both "市、县级人民政府" "统一规划设置通往各景区的路标指示、公共信息图形符号、历史文化街区或建（构）筑物说明标牌等文化旅游引导标识" "根据实际需要及时更新和增补"
theorem rule_fb670b6773b9_12 (f : Key → Fact) :
    evaluate check_fb670b6773b9_12 f = .opposed ↔ Opposed check_fb670b6773b9_12 f :=
  opposed_iff _ _
example : probes check_fb670b6773b9_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十五条（节选）　市、县级人民政府应当在饮用水水源保护区及准保护区的边界设立明确的地理界标和明显的警示标志，并在饮用水水源一级保护区周边人类活动频繁的区域设置护栏、围网等物理隔离防护设施。
并列义务
-/
def check_bf13a5c89a4c_15 : Clause := .both "市、县级人民政府" "在饮用水水源保护区及准保护区的边界设立明确的地理界标和明显的警示标志" "在饮用水水源一级保护区周边人类活动频繁的区域设置护栏、围网等物理隔离防护设施"
theorem rule_bf13a5c89a4c_15 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_15 f = .opposed ↔ Opposed check_bf13a5c89a4c_15 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第十八条（节选）　改建建设项目的，不得增加排污量。
条件禁止
-/
def check_bf13a5c89a4c_18 : Clause := .ban "改建建设项目的" "" "增加排污量"
theorem rule_bf13a5c89a4c_18 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_18 f = .opposed ↔ Opposed check_bf13a5c89a4c_18 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十条（节选）　规定禁采期、划定或者解除临时禁采区的，应当及时公告。
条件义务
-/
def check_bf13a5c89a4c_20 : Clause := .duty "规定禁采期、划定或者解除临时禁采区的" "" "及时公告"
theorem rule_bf13a5c89a4c_20 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_20 f = .opposed ↔ Opposed check_bf13a5c89a4c_20 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十二条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位和其他生产经营者向城镇排水设施排放污水的，应当向城镇排水主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_bf13a5c89a4c_22 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位和其他生产经营者向城镇排水设施排放污水的" "" "向城镇排水主管部门申请领取污水排入排水管网许可证"
theorem rule_bf13a5c89a4c_22 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_22 f = .opposed ↔ Opposed check_bf13a5c89a4c_22 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十三条（节选）　新建项目及改建、扩建项目需配套建设排水设施的，应当实行雨水、污水分流。
条件义务
-/
def check_bf13a5c89a4c_23 : Clause := .duty "新建项目及改建、扩建项目需配套建设排水设施的" "" "实行雨水、污水分流"
theorem rule_bf13a5c89a4c_23 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_23 f = .opposed ↔ Opposed check_bf13a5c89a4c_23 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十四条（节选）　城镇污水管网运营单位或者城镇污水集中处理设施的运营单位发现排污单位超过国家或者地方规定的水污染物排放标准排放废水的，应当向生态环境主管部门报告。
条件义务
-/
def check_bf13a5c89a4c_24 : Clause := .duty "城镇污水管网运营单位或者城镇污水集中处理设施的运营单位发现排污单位超过国家或者地方规定的水污染物排放标准排放废水的" "" "向生态环境主管部门报告"
theorem rule_bf13a5c89a4c_24 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_24 f = .opposed ↔ Opposed check_bf13a5c89a4c_24 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第二十五条（节选）　不具备监测能力的，应当委托有资质的生态环境监测机构进行监测。
条件义务
-/
def check_bf13a5c89a4c_25 : Clause := .duty "不具备监测能力的" "" "委托有资质的生态环境监测机构进行监测"
theorem rule_bf13a5c89a4c_25 (f : Key → Fact) :
    evaluate check_bf13a5c89a4c_25 f = .opposed ↔ Opposed check_bf13a5c89a4c_25 f :=
  opposed_iff _ _
example : probes check_bf13a5c89a4c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十七条（节选）　因不可抗力、情势变更、船舶维修等原因确需驶离海砂开采区域或者改变海砂开采年度计划、运送海砂路线的，应当按照有关规定进行备案。
条件义务
-/
def check_6e496d53be81_17 : Clause := .duty "因不可抗力、情势变更、船舶维修等原因确需驶离海砂开采区域或者改变海砂开采年度计划、运送海砂路线的" "" "按照有关规定进行备案"
theorem rule_6e496d53be81_17 (f : Key → Fact) :
    evaluate check_6e496d53be81_17 f = .opposed ↔ Opposed check_6e496d53be81_17 f :=
  opposed_iff _ _
example : probes check_6e496d53be81_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第二十五条（节选）　行政执法活动需要其他部门协助的，接到协助请求的部门应当予以协助。
条件义务
-/
def check_6e496d53be81_25 : Clause := .duty "行政执法活动需要其他部门协助的" "接到协助请求的部门" "予以协助"
theorem rule_6e496d53be81_25 (f : Key → Fact) :
    evaluate check_6e496d53be81_25 f = .opposed ↔ Opposed check_6e496d53be81_25 f :=
  opposed_iff _ _
example : probes check_6e496d53be81_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第十一条（节选）　预留电力设施建设用地不足的，应当在修改相关规划时补充完善。
条件义务
-/
def check_0a0db946e73b_11 : Clause := .duty "预留电力设施建设用地不足的" "" "在修改相关规划时补充完善"
theorem rule_0a0db946e73b_11 (f : Key → Fact) :
    evaluate check_0a0db946e73b_11 f = .opposed ↔ Opposed check_0a0db946e73b_11 f :=
  opposed_iff _ _
example : probes check_0a0db946e73b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第十四条（节选）　电力设施建设项目需要征收土地的，应当依法进行。
条件义务
-/
def check_0a0db946e73b_14 : Clause := .duty "电力设施建设项目需要征收土地的" "" "依法进行"
theorem rule_0a0db946e73b_14 (f : Key → Fact) :
    evaluate check_0a0db946e73b_14 f = .opposed ↔ Opposed check_0a0db946e73b_14 f :=
  opposed_iff _ _
example : probes check_0a0db946e73b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第十五条（节选）　电力设施建设需要使用海域的，建设单位应当依法向海洋行政主管部门办理使用手续。
条件义务
-/
def check_0a0db946e73b_15 : Clause := .duty "电力设施建设需要使用海域的" "建设单位" "依法向海洋行政主管部门办理使用手续"
theorem rule_0a0db946e73b_15 (f : Key → Fact) :
    evaluate check_0a0db946e73b_15 f = .opposed ↔ Opposed check_0a0db946e73b_15 f :=
  opposed_iff _ _
example : probes check_0a0db946e73b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第二十八条（节选）　确需修剪或者迁移重点保护野生植物、古树名木的，应当依法办理有关手续。
条件义务
-/
def check_0a0db946e73b_28 : Clause := .duty "确需修剪或者迁移重点保护野生植物、古树名木的" "" "依法办理有关手续"
theorem rule_0a0db946e73b_28 (f : Key → Fact) :
    evaluate check_0a0db946e73b_28 f = .opposed ↔ Opposed check_0a0db946e73b_28 f :=
  opposed_iff _ _
example : probes check_0a0db946e73b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第二十九条（节选）　造成电力设施产权人损失的，相关产权人或者管理人应当依法承担赔偿责任。
条件义务
-/
def check_0a0db946e73b_29 : Clause := .duty "造成电力设施产权人损失的" "相关产权人或者管理人" "依法承担赔偿责任"
theorem rule_0a0db946e73b_29 (f : Key → Fact) :
    evaluate check_0a0db946e73b_29 f = .opposed ↔ Opposed check_0a0db946e73b_29 f :=
  opposed_iff _ _
example : probes check_0a0db946e73b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第三十条（节选）　电力企业维护或者抢修电力设施、排查安全隐患或者线路整改等需要临时利用相邻不动产或者进入林区、有关场所的，相关产权人或者管理人应当提供必要的便利。
条件义务
-/
def check_0a0db946e73b_30 : Clause := .duty "电力企业维护或者抢修电力设施、排查安全隐患或者线路整改等需要临时利用相邻不动产或者进入林区、有关场所的" "相关产权人或者管理人" "提供必要的便利"
theorem rule_0a0db946e73b_30 (f : Key → Fact) :
    evaluate check_0a0db946e73b_30 f = .opposed ↔ Opposed check_0a0db946e73b_30 f :=
  opposed_iff _ _
example : probes check_0a0db946e73b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第二十五条（节选）　当事人拒绝调解或者调解不成的，人民法院应当及时审理并依法作出裁判。
条件义务
-/
def check_9cb46f0e8a75_25 : Clause := .duty "当事人拒绝调解或者调解不成的" "人民法院" "及时审理并依法作出裁判"
theorem rule_9cb46f0e8a75_25 (f : Key → Fact) :
    evaluate check_9cb46f0e8a75_25 f = .opposed ↔ Opposed check_9cb46f0e8a75_25 f :=
  opposed_iff _ _
example : probes check_9cb46f0e8a75_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第三十二条（节选）　相关单位主要负责人应当组织推动化解矛盾纠纷，并对办理结果负责。
并列义务
-/
def check_9cb46f0e8a75_32 : Clause := .both "相关单位主要负责人" "组织推动化解矛盾纠纷" "对办理结果负责"
theorem rule_9cb46f0e8a75_32 (f : Key → Fact) :
    evaluate check_9cb46f0e8a75_32 f = .opposed ↔ Opposed check_9cb46f0e8a75_32 f :=
  opposed_iff _ _
example : probes check_9cb46f0e8a75_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十六条（节选）　已有的建筑物、构筑物及其他设施与红色资源保护单位的历史风貌不相协调的，县级人民政府应当进行改造。
条件义务
-/
def check_af3e5da15d36_16 : Clause := .duty "已有的建筑物、构筑物及其他设施与红色资源保护单位的历史风貌不相协调的" "县级人民政府" "进行改造"
theorem rule_af3e5da15d36_16 (f : Key → Fact) :
    evaluate check_af3e5da15d36_16 f = .opposed ↔ Opposed check_af3e5da15d36_16 f :=
  opposed_iff _ _
example : probes check_af3e5da15d36_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
