import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第十二条（节选）　历史文化名城保护规划经批准公布后，任何单位和个人不得擅自修改；
分句条件禁止
-/
def check_cdd50cb917f6_12 : Branch := ⟨.b, "历史文化名城保护规划经批准公布后", "任何单位和个人", "擅自修改", ""⟩
theorem rule_cdd50cb917f6_12 (e) :
    evaluate check_cdd50cb917f6_12 e = .opposed ↔ Violated check_cdd50cb917f6_12 e :=
  conflict_iff _ _
example : tests check_cdd50cb917f6_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十五条（节选）　在对历史建筑进行维护和修缮前，应当经文物行政部门会同规划行政部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_cdd50cb917f6_25 : Branch := ⟨.dd, "在对历史建筑进行维护和修缮前", "", "经文物行政部门会同规划行政部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_cdd50cb917f6_25 (e) :
    evaluate check_cdd50cb917f6_25 e = .opposed ↔ Violated check_cdd50cb917f6_25 e :=
  conflict_iff _ _
example : tests check_cdd50cb917f6_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第二十九条（节选）　确需更改或者取消的，地名行政部门应当征求文物行政部门的意见。
分句条件义务
-/
def check_cdd50cb917f6_29 : Branch := ⟨.d, "确需更改或者取消的", "地名行政部门", "征求文物行政部门的意见", ""⟩
theorem rule_cdd50cb917f6_29 (e) :
    evaluate check_cdd50cb917f6_29 e = .opposed ↔ Violated check_cdd50cb917f6_29 e :=
  conflict_iff _ _
example : tests check_cdd50cb917f6_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十八条（节选）　市和区、县（市）人民政府及其有关主管部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_1374f146715e_18 : Branch := ⟨.db, "", "市和区、县（市）人民政府及其有关主管部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_1374f146715e_18 (e) :
    evaluate check_1374f146715e_18 e = .opposed ↔ Violated check_1374f146715e_18 e :=
  conflict_iff _ _
example : tests check_1374f146715e_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第十九条（节选）　市和区、县（市）人民政府及其有关主管部门应当对市场主体跨区域变更住所或者经营场所提供便利，不得对市场主体变更住所或者经营场所设置障碍。
义务与禁止
-/
def check_1374f146715e_19 : Branch := ⟨.db, "", "市和区、县（市）人民政府及其有关主管部门", "对市场主体跨区域变更住所或者经营场所提供便利", "对市场主体变更住所或者经营场所设置障碍"⟩
theorem rule_1374f146715e_19 (e) :
    evaluate check_1374f146715e_19 e = .opposed ↔ Violated check_1374f146715e_19 e :=
  conflict_iff _ _
example : tests check_1374f146715e_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第十四条（节选）　单位应当按时、足额为职工缴存住房公积金，不得逾期缴存或者少缴。
义务与禁止
-/
def check_6ea5e7686920_14 : Branch := ⟨.db, "", "单位", "按时、足额为职工缴存住房公积金", "逾期缴存或者少缴"⟩
theorem rule_6ea5e7686920_14 (e) :
    evaluate check_6ea5e7686920_14 e = .opposed ↔ Violated check_6ea5e7686920_14 e :=
  conflict_iff _ _
example : tests check_6ea5e7686920_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第十四条（节选）　担保机构从事中小企业担保业务的，应当依法向市中小企业主管部门备案，并按照国家有关规定享受优惠待遇。
条件下的两项义务
-/
def check_47043b4c55d2_14 : Branch := ⟨.dd, "担保机构从事中小企业担保业务的", "", "依法向市中小企业主管部门备案", "按照国家有关规定享受优惠待遇"⟩
theorem rule_47043b4c55d2_14 (e) :
    evaluate check_47043b4c55d2_14 e = .opposed ↔ Violated check_47043b4c55d2_14 e :=
  conflict_iff _ _
example : tests check_47043b4c55d2_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第十二条（节选）　任何单位或者个人不得擅自改变公共体育设施的用途和功能，不得缩小其建设规模和减少其用地面积。
两项禁止
-/
def check_e2642e249346_12 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变公共体育设施的用途和功能", "缩小其建设规模和减少其用地面积"⟩
theorem rule_e2642e249346_12 (e) :
    evaluate check_e2642e249346_12 e = .opposed ↔ Violated check_e2642e249346_12 e :=
  conflict_iff _ _
example : tests check_e2642e249346_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十四条（节选）　运载不可解体的超限物品的，应当按照指定的时间、路线、时速行驶，并悬挂明显标志。
条件下的两项义务
-/
def check_1dd93ce1ee1b_14 : Branch := ⟨.dd, "运载不可解体的超限物品的", "", "按照指定的时间、路线、时速行驶", "悬挂明显标志"⟩
theorem rule_1dd93ce1ee1b_14 (e) :
    evaluate check_1dd93ce1ee1b_14 e = .opposed ↔ Violated check_1dd93ce1ee1b_14 e :=
  conflict_iff _ _
example : tests check_1dd93ce1ee1b_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第十四条（节选）　从事再生资源回收经营的经营者所登记的事项发生变更时，应当依法到工商行政管理部门办理变更登记，并按照规定向再生资源管理机构和公安机关备案。
条件下的两项义务
-/
def check_66861cdfde92_14 : Branch := ⟨.dd, "从事再生资源回收经营的经营者所登记的事项发生变更时", "", "依法到工商行政管理部门办理变更登记", "按照规定向再生资源管理机构和公安机关备案"⟩
theorem rule_66861cdfde92_14 (e) :
    evaluate check_66861cdfde92_14 e = .opposed ↔ Violated check_66861cdfde92_14 e :=
  conflict_iff _ _
