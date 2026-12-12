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

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第十四条（节选）　在生态保育区内进行建设活动的，建设单位应当在施工前制定古梨树保护方案报古梨树保护管理机构审查。
条件义务
-/
def check_452a65d7b3fd_14 : Clause := .duty "在生态保育区内进行建设活动的" "建设单位" "在施工前制定古梨树保护方案报古梨树保护管理机构审查"
theorem rule_452a65d7b3fd_14 (f : Key → Fact) :
    evaluate check_452a65d7b3fd_14 f = .opposed ↔ Opposed check_452a65d7b3fd_14 f :=
  opposed_iff _ _
example : probes check_452a65d7b3fd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第十六条（节选）　供水工程跨行政区域和穿越铁路、公路、电力、通信等设施及林草地的，相关部门和单位应当提供必要的便利。
条件义务
-/
def check_e6bc8387b3b0_16 : Clause := .duty "供水工程跨行政区域和穿越铁路、公路、电力、通信等设施及林草地的" "相关部门和单位" "提供必要的便利"
theorem rule_e6bc8387b3b0_16 (f : Key → Fact) :
    evaluate check_e6bc8387b3b0_16 f = .opposed ↔ Opposed check_e6bc8387b3b0_16 f :=
  opposed_iff _ _
example : probes check_e6bc8387b3b0_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四十四条（节选）　单位或者个人发现供水有明显异味、水色异常或者其他供水安全隐患的，应当立即向供水企业、二次供水单位或者供水行政主管部门报告。
条件义务
-/
def check_e6bc8387b3b0_44 : Clause := .duty "单位或者个人发现供水有明显异味、水色异常或者其他供水安全隐患的" "" "立即向供水企业、二次供水单位或者供水行政主管部门报告"
theorem rule_e6bc8387b3b0_44 (f : Key → Fact) :
    evaluate check_e6bc8387b3b0_44 f = .opposed ↔ Opposed check_e6bc8387b3b0_44 f :=
  opposed_iff _ _
example : probes check_e6bc8387b3b0_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第四十七条（节选）　新建、改建、扩建的建筑物对水量、水压的要求超过公共供水管网正常服务压力的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_e6bc8387b3b0_47 : Clause := .duty "新建、改建、扩建的建筑物对水量、水压的要求超过公共供水管网正常服务压力的" "建设单位" "配套建设二次供水设施"
theorem rule_e6bc8387b3b0_47 (f : Key → Fact) :
    evaluate check_e6bc8387b3b0_47 f = .opposed ↔ Opposed check_e6bc8387b3b0_47 f :=
  opposed_iff _ _
example : probes check_e6bc8387b3b0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第二十六条（节选）　供热单位应当向热用户出具标明受理反映时间和内容的书面凭据，并在接到投诉之时起二十四小时内进行测温。
并列义务
-/
def check_196f303b1151_26 : Clause := .both "供热单位" "向热用户出具标明受理反映时间和内容的书面凭据" "在接到投诉之时起二十四小时内进行测温"
theorem rule_196f303b1151_26 (f : Key → Fact) :
    evaluate check_196f303b1151_26 f = .opposed ↔ Opposed check_196f303b1151_26 f :=
  opposed_iff _ _
example : probes check_196f303b1151_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第二十九条（节选）　对于擅自停业、歇业、弃管以及被依法吊销《供热许可证》的，县（区）供热用热行政主管部门应当组织其他供热单位及时接管。
条件义务
-/
def check_196f303b1151_29 : Clause := .duty "对于擅自停业、歇业、弃管以及被依法吊销《供热许可证》的" "县（区）供热用热行政主管部门" "组织其他供热单位及时接管"
theorem rule_196f303b1151_29 (f : Key → Fact) :
    evaluate check_196f303b1151_29 f = .opposed ↔ Opposed check_196f303b1151_29 f :=
  opposed_iff _ _
example : probes check_196f303b1151_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十五条（节选）　老年人家庭进行适老化改造的，市、县（区）民政部门应当给予指导。
条件义务
-/
def check_e0f019f0edb5_15 : Clause := .duty "老年人家庭进行适老化改造的" "市、县（区）民政部门" "给予指导"
theorem rule_e0f019f0edb5_15 (f : Key → Fact) :
    evaluate check_e0f019f0edb5_15 f = .opposed ↔ Opposed check_e0f019f0edb5_15 f :=
  opposed_iff _ _
