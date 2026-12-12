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

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第十八条（节选）　建设单位未按照规定整改的，不得交付物业。
条件禁止
-/
def check_f56bef3f9b7c_18 : Clause := .ban "建设单位未按照规定整改的" "" "交付物业"
theorem rule_f56bef3f9b7c_18 (f : Key → Fact) :
    evaluate check_f56bef3f9b7c_18 f = .opposed ↔ Opposed check_f56bef3f9b7c_18 f :=
  opposed_iff _ _
example : probes check_f56bef3f9b7c_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十七条（节选）　物业费实行政府指导价的，价格管理部门应当会同物业管理主管部门制定公布并定期调整相应的基准价及其浮动幅度。
条件义务
-/
def check_f56bef3f9b7c_27 : Clause := .duty "物业费实行政府指导价的" "价格管理部门" "会同物业管理主管部门制定公布并定期调整相应的基准价及其浮动幅度"
theorem rule_f56bef3f9b7c_27 (f : Key → Fact) :
    evaluate check_f56bef3f9b7c_27 f = .opposed ↔ Opposed check_f56bef3f9b7c_27 f :=
  opposed_iff _ _
example : probes check_f56bef3f9b7c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第二十九条（节选）　确需利用公共场所、共用部位、共用设施设备开展经营性活动的，应当经业主大会同意。
条件义务
-/
def check_f56bef3f9b7c_29 : Clause := .duty "确需利用公共场所、共用部位、共用设施设备开展经营性活动的" "" "经业主大会同意"
theorem rule_f56bef3f9b7c_29 (f : Key → Fact) :
    evaluate check_f56bef3f9b7c_29 f = .opposed ↔ Opposed check_f56bef3f9b7c_29 f :=
  opposed_iff _ _
example : probes check_f56bef3f9b7c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十条（节选）　业主申请查阅与其利益相关的物业档案的，物业服务人应当予以配合。
条件义务
-/
def check_f56bef3f9b7c_30 : Clause := .duty "业主申请查阅与其利益相关的物业档案的" "物业服务人" "予以配合"
theorem rule_f56bef3f9b7c_30 (f : Key → Fact) :
    evaluate check_f56bef3f9b7c_30 f = .opposed ↔ Opposed check_f56bef3f9b7c_30 f :=
  opposed_iff _ _
example : probes check_f56bef3f9b7c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十三条（节选）　街道办事处、乡镇人民政府应当定期组织排查危旧房屋、楼道堆放、占用消防通道、非机动车违规充电等安全隐患，并对有关情况依法处理。
并列义务
-/
def check_f56bef3f9b7c_33 : Clause := .both "街道办事处、乡镇人民政府" "定期组织排查危旧房屋、楼道堆放、占用消防通道、非机动车违规充电等安全隐患" "对有关情况依法处理"
theorem rule_f56bef3f9b7c_33 (f : Key → Fact) :
    evaluate check_f56bef3f9b7c_33 f = .opposed ↔ Opposed check_f56bef3f9b7c_33 f :=
  opposed_iff _ _
example : probes check_f56bef3f9b7c_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第十四条（节选）　通过互联网等信息网络销售的，应当在产品介绍页面显著位置明示信阳毛尖防伪溯源专用标识。
条件义务
-/
def check_c7aa218003b2_14 : Clause := .duty "通过互联网等信息网络销售的" "" "在产品介绍页面显著位置明示信阳毛尖防伪溯源专用标识"
theorem rule_c7aa218003b2_14 (f : Key → Fact) :
    evaluate check_c7aa218003b2_14 f = .opposed ↔ Opposed check_c7aa218003b2_14 f :=
  opposed_iff _ _
example : probes check_c7aa218003b2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十条（节选）　城市管理主管部门应当会同农业农村主管部门根据国家有关标准制定道路清扫、保洁以及生活垃圾的收集、运输和处理等环境卫生作业规范，并实施监督管理。
并列义务
-/
def check_37343e54f7f2_20 : Clause := .both "城市管理主管部门" "会同农业农村主管部门根据国家有关标准制定道路清扫、保洁以及生活垃圾的收集、运输和处理等环境卫生作业规范" "实施监督管理"
theorem rule_37343e54f7f2_20 (f : Key → Fact) :
    evaluate check_37343e54f7f2_20 f = .opposed ↔ Opposed check_37343e54f7f2_20 f :=
  opposed_iff _ _
example : probes check_37343e54f7f2_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二十二条（节选）　绿地、绿化带损坏或者行道树缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_e96b4b3ef705_22 : Clause := .duty "绿地、绿化带损坏或者行道树缺株、枯死的" "" "及时补植、更换"
theorem rule_e96b4b3ef705_22 (f : Key → Fact) :
    evaluate check_e96b4b3ef705_22 f = .opposed ↔ Opposed check_e96b4b3ef705_22 f :=
  opposed_iff _ _
example : probes check_e96b4b3ef705_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十七条（节选）　因施工作业需要临时封堵排水管道或者改变排水流向的，建设单位应当在施工前与养护维修责任单位确定施工方案。
条件义务
-/
def check_667813961dc9_27 : Clause := .duty "因施工作业需要临时封堵排水管道或者改变排水流向的" "建设单位" "在施工前与养护维修责任单位确定施工方案"
theorem rule_667813961dc9_27 (f : Key → Fact) :
    evaluate check_667813961dc9_27 f = .opposed ↔ Opposed check_667813961dc9_27 f :=
  opposed_iff _ _