example : tests check_66861cdfde92_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第九条（节选）　现有农田水利工程设施达不到标准的，应当通过改造逐步达到标准。
分句条件义务
-/
def check_3bf5821a4a0a_9 : Branch := ⟨.d, "现有农田水利工程设施达不到标准的", "", "通过改造逐步达到标准", ""⟩
theorem rule_3bf5821a4a0a_9 (e) :
    evaluate check_3bf5821a4a0a_9 e = .opposed ↔ Violated check_3bf5821a4a0a_9 e :=
  conflict_iff _ _
example : tests check_3bf5821a4a0a_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第十四条（节选）　文物行政部门接到报告后，应当在12小时内到达现场，启动考古勘探、发掘审批程序。
分句条件义务
-/
def check_37542dca459f_14 : Branch := ⟨.d, "文物行政部门接到报告后", "", "在12小时内到达现场，启动考古勘探、发掘审批程序", ""⟩
theorem rule_37542dca459f_14 (e) :
    evaluate check_37542dca459f_14 e = .opposed ↔ Violated check_37542dca459f_14 e :=
  conflict_iff _ _
example : tests check_37542dca459f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十四条（节选）　地铁沿线及车站周边用地尚未出让或者划拨的，市规划和国土主管部门应当将整体设计要求纳入土地的规划条件；
分句条件义务
-/
def check_7cf88e5d32b3_14 : Branch := ⟨.d, "地铁沿线及车站周边用地尚未出让或者划拨的", "市规划和国土主管部门", "将整体设计要求纳入土地的规划条件", ""⟩
theorem rule_7cf88e5d32b3_14 (e) :
    evaluate check_7cf88e5d32b3_14 e = .opposed ↔ Violated check_7cf88e5d32b3_14 e :=
  conflict_iff _ _
example : tests check_7cf88e5d32b3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十七条（节选）　因结合建设给其造成损失的，地铁建设单位应当依法承担相应的责任。
分句条件义务
-/
def check_7cf88e5d32b3_17 : Branch := ⟨.d, "因结合建设给其造成损失的", "地铁建设单位", "依法承担相应的责任", ""⟩
theorem rule_7cf88e5d32b3_17 (e) :
    evaluate check_7cf88e5d32b3_17 e = .opposed ↔ Violated check_7cf88e5d32b3_17 e :=
  conflict_iff _ _
example : tests check_7cf88e5d32b3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十九条（节选）　地铁工程竣工后，地铁建设单位应当及时对因施工造成的道路开挖、管线迁移和绿化损坏等进行恢复，并完成临时道路、管线、建（构）筑物等的拆除和清理。
条件下的两项义务
-/
def check_7cf88e5d32b3_19 : Branch := ⟨.dd, "地铁工程竣工后", "地铁建设单位", "及时对因施工造成的道路开挖、管线迁移和绿化损坏等进行恢复", "完成临时道路、管线、建（构）筑物等的拆除和清理"⟩
theorem rule_7cf88e5d32b3_19 (e) :
    evaluate check_7cf88e5d32b3_19 e = .opposed ↔ Violated check_7cf88e5d32b3_19 e :=
  conflict_iff _ _
example : tests check_7cf88e5d32b3_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十一条（节选）　地铁运营单位应当执行价格主管部门依法确定的票价，不得擅自调整。
义务与禁止
-/
def check_7cf88e5d32b3_31 : Branch := ⟨.db, "", "地铁运营单位", "执行价格主管部门依法确定的票价", "擅自调整"⟩
theorem rule_7cf88e5d32b3_31 (e) :
    evaluate check_7cf88e5d32b3_31 e = .opposed ↔ Violated check_7cf88e5d32b3_31 e :=
  conflict_iff _ _
example : tests check_7cf88e5d32b3_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设的，建设单位或者个人应当向区或者乡、镇人民政府提出申请，区或者乡、镇人民政府对建设单位或者个人的申请材料提出审查意见。
分句条件义务
-/
def check_3b41a35a9a30_20 : Branch := ⟨.d, "在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设的", "建设单位或者个人", "向区或者乡、镇人民政府提出申请，区或者乡、镇人民政府对建设单位或者个人的申请材料提出审查意见", ""⟩
theorem rule_3b41a35a9a30_20 (e) :
    evaluate check_3b41a35a9a30_20 e = .opposed ↔ Violated check_3b41a35a9a30_20 e :=
  conflict_iff _ _
example : tests check_3b41a35a9a30_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三十三条（节选）　城乡规划主管部门的工作人员依法履行监督检查职责时，被检查的单位或者个人应当如实提供情况和必要的资料，不得拒绝和阻挠。
条件下的义务与禁止
-/
def check_3b41a35a9a30_33 : Branch := ⟨.db, "城乡规划主管部门的工作人员依法履行监督检查职责时", "被检查的单位或者个人", "如实提供情况和必要的资料", "拒绝和阻挠"⟩
theorem rule_3b41a35a9a30_33 (e) :
    evaluate check_3b41a35a9a30_33 e = .opposed ↔ Violated check_3b41a35a9a30_33 e :=
  conflict_iff _ _
example : tests check_3b41a35a9a30_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第四十条（节选）　占用乡村公共设施用地、公益事业用地等情节严重的，应当予以拆除。
分句条件义务
-/
def check_3b41a35a9a30_40 : Branch := ⟨.d, "占用乡村公共设施用地、公益事业用地等情节严重的", "", "予以拆除", ""⟩
theorem rule_3b41a35a9a30_40 (e) :
    evaluate check_3b41a35a9a30_40 e = .opposed ↔ Violated check_3b41a35a9a30_40 e :=
  conflict_iff _ _