example : probes check_e0f019f0edb5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十条（节选）　外埠老年人到子女所在地与子女共同生活的，有关部门应当在医保结算、公共交通等方面给予便利。
条件义务
-/
def check_e0f019f0edb5_50 : Clause := .duty "外埠老年人到子女所在地与子女共同生活的" "有关部门" "在医保结算、公共交通等方面给予便利"
theorem rule_e0f019f0edb5_50 (f : Key → Fact) :
    evaluate check_e0f019f0edb5_50 f = .opposed ↔ Opposed check_e0f019f0edb5_50 f :=
  opposed_iff _ _
example : probes check_e0f019f0edb5_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第十八条（节选）　绿化承包者需要在承包面积中将林地转为非林业建设用地、建设永久性建（构）筑物的，应当按照有关规定报规划、国土、林业、建设、环保等有关部门严格审批。
条件义务
-/
def check_c7b9dc5af577_18 : Clause := .duty "绿化承包者需要在承包面积中将林地转为非林业建设用地、建设永久性建（构）筑物的" "" "按照有关规定报规划、国土、林业、建设、环保等有关部门严格审批"
theorem rule_c7b9dc5af577_18 (f : Key → Fact) :
    evaluate check_c7b9dc5af577_18 f = .opposed ↔ Opposed check_c7b9dc5af577_18 f :=
  opposed_iff _ _
example : probes check_c7b9dc5af577_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e40e3e9871ba_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e40e3e9871ba_27 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_27 f = .opposed ↔ Opposed check_e40e3e9871ba_27 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十二条（节选）　对有关的专门委员会的审议意见和常务委员会工作机构的审查意见没有采纳的，应当予以反馈。
条件义务
-/
def check_e40e3e9871ba_52 : Clause := .duty "对有关的专门委员会的审议意见和常务委员会工作机构的审查意见没有采纳的" "" "予以反馈"
theorem rule_e40e3e9871ba_52 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_52 f = .opposed ↔ Opposed check_e40e3e9871ba_52 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十三条（节选）　有关机关在期限内未能作出配套规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_e40e3e9871ba_63 : Clause := .duty "有关机关在期限内未能作出配套规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_e40e3e9871ba_63 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_63 f = .opposed ↔ Opposed check_e40e3e9871ba_63 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十五条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_e40e3e9871ba_65 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_e40e3e9871ba_65 (f : Key → Fact) :
    evaluate check_e40e3e9871ba_65 f = .opposed ↔ Opposed check_e40e3e9871ba_65 f :=
  opposed_iff _ _