example : probes check_667813961dc9_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第十五条（节选）　因国土空间总体规划调整减少绿地的，自然资源和规划部门应当就近规划增补同等面积的绿地。
条件义务
-/
def check_413eaeab29a8_15 : Clause := .duty "因国土空间总体规划调整减少绿地的" "自然资源和规划部门" "就近规划增补同等面积的绿地"
theorem rule_413eaeab29a8_15 (f : Key → Fact) :
    evaluate check_413eaeab29a8_15 f = .opposed ↔ Opposed check_413eaeab29a8_15 f :=
  opposed_iff _ _
example : probes check_413eaeab29a8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十条（节选）　机关、事业单位和文化、教育、体育等公共建筑适宜采取屋顶绿化的，应当实施屋顶绿化。
条件义务
-/
def check_413eaeab29a8_20 : Clause := .duty "机关、事业单位和文化、教育、体育等公共建筑适宜采取屋顶绿化的" "" "实施屋顶绿化"
theorem rule_413eaeab29a8_20 (f : Key → Fact) :
    evaluate check_413eaeab29a8_20 f = .opposed ↔ Opposed check_413eaeab29a8_20 f :=
  opposed_iff _ _
example : probes check_413eaeab29a8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十三条（节选）　绿化管理责任人发生变更的，应当办理变更移交手续。
条件义务
-/
def check_413eaeab29a8_23 : Clause := .duty "绿化管理责任人发生变更的" "" "办理变更移交手续"
theorem rule_413eaeab29a8_23 (f : Key → Fact) :
    evaluate check_413eaeab29a8_23 f = .opposed ↔ Opposed check_413eaeab29a8_23 f :=
  opposed_iff _ _
example : probes check_413eaeab29a8_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十五条（节选）　城市道路交通安全设施出现损毁、灭失的，管理部门或者维护部门应当设置警示标志并及时修复。
条件义务
-/
def check_946462194ae8_15 : Clause := .duty "城市道路交通安全设施出现损毁、灭失的" "管理部门或者维护部门" "设置警示标志并及时修复"
theorem rule_946462194ae8_15 (f : Key → Fact) :
    evaluate check_946462194ae8_15 f = .opposed ↔ Opposed check_946462194ae8_15 f :=
  opposed_iff _ _
example : probes check_946462194ae8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第十八条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_ea33ca1693db_18 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_ea33ca1693db_18 (f : Key → Fact) :
    evaluate check_ea33ca1693db_18 f = .opposed ↔ Opposed check_ea33ca1693db_18 f :=
  opposed_iff _ _
example : probes check_ea33ca1693db_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第十七条（节选）　政务服务工作人员周末、节假日提供政务服务的，应当按照规定给予相应补助或者补休。
条件义务
-/
def check_1b4553b9c3f5_17 : Clause := .duty "政务服务工作人员周末、节假日提供政务服务的" "" "按照规定给予相应补助或者补休"
theorem rule_1b4553b9c3f5_17 (f : Key → Fact) :
    evaluate check_1b4553b9c3f5_17 f = .opposed ↔ Opposed check_1b4553b9c3f5_17 f :=
  opposed_iff _ _
example : probes check_1b4553b9c3f5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第十条（节选）　涉及文物保护的，应当符合有关法律、法规的规定。
条件义务
-/
def check_ab519164291f_10 : Clause := .duty "涉及文物保护的" "" "符合有关法律、法规的规定"
theorem rule_ab519164291f_10 (f : Key → Fact) :
    evaluate check_ab519164291f_10 f = .opposed ↔ Opposed check_ab519164291f_10 f :=
  opposed_iff _ _
example : probes check_ab519164291f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二十三条（节选）　发现证照不全、存在虚假信息或者其他违法行为的，应当停止提供服务。
条件义务
-/
def check_ab519164291f_23 : Clause := .duty "发现证照不全、存在虚假信息或者其他违法行为的" "" "停止提供服务"
theorem rule_ab519164291f_23 (f : Key → Fact) :
    evaluate check_ab519164291f_23 f = .opposed ↔ Opposed check_ab519164291f_23 f :=
  opposed_iff _ _
example : probes check_ab519164291f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第九条（节选）　河道采砂规划涉及铁路、公路、桥梁、渡口、航道、电力、通信等设施及自然保护区、风景名胜区、湿地公园、森林公园和地质公园等保护范围的，应当征求有关部门的意见。
条件义务
-/
def check_2438e3e147ed_9 : Clause := .duty "河道采砂规划涉及铁路、公路、桥梁、渡口、航道、电力、通信等设施及自然保护区、风景名胜区、湿地公园、森林公园和地质公园等保护范围的" "" "征求有关部门的意见"
theorem rule_2438e3e147ed_9 (f : Key → Fact) :
    evaluate check_2438e3e147ed_9 f = .opposed ↔ Opposed check_2438e3e147ed_9 f :=
  opposed_iff _ _
example : probes check_2438e3e147ed_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第十九条（节选）　饮用水水源保护所涉及的乡（镇）人民政府、街道办事处发现饮用水水源受到污染或者可能受到污染的，应当及时采取措施并向有关主管部门报告。
条件义务
-/
def check_d080b10cadfd_19 : Clause := .duty "饮用水水源保护所涉及的乡（镇）人民政府、街道办事处发现饮用水水源受到污染或者可能受到污染的" "" "及时采取措施并向有关主管部门报告"
theorem rule_d080b10cadfd_19 (f : Key → Fact) :
    evaluate check_d080b10cadfd_19 f = .opposed ↔ Opposed check_d080b10cadfd_19 f :=
  opposed_iff _ _
example : probes check_d080b10cadfd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