example : tests check_3b41a35a9a30_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十条（节选）　对水压要求超过城市公共供水管网水压标准的，应当配套建设二次供水设施。
分句条件义务
-/
def check_f2d8f4d6441a_10 : Branch := ⟨.d, "对水压要求超过城市公共供水管网水压标准的", "", "配套建设二次供水设施", ""⟩
theorem rule_f2d8f4d6441a_10 (e) :
    evaluate check_f2d8f4d6441a_10 e = .opposed ↔ Violated check_f2d8f4d6441a_10 e :=
  conflict_iff _ _
example : tests check_f2d8f4d6441a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第十二条（节选）　城市公共供水设施工程验收合格后，建设单位应当按照有关档案管理的规定，向城乡建设主管部门移交建设项目档案。
分句条件义务
-/
def check_f2d8f4d6441a_12 : Branch := ⟨.d, "城市公共供水设施工程验收合格后", "建设单位", "按照有关档案管理的规定，向城乡建设主管部门移交建设项目档案", ""⟩
theorem rule_f2d8f4d6441a_12 (e) :
    evaluate check_f2d8f4d6441a_12 e = .opposed ↔ Violated check_f2d8f4d6441a_12 e :=
  conflict_iff _ _
example : tests check_f2d8f4d6441a_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十四条（节选）　城市公共供水设施抢修时，有关单位和个人应当给予配合，不得无理阻挠、干扰抢修的进行。
条件下的义务与禁止
-/
def check_f2d8f4d6441a_24 : Branch := ⟨.db, "城市公共供水设施抢修时", "有关单位和个人", "给予配合", "无理阻挠、干扰抢修的进行"⟩
theorem rule_f2d8f4d6441a_24 (e) :
    evaluate check_f2d8f4d6441a_24 e = .opposed ↔ Violated check_f2d8f4d6441a_24 e :=
  conflict_iff _ _
example : tests check_f2d8f4d6441a_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第三十四条（节选）　计量误差超过规定标准的，城市公共供水单位应当更换水表，并承担检测费用；
条件下的两项义务
-/
def check_f2d8f4d6441a_34 : Branch := ⟨.dd, "计量误差超过规定标准的", "城市公共供水单位", "更换水表", "承担检测费用"⟩
theorem rule_f2d8f4d6441a_34 (e) :
    evaluate check_f2d8f4d6441a_34 e = .opposed ↔ Violated check_f2d8f4d6441a_34 e :=
  conflict_iff _ _
example : tests check_f2d8f4d6441a_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十七条（节选）　单行路符合条件的，应当允许公共汽车客运车辆双向通行。
分句条件义务
-/
def check_d2495461dbe2_17 : Branch := ⟨.d, "单行路符合条件的", "", "允许公共汽车客运车辆双向通行", ""⟩
theorem rule_d2495461dbe2_17 (e) :
    evaluate check_d2495461dbe2_17 e = .opposed ↔ Violated check_d2495461dbe2_17 e :=
  conflict_iff _ _
example : tests check_d2495461dbe2_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十三条（节选）　经营者运营服务状况达到经营协议要求的，市或者县（市）公共交通管理机构应当在经营权期限届满前三个月予以批准，并与经营者重新签订经营协议；
条件下的两项义务
-/
def check_d2495461dbe2_23 : Branch := ⟨.dd, "经营者运营服务状况达到经营协议要求的", "市或者县（市）公共交通管理机构", "在经营权期限届满前三个月予以批准", "与经营者重新签订经营协议"⟩
theorem rule_d2495461dbe2_23 (e) :
    evaluate check_d2495461dbe2_23 e = .opposed ↔ Violated check_d2495461dbe2_23 e :=
  conflict_iff _ _
example : tests check_d2495461dbe2_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十七条（节选）　城市地下空间建设项目建设单位或者个人在取得地下建设用地使用权后，应当依法办理建设工程规划许可证，并按照建设工程规划许可证的规定进行建设。
条件下的两项义务
-/
def check_bb6f50f8b131_17 : Branch := ⟨.dd, "城市地下空间建设项目建设单位或者个人在取得地下建设用地使用权后", "", "依法办理建设工程规划许可证", "按照建设工程规划许可证的规定进行建设"⟩
theorem rule_bb6f50f8b131_17 (e) :
    evaluate check_bb6f50f8b131_17 e = .opposed ↔ Violated check_bb6f50f8b131_17 e :=
  conflict_iff _ _
example : tests check_bb6f50f8b131_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第十一条（节选）　经批准改建的，应当符合城市容貌标准；
分句条件义务
-/
def check_2f130a0cf90e_11 : Branch := ⟨.d, "经批准改建的", "", "符合城市容貌标准", ""⟩
theorem rule_2f130a0cf90e_11 (e) :
    evaluate check_2f130a0cf90e_11 e = .opposed ↔ Violated check_2f130a0cf90e_11 e :=
  conflict_iff _ _
example : tests check_2f130a0cf90e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十四条（节选）　在公共场所、公共设施、建筑物、构筑物上设置标语、宣传品的，应当经市市容和环境卫生主管部门审批，并按照审批的范围、地点、数量、规格、内容和期限设置。
条件下的两项义务
-/
def check_2f130a0cf90e_24 : Branch := ⟨.dd, "在公共场所、公共设施、建筑物、构筑物上设置标语、宣传品的", "", "经市市容和环境卫生主管部门审批", "按照审批的范围、地点、数量、规格、内容和期限设置"⟩
theorem rule_2f130a0cf90e_24 (e) :
    evaluate check_2f130a0cf90e_24 e = .opposed ↔ Violated check_2f130a0cf90e_24 e :=
  conflict_iff _ _
