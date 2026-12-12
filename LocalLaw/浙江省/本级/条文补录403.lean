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

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第二十条（节选）　住院精神障碍患者经治疗达到出院标准的，应当及时办理出院手续。
条件义务
-/
def check_66259d4643ca_20 : Clause := .duty "住院精神障碍患者经治疗达到出院标准的" "" "及时办理出院手续"
theorem rule_66259d4643ca_20 (f : Key → Fact) :
    evaluate check_66259d4643ca_20 f = .opposed ↔ Opposed check_66259d4643ca_20 f :=
  opposed_iff _ _
example : probes check_66259d4643ca_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十条（节选）　新建、改建、扩建不可移动红色资源涉及重大革命历史题材等纪念设施的，应当按照国家有关规定履行报批手续。
条件义务
-/
def check_a0a93f3d2fce_20 : Clause := .duty "新建、改建、扩建不可移动红色资源涉及重大革命历史题材等纪念设施的" "" "按照国家有关规定履行报批手续"
theorem rule_a0a93f3d2fce_20 (f : Key → Fact) :
    evaluate check_a0a93f3d2fce_20 f = .opposed ↔ Opposed check_a0a93f3d2fce_20 f :=
  opposed_iff _ _
example : probes check_a0a93f3d2fce_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十六条（节选）　未经建筑能效测评或者测评结果不合格的，不得通过竣工验收。
条件禁止
-/
def check_1084ab218d70_16 : Clause := .ban "未经建筑能效测评或者测评结果不合格的" "" "通过竣工验收"
theorem rule_1084ab218d70_16 (f : Key → Fact) :
    evaluate check_1084ab218d70_16 f = .opposed ↔ Opposed check_1084ab218d70_16 f :=
  opposed_iff _ _
example : probes check_1084ab218d70_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十七条（节选）　民用建筑按照绿色建筑强制性标准进行设计、施工并通过竣工验收的，县级以上人民政府城乡建设主管部门应当及时公布其绿色建筑等级。
条件义务
-/
def check_1084ab218d70_17 : Clause := .duty "民用建筑按照绿色建筑强制性标准进行设计、施工并通过竣工验收的" "县级以上人民政府城乡建设主管部门" "及时公布其绿色建筑等级"
theorem rule_1084ab218d70_17 (f : Key → Fact) :
    evaluate check_1084ab218d70_17 f = .opposed ↔ Opposed check_1084ab218d70_17 f :=
  opposed_iff _ _
example : probes check_1084ab218d70_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十五条（节选）　因航道建设和养护损坏上述设施的，建设单位应当修复或者给予补偿。
条件义务
-/
def check_ca370df2a79b_15 : Clause := .duty "因航道建设和养护损坏上述设施的" "建设单位" "修复或者给予补偿"
theorem rule_ca370df2a79b_15 (f : Key → Fact) :
    evaluate check_ca370df2a79b_15 f = .opposed ↔ Opposed check_ca370df2a79b_15 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十八条（节选）　通航建筑物向过往船舶、排筏收取过闸费的，应当报经省发展改革部门会同省交通运输主管部门核定收费标准。
条件义务
-/
def check_ca370df2a79b_18 : Clause := .duty "通航建筑物向过往船舶、排筏收取过闸费的" "" "报经省发展改革部门会同省交通运输主管部门核定收费标准"
theorem rule_ca370df2a79b_18 (f : Key → Fact) :
    evaluate check_ca370df2a79b_18 f = .opposed ↔ Opposed check_ca370df2a79b_18 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十六条（节选）　在航道或者规划将要通航的河流上修建拦航道闸坝的，应当按照航道规划等级和船舶通过能力的要求与主体工程同时建设通航建筑物。
条件义务
-/
def check_ca370df2a79b_26 : Clause := .duty "在航道或者规划将要通航的河流上修建拦航道闸坝的" "" "按照航道规划等级和船舶通过能力的要求与主体工程同时建设通航建筑物"
theorem rule_ca370df2a79b_26 (f : Key → Fact) :
    evaluate check_ca370df2a79b_26 f = .opposed ↔ Opposed check_ca370df2a79b_26 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十七条（节选）　跨内河限制性航道修建桥梁、渡槽、缆线、管道等建筑物的，应当一跨过河。