example : probes check_e40e3e9871ba_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第十九条（节选）　城市重点地区的控制性详细规划未体现城市设计内容和要求的，应当及时修改完善。
条件义务
-/
def check_63e4f5ba690c_19 : Clause := .duty "城市重点地区的控制性详细规划未体现城市设计内容和要求的" "" "及时修改完善"
theorem rule_63e4f5ba690c_19 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_19 f = .opposed ↔ Opposed check_63e4f5ba690c_19 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第二十六条（节选）　控制性详细规划修改涉及市、县城乡总体规划、镇城乡总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_63e4f5ba690c_26 : Clause := .duty "控制性详细规划修改涉及市、县城乡总体规划、镇城乡总体规划强制性内容的" "" "先修改总体规划"
theorem rule_63e4f5ba690c_26 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_26 f = .opposed ↔ Opposed check_63e4f5ba690c_26 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十五条（节选）　确需变更的，建设单位应当向市、县人民政府城乡规划主管部门提出书面申请。
条件义务
-/
def check_63e4f5ba690c_35 : Clause := .duty "确需变更的" "建设单位" "向市、县人民政府城乡规划主管部门提出书面申请"
theorem rule_63e4f5ba690c_35 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_35 f = .opposed ↔ Opposed check_63e4f5ba690c_35 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十九条（节选）　在城市、镇规划区内进行建筑物、构筑物、桥隧道路、管线和其他工程建设的，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_63e4f5ba690c_39 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、桥隧道路、管线和其他工程建设的" "建设单位或者个人" "向城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_63e4f5ba690c_39 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_39 f = .opposed ↔ Opposed check_63e4f5ba690c_39 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十三条（节选）　城乡规划主管部门核发规划许可证依据的建设项目批准、核准、备案文件被撤销、撤回、吊销或者土地使用权被收回的，城乡规划主管部门应当注销相应的规划许可证。
条件义务
-/
def check_63e4f5ba690c_53 : Clause := .duty "城乡规划主管部门核发规划许可证依据的建设项目批准、核准、备案文件被撤销、撤回、吊销或者土地使用权被收回的" "城乡规划主管部门" "注销相应的规划许可证"
theorem rule_63e4f5ba690c_53 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_53 f = .opposed ↔ Opposed check_63e4f5ba690c_53 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第五十五条（节选）　未取得规划许可的建设项目进行施工的，市政公用服务单位及其他单位不得提供施工用水、用电。
条件禁止
-/
def check_63e4f5ba690c_55 : Clause := .ban "未取得规划许可的建设项目进行施工的" "市政公用服务单位及其他单位" "提供施工用水、用电"
theorem rule_63e4f5ba690c_55 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_55 f = .opposed ↔ Opposed check_63e4f5ba690c_55 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六十二条（节选）　中心城区各区的人民政府应当每年向本级人民代表大会常务委员会报告一次参与规划编制和修改、实施、特别是违法建设查处的情况，并接受监督。
并列义务
-/
def check_63e4f5ba690c_62 : Clause := .both "中心城区各区的人民政府" "每年向本级人民代表大会常务委员会报告一次参与规划编制和修改、实施、特别是违法建设查处的情况" "接受监督"
theorem rule_63e4f5ba690c_62 (f : Key → Fact) :
    evaluate check_63e4f5ba690c_62 f = .opposed ↔ Opposed check_63e4f5ba690c_62 f :=
  opposed_iff _ _
example : probes check_63e4f5ba690c_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第十五条（节选）　需要异地建设的，应当先建设后拆除。
条件义务
-/
def check_22902c37acd9_15 : Clause := .duty "需要异地建设的" "" "先建设后拆除"
theorem rule_22902c37acd9_15 (f : Key → Fact) :
    evaluate check_22902c37acd9_15 f = .opposed ↔ Opposed check_22902c37acd9_15 f :=
  opposed_iff _ _
example : probes check_22902c37acd9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十七条（节选）　擅自占用的，应当限期归还。
条件义务
-/
def check_ea376b4fdee0_17 : Clause := .duty "擅自占用的" "" "限期归还"
theorem rule_ea376b4fdee0_17 (f : Key → Fact) :
    evaluate check_ea376b4fdee0_17 f = .opposed ↔ Opposed check_ea376b4fdee0_17 f :=
  opposed_iff _ _
example : probes check_ea376b4fdee0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十四条（节选）　船舶、浮动设施的所有人、经营人应当按照规定从事航行、停泊和作业以及与水上交通安全有关的活动，并对其船舶、浮动设施的交通安全负责。
并列义务
-/
def check_8329ec8dcfcf_44 : Clause := .both "船舶、浮动设施的所有人、经营人" "按照规定从事航行、停泊和作业以及与水上交通安全有关的活动" "对其船舶、浮动设施的交通安全负责"
theorem rule_8329ec8dcfcf_44 (f : Key → Fact) :
    evaluate check_8329ec8dcfcf_44 f = .opposed ↔ Opposed check_8329ec8dcfcf_44 f :=
  opposed_iff _ _
example : probes check_8329ec8dcfcf_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十一条（节选）　市、县（区）人民政府应当建立突发事件社会动员机制，并系统协同相关应急机制。
并列义务
-/
def check_8329ec8dcfcf_61 : Clause := .both "市、县（区）人民政府" "建立突发事件社会动员机制" "系统协同相关应急机制"
theorem rule_8329ec8dcfcf_61 (f : Key → Fact) :
    evaluate check_8329ec8dcfcf_61 f = .opposed ↔ Opposed check_8329ec8dcfcf_61 f :=
  opposed_iff _ _