example : tests check_2f130a0cf90e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十七条（节选）　确需变更的，应当征得市容和环境卫生主管部门的同意，并经规划主管部门批准。
条件下的两项义务
-/
def check_2f130a0cf90e_37 : Branch := ⟨.dd, "确需变更的", "", "征得市容和环境卫生主管部门的同意", "经规划主管部门批准"⟩
theorem rule_2f130a0cf90e_37 (e) :
    evaluate check_2f130a0cf90e_37 e = .opposed ↔ Violated check_2f130a0cf90e_37 e :=
  conflict_iff _ _
example : tests check_2f130a0cf90e_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十四条（节选）　发现城建档案破损或者变质的，应当及时组织抢救和修复。
分句条件义务
-/
def check_0567c9cbefc0_24 : Branch := ⟨.d, "发现城建档案破损或者变质的", "", "及时组织抢救和修复", ""⟩
theorem rule_0567c9cbefc0_24 (e) :
    evaluate check_0567c9cbefc0_24 e = .opposed ↔ Violated check_0567c9cbefc0_24 e :=
  conflict_iff _ _
example : tests check_0567c9cbefc0_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十三条（节选）　市规划和国土主管部门在开展建设项目的规划审批时，应当对新建、改建、扩建的大型建设项目进行交通影响评价，防止出现新的交通拥堵节点和停车矛盾。
分句条件义务
-/
def check_2429ea763ce3_13 : Branch := ⟨.d, "市规划和国土主管部门在开展建设项目的规划审批时", "", "对新建、改建、扩建的大型建设项目进行交通影响评价，防止出现新的交通拥堵节点和停车矛盾", ""⟩
theorem rule_2429ea763ce3_13 (e) :
    evaluate check_2429ea763ce3_13 e = .opposed ↔ Violated check_2429ea763ce3_13 e :=
  conflict_iff _ _
example : tests check_2429ea763ce3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十七条（节选）　建设养护期满后，建设单位应当与负有绿地保护和管理责任的单位或者个人（以下简称绿地保护管理单位或者个人）签订养护管理责任移交协议书。
分句条件义务
-/
def check_a1efe5e31b9a_27 : Branch := ⟨.d, "建设养护期满后", "建设单位", "与负有绿地保护和管理责任的单位或者个人（以下简称绿地保护管理单位或者个人）签订养护管理责任移交协议书", ""⟩
theorem rule_a1efe5e31b9a_27 (e) :
    evaluate check_a1efe5e31b9a_27 e = .opposed ↔ Violated check_a1efe5e31b9a_27 e :=
  conflict_iff _ _
example : tests check_a1efe5e31b9a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十五条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_a1efe5e31b9a_45 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_a1efe5e31b9a_45 (e) :
    evaluate check_a1efe5e31b9a_45 e = .opposed ↔ Violated check_a1efe5e31b9a_45 e :=
  conflict_iff _ _
example : tests check_a1efe5e31b9a_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十八条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_a1efe5e31b9a_48 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_a1efe5e31b9a_48 (e) :
    evaluate check_a1efe5e31b9a_48 e = .opposed ↔ Violated check_a1efe5e31b9a_48 e :=
  conflict_iff _ _
example : tests check_a1efe5e31b9a_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第十八条（节选）　已经编制完成的涉及空间的规划与战略规划或者一张蓝图不一致的，有关主管部门应当及时按照战略规划或者一张蓝图进行修改；
分句条件义务
-/
def check_0126f2501054_18 : Branch := ⟨.d, "已经编制完成的涉及空间的规划与战略规划或者一张蓝图不一致的", "有关主管部门", "及时按照战略规划或者一张蓝图进行修改", ""⟩
theorem rule_0126f2501054_18 (e) :
    evaluate check_0126f2501054_18 e = .opposed ↔ Violated check_0126f2501054_18 e :=
  conflict_iff _ _
example : tests check_0126f2501054_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第十四条（节选）　纳入排污许可管理未取得排污许可证的，不得排放大气污染物。
分句条件禁止
-/
def check_98dd6e7f29af_14 : Branch := ⟨.b, "纳入排污许可管理未取得排污许可证的", "", "排放大气污染物", ""⟩
theorem rule_98dd6e7f29af_14 (e) :
    evaluate check_98dd6e7f29af_14 e = .opposed ↔ Violated check_98dd6e7f29af_14 e :=
  conflict_iff _ _
example : tests check_98dd6e7f29af_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十五条（节选）　行道树栽植后，应当当天完成余土及其他物料清运；
分句条件义务
-/
def check_98dd6e7f29af_35 : Branch := ⟨.d, "行道树栽植后", "", "当天完成余土及其他物料清运", ""⟩
theorem rule_98dd6e7f29af_35 (e) :
    evaluate check_98dd6e7f29af_35 e = .opposed ↔ Violated check_98dd6e7f29af_35 e :=
  conflict_iff _ _
example : tests check_98dd6e7f29af_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第三十七条（节选）　超过三个月的，应当进行临时绿化或者透水铺装。
分句条件义务
-/
def check_98dd6e7f29af_37 : Branch := ⟨.d, "超过三个月的", "", "进行临时绿化或者透水铺装", ""⟩
theorem rule_98dd6e7f29af_37 (e) :
    evaluate check_98dd6e7f29af_37 e = .opposed ↔ Violated check_98dd6e7f29af_37 e :=
  conflict_iff _ _