条件义务
-/
def check_ca370df2a79b_27 : Clause := .duty "跨内河限制性航道修建桥梁、渡槽、缆线、管道等建筑物的" "" "一跨过河"
theorem rule_ca370df2a79b_27 (f : Key → Fact) :
    evaluate check_ca370df2a79b_27 f = .opposed ↔ Opposed check_ca370df2a79b_27 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十二条（节选）　修建闸坝、桥梁、渡槽、管道等拦、跨航道建筑物的，建设单位应当通知航道主管部门参与施工放样和竣工验收。
条件义务
-/
def check_ca370df2a79b_32 : Clause := .duty "修建闸坝、桥梁、渡槽、管道等拦、跨航道建筑物的" "建设单位" "通知航道主管部门参与施工放样和竣工验收"
theorem rule_ca370df2a79b_32 (f : Key → Fact) :
    evaluate check_ca370df2a79b_32 f = .opposed ↔ Opposed check_ca370df2a79b_32 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十四条（节选）　在通航河段及其上游控制或者引走水源的，水工程管理单位应当保证航道设计等级所需要的水位。
条件义务
-/
def check_ca370df2a79b_34 : Clause := .duty "在通航河段及其上游控制或者引走水源的" "水工程管理单位" "保证航道设计等级所需要的水位"
theorem rule_ca370df2a79b_34 (f : Key → Fact) :
    evaluate check_ca370df2a79b_34 f = .opposed ↔ Opposed check_ca370df2a79b_34 f :=
  opposed_iff _ _
example : probes check_ca370df2a79b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十条（节选）　经试养不适应的，不得推广。
条件禁止
-/
def check_ea62e8493e30_10 : Clause := .ban "经试养不适应的" "" "推广"
theorem rule_ea62e8493e30_10 (f : Key → Fact) :
    evaluate check_ea62e8493e30_10 f = .opposed ↔ Opposed check_ea62e8493e30_10 f :=
  opposed_iff _ _
example : probes check_ea62e8493e30_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第十九条（节选）　蚕种生产者、经营者应当建立蚕种生产、经营档案，并至少保存二年。
并列义务
-/
def check_ea62e8493e30_19 : Clause := .both "蚕种生产者、经营者" "建立蚕种生产、经营档案" "至少保存二年"
theorem rule_ea62e8493e30_19 (f : Key → Fact) :
    evaluate check_ea62e8493e30_19 f = .opposed ↔ Opposed check_ea62e8493e30_19 f :=
  opposed_iff _ _
example : probes check_ea62e8493e30_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十七条（节选）　国家机关、社会团体、企业事业单位职工因见义勇为而误工的，用人单位应当按照规定发给其工资、奖金以及其他福利待遇。
条件义务
-/
def check_a218555e218d_17 : Clause := .duty "国家机关、社会团体、企业事业单位职工因见义勇为而误工的" "用人单位" "按照规定发给其工资、奖金以及其他福利待遇"
theorem rule_a218555e218d_17 (f : Key → Fact) :
    evaluate check_a218555e218d_17 f = .opposed ↔ Opposed check_a218555e218d_17 f :=
  opposed_iff _ _
example : probes check_a218555e218d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第十条（节选）　制造列入国家实施强制管理的计量器具目录的计量器具新产品的，应当按照国家规定取得计量器具型式批准证书。
条件义务
-/
def check_1bc26374fed5_10 : Clause := .duty "制造列入国家实施强制管理的计量器具目录的计量器具新产品的" "" "按照国家规定取得计量器具型式批准证书"
theorem rule_1bc26374fed5_10 (f : Key → Fact) :
    evaluate check_1bc26374fed5_10 f = .opposed ↔ Opposed check_1bc26374fed5_10 f :=
  opposed_iff _ _
example : probes check_1bc26374fed5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十二条（节选）　自然资源主管部门应当将违法建筑不能实施拆除的认定向社会公示，并报本级人民政府决定。
并列义务
-/
def check_da4b94333363_12 : Clause := .both "自然资源主管部门" "将违法建筑不能实施拆除的认定向社会公示" "报本级人民政府决定"
theorem rule_da4b94333363_12 (f : Key → Fact) :
    evaluate check_da4b94333363_12 f = .opposed ↔ Opposed check_da4b94333363_12 f :=
  opposed_iff _ _