example : probes check_8329ec8dcfcf_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十八条（节选）　从事生活垃圾、建筑垃圾和厨余垃圾收集、运输、处理经营性服务的，应当经城市市容环境卫生主管部门批准。
条件义务
-/
def check_1fa8fa7fea79_18 : Clause := .duty "从事生活垃圾、建筑垃圾和厨余垃圾收集、运输、处理经营性服务的" "" "经城市市容环境卫生主管部门批准"
theorem rule_1fa8fa7fea79_18 (f : Key → Fact) :
    evaluate check_1fa8fa7fea79_18 f = .opposed ↔ Opposed check_1fa8fa7fea79_18 f :=
  opposed_iff _ _
example : probes check_1fa8fa7fea79_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十七条（节选）　确需变更设计方案的，必须报经原审批部门批准。
条件义务
-/
def check_1fa8fa7fea79_27 : Clause := .duty "确需变更设计方案的" "" "报经原审批部门批准"
theorem rule_1fa8fa7fea79_27 (f : Key → Fact) :
    evaluate check_1fa8fa7fea79_27 f = .opposed ↔ Opposed check_1fa8fa7fea79_27 f :=
  opposed_iff _ _
example : probes check_1fa8fa7fea79_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十六条（节选）　已经安装使用但属明令淘汰的，应当限期更换。
条件义务
-/
def check_56c3efcd5cb8_16 : Clause := .duty "已经安装使用但属明令淘汰的" "" "限期更换"
theorem rule_56c3efcd5cb8_16 (f : Key → Fact) :
    evaluate check_56c3efcd5cb8_16 f = .opposed ↔ Opposed check_56c3efcd5cb8_16 f :=
  opposed_iff _ _
example : probes check_56c3efcd5cb8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十五条（节选）　市生态环境主管部门、机构应当建立、完善环境信用管理数据库和环境守信激励、失信惩戒机制，并纳入统一的社会信用体系建设。
并列义务
-/
def check_50618bb65177_25 : Clause := .both "市生态环境主管部门、机构" "建立、完善环境信用管理数据库和环境守信激励、失信惩戒机制" "纳入统一的社会信用体系建设"
theorem rule_50618bb65177_25 (f : Key → Fact) :
    evaluate check_50618bb65177_25 f = .opposed ↔ Opposed check_50618bb65177_25 f :=
  opposed_iff _ _
example : probes check_50618bb65177_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十六条（节选）　检举人检举所在单位的，该单位不得以解除、变更劳动合同或者其他方式对检举人进行打击报复。
条件禁止
-/
def check_50618bb65177_26 : Clause := .ban "检举人检举所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对检举人进行打击报复"
theorem rule_50618bb65177_26 (f : Key → Fact) :
    evaluate check_50618bb65177_26 f = .opposed ↔ Opposed check_50618bb65177_26 f :=
  opposed_iff _ _
example : probes check_50618bb65177_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十七条（节选）　不能密闭的，应当采取措施减少废气排放。
条件义务
-/
def check_50618bb65177_37 : Clause := .duty "不能密闭的" "" "采取措施减少废气排放"
theorem rule_50618bb65177_37 (f : Key → Fact) :
    evaluate check_50618bb65177_37 f = .opposed ↔ Opposed check_50618bb65177_37 f :=
  opposed_iff _ _
example : probes check_50618bb65177_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十一条（节选）　可燃性气体回收利用装置不能正常作业的，应当及时修复或者更新。
条件义务
-/
def check_50618bb65177_41 : Clause := .duty "可燃性气体回收利用装置不能正常作业的" "" "及时修复或者更新"
theorem rule_50618bb65177_41 (f : Key → Fact) :
    evaluate check_50618bb65177_41 f = .opposed ↔ Opposed check_50618bb65177_41 f :=
  opposed_iff _ _
example : probes check_50618bb65177_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五十三条（节选）　施工单位应当积极配合，并保证扬尘智能监控系统正常运行。
并列义务
-/
def check_50618bb65177_53 : Clause := .both "施工单位" "积极配合" "保证扬尘智能监控系统正常运行"
theorem rule_50618bb65177_53 (f : Key → Fact) :
    evaluate check_50618bb65177_53 f = .opposed ↔ Opposed check_50618bb65177_53 f :=
  opposed_iff _ _