example : tests check_98dd6e7f29af_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第四十四条（节选）　预警情形消失后，应当在主流媒体发出解除预警信息。
分句条件义务
-/
def check_98dd6e7f29af_44 : Branch := ⟨.d, "预警情形消失后", "", "在主流媒体发出解除预警信息", ""⟩
theorem rule_98dd6e7f29af_44 (e) :
    evaluate check_98dd6e7f29af_44 e = .opposed ↔ Violated check_98dd6e7f29af_44 e :=
  conflict_iff _ _
example : tests check_98dd6e7f29af_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十条（节选）　任何单位和个人不得擅自改变依据有关规划配套建设的幼儿园设施的使用性质，不得侵占、破坏幼儿园设施。
两项禁止
-/
def check_7cc8d1f1f843_10 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变依据有关规划配套建设的幼儿园设施的使用性质", "侵占、破坏幼儿园设施"⟩
theorem rule_7cc8d1f1f843_10 (e) :
    evaluate check_7cc8d1f1f843_10 e = .opposed ↔ Violated check_7cc8d1f1f843_10 e :=
  conflict_iff _ _
example : tests check_7cc8d1f1f843_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十五条（节选）　不具备安全生产条件的，不得从事生产经营活动。
分句条件禁止
-/
def check_0d54bd2d8dd6_15 : Branch := ⟨.b, "不具备安全生产条件的", "", "从事生产经营活动", ""⟩
theorem rule_0d54bd2d8dd6_15 (e) :
    evaluate check_0d54bd2d8dd6_15 e = .opposed ↔ Violated check_0d54bd2d8dd6_15 e :=
  conflict_iff _ _
example : tests check_0d54bd2d8dd6_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第二十条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_0d54bd2d8dd6_20 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_0d54bd2d8dd6_20 (e) :
    evaluate check_0d54bd2d8dd6_20 e = .opposed ↔ Violated check_0d54bd2d8dd6_20 e :=
  conflict_iff _ _
example : tests check_0d54bd2d8dd6_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第二十三条（节选）　生产经营单位将生产经营项目、场所发包或者出租给其他单位的，应当对承包单位、承租单位的安全生产条件或者相应的资质进行审查；
分句条件义务
-/
def check_0d54bd2d8dd6_23 : Branch := ⟨.d, "生产经营单位将生产经营项目、场所发包或者出租给其他单位的", "", "对承包单位、承租单位的安全生产条件或者相应的资质进行审查", ""⟩
theorem rule_0d54bd2d8dd6_23 (e) :
    evaluate check_0d54bd2d8dd6_23 e = .opposed ↔ Violated check_0d54bd2d8dd6_23 e :=
  conflict_iff _ _
example : tests check_0d54bd2d8dd6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十六条（节选）　没有规定的，应当对已有建筑物、构筑物采取保障安全的措施或者依法拆除。
分句条件义务
-/
def check_0d54bd2d8dd6_36 : Branch := ⟨.d, "没有规定的", "", "对已有建筑物、构筑物采取保障安全的措施或者依法拆除", ""⟩
theorem rule_0d54bd2d8dd6_36 (e) :
    evaluate check_0d54bd2d8dd6_36 e = .opposed ↔ Violated check_0d54bd2d8dd6_36 e :=
  conflict_iff _ _
example : tests check_0d54bd2d8dd6_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十七条（节选）　承担安全评价、认证、检测、检验职责的机构应当建立并实施服务公开和报告公开制度，不得租借资质、挂靠、出具虚假报告。
义务与禁止
-/
def check_0d54bd2d8dd6_37 : Branch := ⟨.db, "", "承担安全评价、认证、检测、检验职责的机构", "建立并实施服务公开和报告公开制度", "租借资质、挂靠、出具虚假报告"⟩
theorem rule_0d54bd2d8dd6_37 (e) :
    evaluate check_0d54bd2d8dd6_37 e = .opposed ↔ Violated check_0d54bd2d8dd6_37 e :=
  conflict_iff _ _
example : tests check_0d54bd2d8dd6_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第十七条（节选）　预拌混凝土及其制品生产单位应当按照要求向使用单位提供预拌产品出厂合格证，不得向使用单位提供非现场取样的混凝土试块等检测材料。
义务与禁止
-/
def check_62c7126ac2c4_17 : Branch := ⟨.db, "", "预拌混凝土及其制品生产单位", "按照要求向使用单位提供预拌产品出厂合格证", "向使用单位提供非现场取样的混凝土试块等检测材料"⟩
theorem rule_62c7126ac2c4_17 (e) :
    evaluate check_62c7126ac2c4_17 e = .opposed ↔ Violated check_62c7126ac2c4_17 e :=
  conflict_iff _ _
example : tests check_62c7126ac2c4_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二十二条（节选）　市政工程在保修范围和保修期限内发生质量问题的，施工单位应当履行保修义务，并对造成的损失承担赔偿责任。
条件下的两项义务
-/
def check_62c7126ac2c4_22 : Branch := ⟨.dd, "市政工程在保修范围和保修期限内发生质量问题的", "施工单位", "履行保修义务", "对造成的损失承担赔偿责任"⟩
theorem rule_62c7126ac2c4_22 (e) :
    evaluate check_62c7126ac2c4_22 e = .opposed ↔ Violated check_62c7126ac2c4_22 e :=
  conflict_iff _ _
example : tests check_62c7126ac2c4_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第七条（节选）　法律、法规规定建筑工程中介服务机构实行资质许可制度的，建筑工程中介服务机构应当依法取得相应的资质证书，并在资质许可的业务范围内从事中介服务活动。
条件下的两项义务
-/
def check_8c80b917b285_7 : Branch := ⟨.dd, "法律、法规规定建筑工程中介服务机构实行资质许可制度的", "建筑工程中介服务机构", "依法取得相应的资质证书", "在资质许可的业务范围内从事中介服务活动"⟩
theorem rule_8c80b917b285_7 (e) :
    evaluate check_8c80b917b285_7 e = .opposed ↔ Violated check_8c80b917b285_7 e :=
  conflict_iff _ _