example : probes check_da4b94333363_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第二十条（节选）　巡游出租车营运权期限届满需要继续从事经营的，应当在期限届满三十日前向原许可机关提出申请。
条件义务
-/
def check_d5b278273081_20 : Clause := .duty "巡游出租车营运权期限届满需要继续从事经营的" "" "在期限届满三十日前向原许可机关提出申请"
theorem rule_d5b278273081_20 (f : Key → Fact) :
    evaluate check_d5b278273081_20 f = .opposed ↔ Opposed check_d5b278273081_20 f :=
  opposed_iff _ _
example : probes check_d5b278273081_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十四条（节选）　公共汽车客运和农村班车客运收入低于营运成本的，县级以上人民政府应当给予补贴。
条件义务
-/
def check_d5b278273081_34 : Clause := .duty "公共汽车客运和农村班车客运收入低于营运成本的" "县级以上人民政府" "给予补贴"
theorem rule_d5b278273081_34 (f : Key → Fact) :
    evaluate check_d5b278273081_34 f = .opposed ↔ Opposed check_d5b278273081_34 f :=
  opposed_iff _ _
example : probes check_d5b278273081_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第四条（节选）　省环境保护部门应当会同绍兴市人民政府和杭州市萧山区人民政府制定鉴湖水域保护总体规划，并监督实施。
并列义务
-/
def check_d16b582efcd8_4 : Clause := .both "省环境保护部门" "会同绍兴市人民政府和杭州市萧山区人民政府制定鉴湖水域保护总体规划" "监督实施"
theorem rule_d16b582efcd8_4 (f : Key → Fact) :
    evaluate check_d16b582efcd8_4 f = .opposed ↔ Opposed check_d16b582efcd8_4 f :=
  opposed_iff _ _
example : probes check_d16b582efcd8_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十五条（节选）　经批准使用钱塘江河道水域进行建设的，应当按照规定采取功能补救措施或者建设等效替代水域工程。
条件义务
-/
def check_8361e885f9b8_15 : Clause := .duty "经批准使用钱塘江河道水域进行建设的" "" "按照规定采取功能补救措施或者建设等效替代水域工程"
theorem rule_8361e885f9b8_15 (f : Key → Fact) :
    evaluate check_8361e885f9b8_15 f = .opposed ↔ Opposed check_8361e885f9b8_15 f :=
  opposed_iff _ _
example : probes check_8361e885f9b8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十八条（节选）　在电气化铁路线路导线两侧升放无人机的，应当遵守国家和省有关规定。
条件义务
-/
def check_e87d283d2616_28 : Clause := .duty "在电气化铁路线路导线两侧升放无人机的" "" "遵守国家和省有关规定"
theorem rule_e87d283d2616_28 (f : Key → Fact) :
    evaluate check_e87d283d2616_28 f = .opposed ↔ Opposed check_e87d283d2616_28 f :=
  opposed_iff _ _
example : probes check_e87d283d2616_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十条（节选）　任何单位和个人发现灾害征兆和防汛防台抗旱工程设施险情的，应当立即向当地人民政府、有关部门和单位报告。
条件义务
-/
def check_95084866da84_30 : Clause := .duty "任何单位和个人发现灾害征兆和防汛防台抗旱工程设施险情的" "" "立即向当地人民政府、有关部门和单位报告"
theorem rule_95084866da84_30 (f : Key → Fact) :
    evaluate check_95084866da84_30 f = .opposed ↔ Opposed check_95084866da84_30 f :=
  opposed_iff _ _
example : probes check_95084866da84_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第三十三条（节选）　志愿服务组织、志愿者参与院前医疗急救的，应当服从卫生健康主管部门的统一管理。
条件义务
-/
def check_eadb481e1c82_33 : Clause := .duty "志愿服务组织、志愿者参与院前医疗急救的" "" "服从卫生健康主管部门的统一管理"
theorem rule_eadb481e1c82_33 (f : Key → Fact) :
    evaluate check_eadb481e1c82_33 f = .opposed ↔ Opposed check_eadb481e1c82_33 f :=
  opposed_iff _ _