example : probes check_50618bb65177_53 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第六十二条（节选）　市生态环境主管部门、机构应当及时对产生突发环境事件的大气污染物进行监测，并向社会公布监测信息。
并列义务
-/
def check_50618bb65177_62 : Clause := .both "市生态环境主管部门、机构" "及时对产生突发环境事件的大气污染物进行监测" "向社会公布监测信息"
theorem rule_50618bb65177_62 (f : Key → Fact) :
    evaluate check_50618bb65177_62 f = .opposed ↔ Opposed check_50618bb65177_62 f :=
  opposed_iff _ _
example : probes check_50618bb65177_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第十四条（节选）　巡游车经营者合并、分立或者变更经营主体名称的，应当到原许可机关办理变更许可手续。
条件义务
-/
def check_b5f79c8eeb78_14 : Clause := .duty "巡游车经营者合并、分立或者变更经营主体名称的" "" "到原许可机关办理变更许可手续"
theorem rule_b5f79c8eeb78_14 (f : Key → Fact) :
    evaluate check_b5f79c8eeb78_14 f = .opposed ↔ Opposed check_b5f79c8eeb78_14 f :=
  opposed_iff _ _
example : probes check_b5f79c8eeb78_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第五十一条（节选）　依法处理完毕的，应当及时返还车辆。
条件义务
-/
def check_b5f79c8eeb78_51 : Clause := .duty "依法处理完毕的" "" "及时返还车辆"
theorem rule_b5f79c8eeb78_51 (f : Key → Fact) :
    evaluate check_b5f79c8eeb78_51 f = .opposed ↔ Opposed check_b5f79c8eeb78_51 f :=
  opposed_iff _ _
example : probes check_b5f79c8eeb78_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十九条（节选）　占用或者挖掘由市政设施行政主管部门管理的城市道路的，应当依法向市政设施行政主管部门交纳城市道路占用费或者城市道路挖掘修复费。
条件义务
-/
def check_2d08586e9de8_29 : Clause := .duty "占用或者挖掘由市政设施行政主管部门管理的城市道路的" "" "依法向市政设施行政主管部门交纳城市道路占用费或者城市道路挖掘修复费"
theorem rule_2d08586e9de8_29 (f : Key → Fact) :
    evaluate check_2d08586e9de8_29 f = .opposed ↔ Opposed check_2d08586e9de8_29 f :=
  opposed_iff _ _
example : probes check_2d08586e9de8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十八条（节选）　因特殊情况需要拆除、迁移、改动城市照明设施的，应当经市政设施行政主管部门同意。
条件义务
-/
def check_2d08586e9de8_48 : Clause := .duty "因特殊情况需要拆除、迁移、改动城市照明设施的" "" "经市政设施行政主管部门同意"
theorem rule_2d08586e9de8_48 (f : Key → Fact) :
    evaluate check_2d08586e9de8_48 f = .opposed ↔ Opposed check_2d08586e9de8_48 f :=
  opposed_iff _ _
example : probes check_2d08586e9de8_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第十九条（节选）　未经排放检验或者排放检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_cb1297de6897_19 : Clause := .ban "未经排放检验或者排放检验不合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_cb1297de6897_19 (f : Key → Fact) :
    evaluate check_cb1297de6897_19 f = .opposed ↔ Opposed check_cb1297de6897_19 f :=
  opposed_iff _ _
example : probes check_cb1297de6897_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第九条（节选）　外地来兰人员在本市火葬区域内死亡的，应当在本市火葬。
条件义务
-/
def check_1bbf353f357e_9 : Clause := .duty "外地来兰人员在本市火葬区域内死亡的" "" "在本市火葬"
theorem rule_1bbf353f357e_9 (f : Key → Fact) :
    evaluate check_1bbf353f357e_9 f = .opposed ↔ Opposed check_1bbf353f357e_9 f :=
  opposed_iff _ _
example : probes check_1bbf353f357e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十四条（节选）　市、县（区）有关部门制定的突发事件应急预案中涉及气象灾害防御的，应当与气象灾害应急预案相互衔接。
条件义务
-/
def check_dd3e8bf2a08b_14 : Clause := .duty "市、县（区）有关部门制定的突发事件应急预案中涉及气象灾害防御的" "" "与气象灾害应急预案相互衔接"
theorem rule_dd3e8bf2a08b_14 (f : Key → Fact) :
    evaluate check_dd3e8bf2a08b_14 f = .opposed ↔ Opposed check_dd3e8bf2a08b_14 f :=
  opposed_iff _ _