example : tests check_8c80b917b285_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十四条（节选）　建筑工程中介服务机构及其从业人员不得提供或者协助他人提供虚假材料、信息和数据，不得出具虚假结论、证明、报告或者其他文件。
两项禁止
-/
def check_8c80b917b285_24 : Branch := ⟨.bb, "", "建筑工程中介服务机构及其从业人员", "提供或者协助他人提供虚假材料、信息和数据", "出具虚假结论、证明、报告或者其他文件"⟩
theorem rule_8c80b917b285_24 (e) :
    evaluate check_8c80b917b285_24 e = .opposed ↔ Violated check_8c80b917b285_24 e :=
  conflict_iff _ _
example : tests check_8c80b917b285_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十五条（节选）　项目管理单位不得在受委托建筑工程项目中承担施工、设备材料供应等工作，不得与以上单位有隶属关系或者其他利害关系。
两项禁止
-/
def check_8c80b917b285_25 : Branch := ⟨.bb, "", "项目管理单位", "在受委托建筑工程项目中承担施工、设备材料供应等工作", "与以上单位有隶属关系或者其他利害关系"⟩
theorem rule_8c80b917b285_25 (e) :
    evaluate check_8c80b917b285_25 e = .opposed ↔ Violated check_8c80b917b285_25 e :=
  conflict_iff _ _
example : tests check_8c80b917b285_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十五条（节选）　对建筑市场主体作出重大行政处罚决定的，应当按照有关规定在十五日内向本级人民政府司法行政部门备案。
分句条件义务
-/
def check_8c80b917b285_35 : Branch := ⟨.d, "对建筑市场主体作出重大行政处罚决定的", "", "按照有关规定在十五日内向本级人民政府司法行政部门备案", ""⟩
theorem rule_8c80b917b285_35 (e) :
    evaluate check_8c80b917b285_35 e = .opposed ↔ Violated check_8c80b917b285_35 e :=
  conflict_iff _ _
example : tests check_8c80b917b285_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第十六条（节选）　未经志愿者本人同意，不得公开或者泄露其有关信息。
分句条件禁止
-/
def check_f4a13763b3db_16 : Branch := ⟨.b, "未经志愿者本人同意", "", "公开或者泄露其有关信息", ""⟩
theorem rule_f4a13763b3db_16 (e) :
    evaluate check_f4a13763b3db_16 e = .opposed ↔ Violated check_f4a13763b3db_16 e :=
  conflict_iff _ _
example : tests check_f4a13763b3db_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十二条（节选）　未经志愿者本人同意，不得公开或者泄露其有关信息。
分句条件禁止
-/
def check_f4a13763b3db_22 : Branch := ⟨.b, "未经志愿者本人同意", "", "公开或者泄露其有关信息", ""⟩
theorem rule_f4a13763b3db_22 (e) :
    evaluate check_f4a13763b3db_22 e = .opposed ↔ Violated check_f4a13763b3db_22 e :=
  conflict_iff _ _
example : tests check_f4a13763b3db_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二十三条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务名义进行营利性活动。
两项禁止
-/
def check_f4a13763b3db_23 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者、志愿服务组织提供服务", "以志愿服务名义进行营利性活动"⟩
theorem rule_f4a13763b3db_23 (e) :
    evaluate check_f4a13763b3db_23 e = .opposed ↔ Violated check_f4a13763b3db_23 e :=
  conflict_iff _ _
example : tests check_f4a13763b3db_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十二条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_2b3a1814a6e5_12 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_2b3a1814a6e5_12 (e) :
    evaluate check_2b3a1814a6e5_12 e = .opposed ↔ Violated check_2b3a1814a6e5_12 e :=
  conflict_iff _ _
example : tests check_2b3a1814a6e5_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三十三条（节选）　政务部门发生重大政务数据资源安全事故时，应当立即启动应急预案，并按照规定向有关主管部门报告。
条件下的两项义务
-/
def check_b0fc2a046ba2_33 : Branch := ⟨.dd, "政务部门发生重大政务数据资源安全事故时", "", "立即启动应急预案", "按照规定向有关主管部门报告"⟩
theorem rule_b0fc2a046ba2_33 (e) :
    evaluate check_b0fc2a046ba2_33 e = .opposed ↔ Violated check_b0fc2a046ba2_33 e :=
  conflict_iff _ _
example : tests check_b0fc2a046ba2_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第二十三条（节选）　发现火情、林业有害生物的，应当及时处理并向区、县（市）自然资源主管部门和有关部门报告。
分句条件义务
-/
def check_ea5a2d1917e1_23 : Branch := ⟨.d, "发现火情、林业有害生物的", "", "及时处理并向区、县（市）自然资源主管部门和有关部门报告", ""⟩
theorem rule_ea5a2d1917e1_23 (e) :
    evaluate check_ea5a2d1917e1_23 e = .opposed ↔ Violated check_ea5a2d1917e1_23 e :=
  conflict_iff _ _
example : tests check_ea5a2d1917e1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第八条（节选）　建设单位在办理建设工程规划许可证前，应当向市供热管理机构提出用热申请，市供热管理机构根据供热专项规划确定供热方案。
分句条件义务
-/
def check_8bc4ec1029c8_8 : Branch := ⟨.d, "建设单位在办理建设工程规划许可证前", "", "向市供热管理机构提出用热申请，市供热管理机构根据供热专项规划确定供热方案", ""⟩
theorem rule_8bc4ec1029c8_8 (e) :
    evaluate check_8bc4ec1029c8_8 e = .opposed ↔ Violated check_8bc4ec1029c8_8 e :=
  conflict_iff _ _