example : probes check_eadb481e1c82_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十七条（节选）　双方协商达成一致的，应当形成集体合同草案。
条件义务
-/
def check_b368bf21137f_17 : Clause := .duty "双方协商达成一致的" "" "形成集体合同草案"
theorem rule_b368bf21137f_17 (f : Key → Fact) :
    evaluate check_b368bf21137f_17 f = .opposed ↔ Opposed check_b368bf21137f_17 f :=
  opposed_iff _ _
example : probes check_b368bf21137f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十一条（节选）　人力资源和社会保障主管部门应当及时处理，并将处理结果告知地方工会。
并列义务
-/
def check_b368bf21137f_41 : Clause := .both "人力资源和社会保障主管部门" "及时处理" "将处理结果告知地方工会"
theorem rule_b368bf21137f_41 (f : Key → Fact) :
    evaluate check_b368bf21137f_41 f = .opposed ↔ Opposed check_b368bf21137f_41 f :=
  opposed_iff _ _
example : probes check_b368bf21137f_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十六条（节选）　保护责任单位应当按照项目申报书提出的保护计划和措施履行保护义务，并按年度向项目所在地文化行政部门报告保护计划实施情况。
并列义务
-/
def check_27d97e437ab1_16 : Clause := .both "保护责任单位" "按照项目申报书提出的保护计划和措施履行保护义务" "按年度向项目所在地文化行政部门报告保护计划实施情况"
theorem rule_27d97e437ab1_16 (f : Key → Fact) :
    evaluate check_27d97e437ab1_16 f = .opposed ↔ Opposed check_27d97e437ab1_16 f :=
  opposed_iff _ _
example : probes check_27d97e437ab1_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十条（节选）　公民、法人或者其他组织对公开的预算、决算信息内容提出询问和质疑的，有关人民政府和部门、单位应当及时给予答复。
条件义务
-/
def check_010f64d20836_10 : Clause := .duty "公民、法人或者其他组织对公开的预算、决算信息内容提出询问和质疑的" "有关人民政府和部门、单位" "及时给予答复"
theorem rule_010f64d20836_10 (f : Key → Fact) :
    evaluate check_010f64d20836_10 f = .opposed ↔ Opposed check_010f64d20836_10 f :=
  opposed_iff _ _
example : probes check_010f64d20836_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十八条（节选）　风景名胜区规划未经批准的，任何单位和个人不得在风景名胜区内进行各类建设活动。
条件禁止
-/
def check_5e3d94522811_18 : Clause := .ban "风景名胜区规划未经批准的" "任何单位和个人" "在风景名胜区内进行各类建设活动"
theorem rule_5e3d94522811_18 (f : Key → Fact) :
    evaluate check_5e3d94522811_18 f = .opposed ↔ Opposed check_5e3d94522811_18 f :=
  opposed_iff _ _
example : probes check_5e3d94522811_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十九条（节选）　风景名胜区详细规划确需修改的，应当报原审批机关批准。
条件义务
-/
def check_5e3d94522811_19 : Clause := .duty "风景名胜区详细规划确需修改的" "" "报原审批机关批准"
theorem rule_5e3d94522811_19 (f : Key → Fact) :
    evaluate check_5e3d94522811_19 f = .opposed ↔ Opposed check_5e3d94522811_19 f :=
  opposed_iff _ _
example : probes check_5e3d94522811_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十五条（节选）　风景名胜区内农村居民申请新建住宅的，应当在规划确定的居住区内依法建设。
条件义务
-/
def check_5e3d94522811_25 : Clause := .duty "风景名胜区内农村居民申请新建住宅的" "" "在规划确定的居住区内依法建设"
theorem rule_5e3d94522811_25 (f : Key → Fact) :
    evaluate check_5e3d94522811_25 f = .opposed ↔ Opposed check_5e3d94522811_25 f :=
  opposed_iff _ _
example : probes check_5e3d94522811_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十四条（节选）　在风景名胜区内进行影视拍摄或者大型实景演艺活动的，不得破坏周围景物、水体、植被、野生动物资源和地形地貌。
条件禁止
-/
def check_5e3d94522811_34 : Clause := .ban "在风景名胜区内进行影视拍摄或者大型实景演艺活动的" "" "破坏周围景物、水体、植被、野生动物资源和地形地貌"
theorem rule_5e3d94522811_34 (f : Key → Fact) :
    evaluate check_5e3d94522811_34 f = .opposed ↔ Opposed check_5e3d94522811_34 f :=
  opposed_iff _ _