example : probes check_dd3e8bf2a08b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十五条（节选）　自然资源主管部门应当保障气象灾害防御基础设施的建设用地，并将其纳入城乡公用设施用地范围。
并列义务
-/
def check_dd3e8bf2a08b_15 : Clause := .both "自然资源主管部门" "保障气象灾害防御基础设施的建设用地" "将其纳入城乡公用设施用地范围"
theorem rule_dd3e8bf2a08b_15 (f : Key → Fact) :
    evaluate check_dd3e8bf2a08b_15 f = .opposed ↔ Opposed check_dd3e8bf2a08b_15 f :=
  opposed_iff _ _
example : probes check_dd3e8bf2a08b_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十五条（节选）　河道采砂规划涉及航道、海事的，应当事先征求交通运输主管部门的意见。
条件义务
-/
def check_f772148ff8c2_15 : Clause := .duty "河道采砂规划涉及航道、海事的" "" "事先征求交通运输主管部门的意见"
theorem rule_f772148ff8c2_15 (f : Key → Fact) :
    evaluate check_f772148ff8c2_15 f = .opposed ↔ Opposed check_f772148ff8c2_15 f :=
  opposed_iff _ _
example : probes check_f772148ff8c2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十七条（节选）　界桩损毁或者公示牌内容变动、污损的，应当及时更新。
条件义务
-/
def check_f772148ff8c2_17 : Clause := .duty "界桩损毁或者公示牌内容变动、污损的" "" "及时更新"
theorem rule_f772148ff8c2_17 (f : Key → Fact) :
    evaluate check_f772148ff8c2_17 f = .opposed ↔ Opposed check_f772148ff8c2_17 f :=
  opposed_iff _ _
example : probes check_f772148ff8c2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当定期组织开展烟花爆竹安全管理的宣传，并在重大节日期间加大对烟花爆竹燃放安全管理的宣传力度。
并列义务
-/
def check_ce5c991bd739_7 : Clause := .both "市、县（区）人民政府及其有关部门" "定期组织开展烟花爆竹安全管理的宣传" "在重大节日期间加大对烟花爆竹燃放安全管理的宣传力度"
theorem rule_ce5c991bd739_7 (f : Key → Fact) :
    evaluate check_ce5c991bd739_7 f = .opposed ↔ Opposed check_ce5c991bd739_7 f :=
  opposed_iff _ _
example : probes check_ce5c991bd739_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第四条（节选）　市、县（区）人民政府应当加强对燃气管理工作的领导，并将燃气工作纳入国民经济和社会发展规划。
并列义务
-/
def check_5e104a6dae02_4 : Clause := .both "市、县（区）人民政府" "加强对燃气管理工作的领导" "将燃气工作纳入国民经济和社会发展规划"
theorem rule_5e104a6dae02_4 (f : Key → Fact) :
    evaluate check_5e104a6dae02_4 f = .opposed ↔ Opposed check_5e104a6dae02_4 f :=
  opposed_iff _ _
example : probes check_5e104a6dae02_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第二十三条（节选）　燃气经营者应当公示业务流程、服务承诺、收费标准和服务热线等信息，并按照国家燃气服务标准提供服务。
并列义务
-/
def check_5e104a6dae02_23 : Clause := .both "燃气经营者" "公示业务流程、服务承诺、收费标准和服务热线等信息" "按照国家燃气服务标准提供服务"
theorem rule_5e104a6dae02_23 (f : Key → Fact) :
    evaluate check_5e104a6dae02_23 f = .opposed ↔ Opposed check_5e104a6dae02_23 f :=
  opposed_iff _ _
example : probes check_5e104a6dae02_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第二十六条（节选）　业主委员会任期届满逾期未进行换届选举的，街道办事处、乡（镇）人民政府应当指导督促换届选举。
条件义务
-/
def check_1688784fbd3c_26 : Clause := .duty "业主委员会任期届满逾期未进行换届选举的" "街道办事处、乡（镇）人民政府" "指导督促换届选举"
theorem rule_1688784fbd3c_26 (f : Key → Fact) :
    evaluate check_1688784fbd3c_26 f = .opposed ↔ Opposed check_1688784fbd3c_26 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第三十三条（节选）　影响消防通道、避难场所、燃气使用安全、楼宇通道、电梯使用以及共用设施设备共有功能的，不得分割划分为独立的物业管理区域。