example : tests check_8bc4ec1029c8_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十八条（节选）　供热单位工作人员在抢修过程中因故意或者重大过失造成用热户财产损失的，供热单位应当承担相应赔偿责任；
分句条件义务
-/
def check_8bc4ec1029c8_18 : Branch := ⟨.d, "供热单位工作人员在抢修过程中因故意或者重大过失造成用热户财产损失的", "供热单位", "承担相应赔偿责任", ""⟩
theorem rule_8bc4ec1029c8_18 (e) :
    evaluate check_8bc4ec1029c8_18 e = .opposed ↔ Violated check_8bc4ec1029c8_18 e :=
  conflict_iff _ _
example : tests check_8bc4ec1029c8_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十三条（节选）　对供热单位的供热设施实施应急接管的，应当听取被接管单位的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_8bc4ec1029c8_33 : Branch := ⟨.dd, "对供热单位的供热设施实施应急接管的", "", "听取被接管单位的陈述申辩", "在供热范围内公告"⟩
theorem rule_8bc4ec1029c8_33 (e) :
    evaluate check_8bc4ec1029c8_33 e = .opposed ↔ Violated check_8bc4ec1029c8_33 e :=
  conflict_iff _ _
example : tests check_8bc4ec1029c8_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十六条（节选）　已建成的，应当限期拆除或者关闭。
分句条件义务
-/
def check_f52b376657da_46 : Branch := ⟨.d, "已建成的", "", "限期拆除或者关闭", ""⟩
theorem rule_f52b376657da_46 (e) :
    evaluate check_f52b376657da_46 e = .opposed ↔ Violated check_f52b376657da_46 e :=
  conflict_iff _ _
example : tests check_f52b376657da_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第二十一条（节选）　车用燃气经营者应当建立车用燃气充气前后检查、记录制度，不得对不符合安全技术规范要求的气瓶进行充气。
义务与禁止
-/
def check_0c4013472330_21 : Branch := ⟨.db, "", "车用燃气经营者", "建立车用燃气充气前后检查、记录制度", "对不符合安全技术规范要求的气瓶进行充气"⟩
theorem rule_0c4013472330_21 (e) :
    evaluate check_0c4013472330_21 e = .opposed ↔ Violated check_0c4013472330_21 e :=
  conflict_iff _ _
example : tests check_0c4013472330_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三十四条（节选）　工程施工作业损坏地下燃气管线及其他燃气设施的，施工单位应当立即通知燃气经营者，并及时采取应急保护措施。
条件下的两项义务
-/
def check_0c4013472330_34 : Branch := ⟨.dd, "工程施工作业损坏地下燃气管线及其他燃气设施的", "施工单位", "立即通知燃气经营者", "及时采取应急保护措施"⟩
theorem rule_0c4013472330_34 (e) :
    evaluate check_0c4013472330_34 e = .opposed ↔ Violated check_0c4013472330_34 e :=
  conflict_iff _ _
example : tests check_0c4013472330_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第十一条（节选）　建设单位将未达到交付条件的新建物业交付给买受人的，应当承担相应的责任，并承担前期物业服务费用。
条件下的两项义务
-/
def check_81d0ef21968e_11 : Branch := ⟨.dd, "建设单位将未达到交付条件的新建物业交付给买受人的", "", "承担相应的责任", "承担前期物业服务费用"⟩
theorem rule_81d0ef21968e_11 (e) :
    evaluate check_81d0ef21968e_11 e = .opposed ↔ Violated check_81d0ef21968e_11 e :=
  conflict_iff _ _
example : tests check_81d0ef21968e_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第二十六条（节选）　业主委员会在规定时间内不组织换届选举的，物业所在地的街道办事处、乡镇人民政府应当责令其限期组织换届选举；
分句条件义务
-/
def check_81d0ef21968e_26 : Branch := ⟨.d, "业主委员会在规定时间内不组织换届选举的", "物业所在地的街道办事处、乡镇人民政府", "责令其限期组织换届选举", ""⟩
theorem rule_81d0ef21968e_26 (e) :
    evaluate check_81d0ef21968e_26 e = .opposed ↔ Violated check_81d0ef21968e_26 e :=
  conflict_iff _ _
example : tests check_81d0ef21968e_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第二十二条（节选）　医疗机构应当科学、合理制定临床用血计划，不得浪费和滥用血液。
义务与禁止
-/
def check_ba83d0091929_22 : Branch := ⟨.db, "", "医疗机构", "科学、合理制定临床用血计划", "浪费和滥用血液"⟩
theorem rule_ba83d0091929_22 (e) :
    evaluate check_ba83d0091929_22 e = .opposed ↔ Violated check_ba83d0091929_22 e :=
  conflict_iff _ _
example : tests check_ba83d0091929_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第十五条（节选）　电梯经营单位销售电梯时，应当验明电梯的设计文件、产品质量合格证明、安装及使用维修说明、主要部件型式试验报告等文件，并建立检查验收和销售记录制度。
条件下的两项义务
-/
def check_14b30ad9922a_15 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "验明电梯的设计文件、产品质量合格证明、安装及使用维修说明、主要部件型式试验报告等文件", "建立检查验收和销售记录制度"⟩
theorem rule_14b30ad9922a_15 (e) :
    evaluate check_14b30ad9922a_15 e = .opposed ↔ Violated check_14b30ad9922a_15 e :=
  conflict_iff _ _