example : probes check_5e3d94522811_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第二十条（节选）　县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门应当对食品和食用农产品生产经营者录入追溯信息予以行政指导、免费培训，并定期公布履行食品安全数字化追溯义务情况良好的生产经营者名单。
并列义务
-/
def check_d3d79a263e8a_20 : Clause := .both "县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门" "对食品和食用农产品生产经营者录入追溯信息予以行政指导、免费培训" "定期公布履行食品安全数字化追溯义务情况良好的生产经营者名单"
theorem rule_d3d79a263e8a_20 (f : Key → Fact) :
    evaluate check_d3d79a263e8a_20 f = .opposed ↔ Opposed check_d3d79a263e8a_20 f :=
  opposed_iff _ _
example : probes check_d3d79a263e8a_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第二十三条（节选）　县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门应当加强对食品和食用农产品生产经营者履行食品安全数字化追溯义务的监督检查，并依法将有关情况纳入其信用档案。
并列义务
-/
def check_d3d79a263e8a_23 : Clause := .both "县级以上人民政府市场监督管理、农业农村（渔业）、林业等部门" "加强对食品和食用农产品生产经营者履行食品安全数字化追溯义务的监督检查" "依法将有关情况纳入其信用档案"
theorem rule_d3d79a263e8a_23 (f : Key → Fact) :
    evaluate check_d3d79a263e8a_23 f = .opposed ↔ Opposed check_d3d79a263e8a_23 f :=
  opposed_iff _ _
example : probes check_d3d79a263e8a_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第十二条（节选）　利息预先在本金中扣除的，应当按照实际借款数额返还借款并计算利息。
条件义务
-/
def check_4dca232a2ed6_12 : Clause := .duty "利息预先在本金中扣除的" "" "按照实际借款数额返还借款并计算利息"
theorem rule_4dca232a2ed6_12 (f : Key → Fact) :
    evaluate check_4dca232a2ed6_12 f = .opposed ↔ Opposed check_4dca232a2ed6_12 f :=
  opposed_iff _ _
example : probes check_4dca232a2ed6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第十六条（节选）　当事人持民间借贷合同和备案证明向公证机构申请办理赋予强制执行效力公证的，公证机构应当依法予以办理。
条件义务
-/
def check_4dca232a2ed6_16 : Clause := .duty "当事人持民间借贷合同和备案证明向公证机构申请办理赋予强制执行效力公证的" "公证机构" "依法予以办理"
theorem rule_4dca232a2ed6_16 (f : Key → Fact) :
    evaluate check_4dca232a2ed6_16 f = .opposed ↔ Opposed check_4dca232a2ed6_16 f :=
  opposed_iff _ _
example : probes check_4dca232a2ed6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三十五条（节选）　地方金融管理部门发现民间融资涉嫌犯罪的，应当将有关材料移送公安机关。
条件义务
-/
def check_4dca232a2ed6_35 : Clause := .duty "地方金融管理部门发现民间融资涉嫌犯罪的" "" "将有关材料移送公安机关"
theorem rule_4dca232a2ed6_35 (f : Key → Fact) :
    evaluate check_4dca232a2ed6_35 f = .opposed ↔ Opposed check_4dca232a2ed6_35 f :=
  opposed_iff _ _
example : probes check_4dca232a2ed6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三十七条（节选）　地方金融管理部门发现本行政区域内民间融资可能存在系统性、区域性风险隐患的，应当发出预警信息。
条件义务
-/
def check_4dca232a2ed6_37 : Clause := .duty "地方金融管理部门发现本行政区域内民间融资可能存在系统性、区域性风险隐患的" "" "发出预警信息"
theorem rule_4dca232a2ed6_37 (f : Key → Fact) :
    evaluate check_4dca232a2ed6_37 f = .opposed ↔ Opposed check_4dca232a2ed6_37 f :=
  opposed_iff _ _
example : probes check_4dca232a2ed6_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