条件禁止
-/
def check_1688784fbd3c_33 : Clause := .ban "影响消防通道、避难场所、燃气使用安全、楼宇通道、电梯使用以及共用设施设备共有功能的" "" "分割划分为独立的物业管理区域"
theorem rule_1688784fbd3c_33 (f : Key → Fact) :
    evaluate check_1688784fbd3c_33 f = .opposed ↔ Opposed check_1688784fbd3c_33 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第五十三条（节选）　物业管理区域内依法配建的人民防空工程平时用作停车位的，应当向全体业主、物业使用人开放。
条件义务
-/
def check_1688784fbd3c_53 : Clause := .duty "物业管理区域内依法配建的人民防空工程平时用作停车位的" "" "向全体业主、物业使用人开放"
theorem rule_1688784fbd3c_53 (f : Key → Fact) :
    evaluate check_1688784fbd3c_53 f = .opposed ↔ Opposed check_1688784fbd3c_53 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第五十七条（节选）　区（县）住房和城乡建设行政主管部门和街道办事处、乡（镇）人民政府应当加强对本辖区内物业服务情况的监督检查，并及时共享物业服务人诚信管理信息、物业服务合同、物业管理区域划分、承接查验备案等信息。
并列义务
-/
def check_1688784fbd3c_57 : Clause := .both "区（县）住房和城乡建设行政主管部门和街道办事处、乡（镇）人民政府" "加强对本辖区内物业服务情况的监督检查" "及时共享物业服务人诚信管理信息、物业服务合同、物业管理区域划分、承接查验备案等信息"
theorem rule_1688784fbd3c_57 (f : Key → Fact) :
    evaluate check_1688784fbd3c_57 f = .opposed ↔ Opposed check_1688784fbd3c_57 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_57 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六十九条（节选）　业主对专项维修资金使用有异议的，专项维修资金监管部门、业主委员会应当予以答复。
条件义务
-/
def check_1688784fbd3c_69 : Clause := .duty "业主对专项维修资金使用有异议的" "专项维修资金监管部门、业主委员会" "予以答复"
theorem rule_1688784fbd3c_69 (f : Key → Fact) :
    evaluate check_1688784fbd3c_69 f = .opposed ↔ Opposed check_1688784fbd3c_69 f :=
  opposed_iff _ _
example : probes check_1688784fbd3c_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十七条（节选）　市、县(区)科学技术行政主管部门应当会同同级人力资源和社会保障行政主管部门建立科技研发单位和科技人员学术诚信管理制度，并建立相应的信息收集与共享机制。
并列义务
-/
def check_7e245bdd920b_37 : Clause := .both "市、县(区)科学技术行政主管部门" "会同同级人力资源和社会保障行政主管部门建立科技研发单位和科技人员学术诚信管理制度" "建立相应的信息收集与共享机制"
theorem rule_7e245bdd920b_37 (f : Key → Fact) :
    evaluate check_7e245bdd920b_37 f = .opposed ↔ Opposed check_7e245bdd920b_37 f :=
  opposed_iff _ _
example : probes check_7e245bdd920b_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十二条（节选）　因生产经营排放、贮存、装卸作业造成航道淤浅的，有关责任单位和个人应当及时清除。
条件义务
-/
def check_4f5ac9f18c67_22 : Clause := .duty "因生产经营排放、贮存、装卸作业造成航道淤浅的" "有关责任单位和个人" "及时清除"
theorem rule_4f5ac9f18c67_22 (f : Key → Fact) :
    evaluate check_4f5ac9f18c67_22 f = .opposed ↔ Opposed check_4f5ac9f18c67_22 f :=
  opposed_iff _ _
example : probes check_4f5ac9f18c67_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第十七条（节选）　药品生产、经营企业捐赠药品的，应当向受赠方提供药品生产或者经营许可证、药品批准证明文件的复印件、药品生产厂家或者法定机构出具的捐赠时的药品检验报告书复印件及国家规定的相关资料。
条件义务
-/
def check_42fd2c4c8f83_17 : Clause := .duty "药品生产、经营企业捐赠药品的" "" "向受赠方提供药品生产或者经营许可证、药品批准证明文件的复印件、药品生产厂家或者法定机构出具的捐赠时的药品检验报告书复印件及国家规定的相关资料"
theorem rule_42fd2c4c8f83_17 (f : Key → Fact) :
    evaluate check_42fd2c4c8f83_17 f = .opposed ↔ Opposed check_42fd2c4c8f83_17 f :=
  opposed_iff _ _