example : tests check_14b30ad9922a_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第二十二条（节选）　相关信息发生变更的，应当及时重新录入，并对信息的真实性、完整性负责。
条件下的两项义务
-/
def check_14b30ad9922a_22 : Branch := ⟨.dd, "相关信息发生变更的", "", "及时重新录入", "对信息的真实性、完整性负责"⟩
theorem rule_14b30ad9922a_22 (e) :
    evaluate check_14b30ad9922a_22 e = .opposed ↔ Violated check_14b30ad9922a_22 e :=
  conflict_iff _ _
example : tests check_14b30ad9922a_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十二条（节选）　紧急情况下需要采取紧急处置措施的，应当随后补发书面通知。
分句条件义务
-/
def check_14b30ad9922a_32 : Branch := ⟨.d, "紧急情况下需要采取紧急处置措施的", "", "随后补发书面通知", ""⟩
theorem rule_14b30ad9922a_32 (e) :
    evaluate check_14b30ad9922a_32 e = .opposed ↔ Violated check_14b30ad9922a_32 e :=
  conflict_iff _ _
example : tests check_14b30ad9922a_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第四十条（节选）　当同一单元楼内的部分电梯停止使用时，住宅电梯使用单位应当对在用电梯加强安全管理；
分句条件义务
-/
def check_14b30ad9922a_40 : Branch := ⟨.d, "当同一单元楼内的部分电梯停止使用时", "住宅电梯使用单位", "对在用电梯加强安全管理", ""⟩
theorem rule_14b30ad9922a_40 (e) :
    evaluate check_14b30ad9922a_40 e = .opposed ↔ Violated check_14b30ad9922a_40 e :=
  conflict_iff _ _
example : tests check_14b30ad9922a_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第八条（节选）　未提供预评价报告或者预评价报告未经市或者区、县（市）安全生产监督管理部门审核同意的，有关部门不得批准该建设项目。
分句条件禁止
-/
def check_2510e7210ace_8 : Branch := ⟨.b, "未提供预评价报告或者预评价报告未经市或者区、县（市）安全生产监督管理部门审核同意的", "有关部门", "批准该建设项目", ""⟩
theorem rule_2510e7210ace_8 (e) :
    evaluate check_2510e7210ace_8 e = .opposed ↔ Violated check_2510e7210ace_8 e :=
  conflict_iff _ _
example : tests check_2510e7210ace_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十五条（节选）　用人单位发生分立、合并、解散、破产等情形的，应当对从事接触职业病危害的作业的劳动者进行健康检查，并按照规定妥善安置职业病病人。
条件下的两项义务
-/
def check_2510e7210ace_25 : Branch := ⟨.dd, "用人单位发生分立、合并、解散、破产等情形的", "", "对从事接触职业病危害的作业的劳动者进行健康检查", "按照规定妥善安置职业病病人"⟩
theorem rule_2510e7210ace_25 (e) :
    evaluate check_2510e7210ace_25 e = .opposed ↔ Violated check_2510e7210ace_25 e :=
  conflict_iff _ _
example : tests check_2510e7210ace_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第二十六条（节选）　用人单位不得安排未经上岗前职业健康检查的劳动者从事接触职业病危害的作业，不得安排患有职业禁忌症的劳动者从事其所禁忌的作业；
两项禁止
-/
def check_2510e7210ace_26 : Branch := ⟨.bb, "", "用人单位", "安排未经上岗前职业健康检查的劳动者从事接触职业病危害的作业", "安排患有职业禁忌症的劳动者从事其所禁忌的作业"⟩
theorem rule_2510e7210ace_26 (e) :
    evaluate check_2510e7210ace_26 e = .opposed ↔ Violated check_2510e7210ace_26 e :=
  conflict_iff _ _
example : tests check_2510e7210ace_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第九条（节选）　任何组织和个人不得侵占、毁坏或者擅自移动雷电监测和预警设施，不得危害雷电监测的探测环境。
两项禁止
-/
def check_1a042d6476bf_9 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、毁坏或者擅自移动雷电监测和预警设施", "危害雷电监测的探测环境"⟩
theorem rule_1a042d6476bf_9 (e) :
    evaluate check_1a042d6476bf_9 e = .opposed ↔ Violated check_1a042d6476bf_9 e :=
  conflict_iff _ _
example : tests check_1a042d6476bf_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十三条（节选）　对防雷装置检测不合格的，气象主管机构应当责令其限期改正，并对整改情况进行监督检查。
条件下的两项义务
-/
def check_1a042d6476bf_23 : Branch := ⟨.dd, "对防雷装置检测不合格的", "气象主管机构", "责令其限期改正", "对整改情况进行监督检查"⟩
theorem rule_1a042d6476bf_23 (e) :
    evaluate check_1a042d6476bf_23 e = .opposed ↔ Violated check_1a042d6476bf_23 e :=
  conflict_iff _ _
example : tests check_1a042d6476bf_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第十九条（节选）　集体协商期间，职工与用人单位应当维护本单位正常的生产、工作秩序，不得采取任何影响生产、工作秩序或者社会稳定的行为。
条件下的义务与禁止
-/
def check_eb56fef7b0da_19 : Branch := ⟨.db, "集体协商期间", "职工与用人单位", "维护本单位正常的生产、工作秩序", "采取任何影响生产、工作秩序或者社会稳定的行为"⟩
theorem rule_eb56fef7b0da_19 (e) :
    evaluate check_eb56fef7b0da_19 e = .opposed ↔ Violated check_eb56fef7b0da_19 e :=
  conflict_iff _ _
example : tests check_eb56fef7b0da_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