example : probes check_42fd2c4c8f83_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十八条（节选）　因轨道交通建设需对管线迁改的，管线产权单位和管线管理使用单位应当依法予以配合实施。
条件义务
-/
def check_2472ad7ec116_18 : Clause := .duty "因轨道交通建设需对管线迁改的" "管线产权单位和管线管理使用单位" "依法予以配合实施"
theorem rule_2472ad7ec116_18 (f : Key → Fact) :
    evaluate check_2472ad7ec116_18 f = .opposed ↔ Opposed check_2472ad7ec116_18 f :=
  opposed_iff _ _
example : probes check_2472ad7ec116_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十六条（节选）　确需关闭的，应当征得轨道交通运营单位同意。
条件义务
-/
def check_2472ad7ec116_36 : Clause := .duty "确需关闭的" "" "征得轨道交通运营单位同意"
theorem rule_2472ad7ec116_36 (f : Key → Fact) :
    evaluate check_2472ad7ec116_36 f = .opposed ↔ Opposed check_2472ad7ec116_36 f :=
  opposed_iff _ _
example : probes check_2472ad7ec116_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第十七条（节选）　电动自行车报废的，车辆所有人应当向登记地公安机关交通管理部门申请办理注销登记。
条件义务
-/
def check_8e6dd975685d_17 : Clause := .duty "电动自行车报废的" "车辆所有人" "向登记地公安机关交通管理部门申请办理注销登记"
theorem rule_8e6dd975685d_17 (f : Key → Fact) :
    evaluate check_8e6dd975685d_17 f = .opposed ↔ Opposed check_8e6dd975685d_17 f :=
  opposed_iff _ _
example : probes check_8e6dd975685d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二十二条（节选）　市交通运输主管部门应当每年根据本市道路交通状况和市民出行的实际需求确定在本市投放的共享自行车总量，并明确共享自行车运营单位的责任。
并列义务
-/
def check_8e6dd975685d_22 : Clause := .both "市交通运输主管部门" "每年根据本市道路交通状况和市民出行的实际需求确定在本市投放的共享自行车总量" "明确共享自行车运营单位的责任"
theorem rule_8e6dd975685d_22 (f : Key → Fact) :
    evaluate check_8e6dd975685d_22 f = .opposed ↔ Opposed check_8e6dd975685d_22 f :=
  opposed_iff _ _
example : probes check_8e6dd975685d_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第三十二条（节选）　道路交通安全设施未经验收或者验收不合格的，不得通车运行。
条件禁止
-/
def check_8e6dd975685d_32 : Clause := .ban "道路交通安全设施未经验收或者验收不合格的" "" "通车运行"
theorem rule_8e6dd975685d_32 (f : Key → Fact) :
    evaluate check_8e6dd975685d_32 f = .opposed ↔ Opposed check_8e6dd975685d_32 f :=
  opposed_iff _ _
example : probes check_8e6dd975685d_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第十条（节选）　有关部门应当依法及时调查处理，并对投诉举报人的个人信息保密。
并列义务
-/
def check_738d7c8bed5c_10 : Clause := .both "有关部门" "依法及时调查处理" "对投诉举报人的个人信息保密"
theorem rule_738d7c8bed5c_10 (f : Key → Fact) :
    evaluate check_738d7c8bed5c_10 f = .opposed ↔ Opposed check_738d7c8bed5c_10 f :=
  opposed_iff _ _
example : probes check_738d7c8bed5c_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十二条（节选）　以国有资产出资的，应当按照国家有关规定办理。
条件义务
-/
def check_946244cafcce_22 : Clause := .duty "以国有资产出资的" "" "按照国家有关规定办理"
theorem rule_946244cafcce_22 (f : Key → Fact) :
    evaluate check_946244cafcce_22 f = .opposed ↔ Opposed check_946244cafcce_22 f :=
  opposed_iff _ _
example : probes check_946244cafcce_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
