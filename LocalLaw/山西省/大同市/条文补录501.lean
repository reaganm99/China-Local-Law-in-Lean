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

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十六条（节选）　市人大常委会审议人事任免案时，提请机关负责人应当到会听取意见。
阶段义务
-/
def check_9fe493ce44e8_16 : Clause := .duty "市人大常委会审议人事任免案时" "提请机关负责人" "到会听取意见"
theorem rule_9fe493ce44e8_16 (f : Key → Fact) :
    evaluate check_9fe493ce44e8_16 f = .opposed ↔ Opposed check_9fe493ce44e8_16 f :=
  opposed_iff _ _
example : probes check_9fe493ce44e8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第二十八条（节选）　市人大常委会决定接受由市人民代表大会选举的地方国家机关工作人员的辞职后，应当向市人民代表大会报告。
阶段义务
-/
def check_9fe493ce44e8_28 : Clause := .duty "市人大常委会决定接受由市人民代表大会选举的地方国家机关工作人员的辞职后" "" "向市人民代表大会报告"
theorem rule_9fe493ce44e8_28 (f : Key → Fact) :
    evaluate check_9fe493ce44e8_28 f = .opposed ↔ Opposed check_9fe493ce44e8_28 f :=
  opposed_iff _ _
example : probes check_9fe493ce44e8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十二条（节选）　代表大会举行会议时，常务委员会、市人民政府、市中级人民法院和市人民检察院应当分别向会议提出工作报告。
阶段义务
-/
def check_c1021ec9d121_32 : Clause := .duty "代表大会举行会议时" "常务委员会、市人民政府、市中级人民法院和市人民检察院" "分别向会议提出工作报告"
theorem rule_c1021ec9d121_32 (f : Key → Fact) :
    evaluate check_c1021ec9d121_32 f = .opposed ↔ Opposed check_c1021ec9d121_32 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十三条（节选）　财政经济委员进行初步审查时，应当邀请有关专门委员会、常务委员会有关工作机构和有关方面的代表列席会议并发表意见。
阶段义务
-/
def check_c1021ec9d121_33 : Clause := .duty "财政经济委员进行初步审查时" "" "邀请有关专门委员会、常务委员会有关工作机构和有关方面的代表列席会议并发表意见"
theorem rule_c1021ec9d121_33 (f : Key → Fact) :
    evaluate check_c1021ec9d121_33 f = .opposed ↔ Opposed check_c1021ec9d121_33 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第三十四条（节选）　代表大会审议工作报告时，提出报告的机关应当派负责人到会听取意见。
阶段义务
-/
def check_c1021ec9d121_34 : Clause := .duty "代表大会审议工作报告时" "提出报告的机关" "派负责人到会听取意见"
theorem rule_c1021ec9d121_34 (f : Key → Fact) :
    evaluate check_c1021ec9d121_34 f = .opposed ↔ Opposed check_c1021ec9d121_34 f :=
  opposed_iff _ _
example : probes check_c1021ec9d121_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十一条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的办理意见。
阶段义务
-/
def check_d7a4c312e6e7_41 : Clause := .duty "主办单位答复代表时" "" "向代表说明相关协办单位的办理意见"
theorem rule_d7a4c312e6e7_41 (f : Key → Fact) :
    evaluate check_d7a4c312e6e7_41 f = .opposed ↔ Opposed check_d7a4c312e6e7_41 f :=
  opposed_iff _ _
example : probes check_d7a4c312e6e7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第十四条（节选）　人民防空工程建设单位在开工前，应当按规定向人民防空工程质量监督机构或人民防空主管部门委托的人民防空工程质量监督机构申请办理质量监督手续。
阶段义务
-/
def check_487e52c86d28_14 : Clause := .duty "人民防空工程建设单位在开工前" "" "按规定向人民防空工程质量监督机构或人民防空主管部门委托的人民防空工程质量监督机构申请办理质量监督手续"
theorem rule_487e52c86d28_14 (f : Key → Fact) :
    evaluate check_487e52c86d28_14 f = .opposed ↔ Opposed check_487e52c86d28_14 f :=
  opposed_iff _ _
example : probes check_487e52c86d28_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第十五条（节选）　人民防空工程竣工后，建设单位应当及时报请出具人民防空工程建设审查批准书的人民防空主管部门进行专项验收。
阶段义务
-/
def check_487e52c86d28_15 : Clause := .duty "人民防空工程竣工后" "建设单位" "及时报请出具人民防空工程建设审查批准书的人民防空主管部门进行专项验收"
theorem rule_487e52c86d28_15 (f : Key → Fact) :
    evaluate check_487e52c86d28_15 f = .opposed ↔ Opposed check_487e52c86d28_15 f :=
  opposed_iff _ _
example : probes check_487e52c86d28_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十条（节选）　博物馆使用受赠藏品时，应当根据捐赠人的意愿标明其来源。
阶段义务
-/
def check_40e50f5f2d1b_10 : Clause := .duty "博物馆使用受赠藏品时" "" "根据捐赠人的意愿标明其来源"
theorem rule_40e50f5f2d1b_10 (f : Key → Fact) :
    evaluate check_40e50f5f2d1b_10 f = .opposed ↔ Opposed check_40e50f5f2d1b_10 f :=
  opposed_iff _ _
example : probes check_40e50f5f2d1b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十一条（节选）　再生资源回收经营者在经营活动中发现有公安机关通报寻查的赃物或者有赃物嫌疑的物品时，应当立即报告公安机关。
阶段义务
-/
def check_b32ac3500a45_21 : Clause := .duty "再生资源回收经营者在经营活动中发现有公安机关通报寻查的赃物或者有赃物嫌疑的物品时" "" "立即报告公安机关"
theorem rule_b32ac3500a45_21 (f : Key → Fact) :
    evaluate check_b32ac3500a45_21 f = .opposed ↔ Opposed check_b32ac3500a45_21 f :=
  opposed_iff _ _
example : probes check_b32ac3500a45_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十三条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人大代表列席会议。
阶段义务
-/
def check_96651660d287_23 : Clause := .duty "常务委员会审议地方性法规案时" "" "邀请有关的市人大代表列席会议"
theorem rule_96651660d287_23 (f : Key → Fact) :
    evaluate check_96651660d287_23 f = .opposed ↔ Opposed check_96651660d287_23 f :=
  opposed_iff _ _
example : probes check_96651660d287_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二十条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_f61218c63b89_20 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_f61218c63b89_20 (f : Key → Fact) :
    evaluate check_f61218c63b89_20 f = .opposed ↔ Opposed check_f61218c63b89_20 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十六条（节选）　建设项目经城乡规划主管部门批准后，城乡规划主管部门应当公布规划许可内容。
阶段义务
-/
def check_f61218c63b89_36 : Clause := .duty "建设项目经城乡规划主管部门批准后" "城乡规划主管部门" "公布规划许可内容"
theorem rule_f61218c63b89_36 (f : Key → Fact) :
    evaluate check_f61218c63b89_36 f = .opposed ↔ Opposed check_f61218c63b89_36 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十八条（节选）　修建性详细规划、建设工程设计方案、建筑立面装修方案及施工图编制设计完成后，建设单位或者个人应当申请规划技术审查。
阶段义务
-/
def check_f61218c63b89_38 : Clause := .duty "修建性详细规划、建设工程设计方案、建筑立面装修方案及施工图编制设计完成后" "建设单位或者个人" "申请规划技术审查"
theorem rule_f61218c63b89_38 (f : Key → Fact) :
    evaluate check_f61218c63b89_38 f = .opposed ↔ Opposed check_f61218c63b89_38 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五十三条（节选）　多层建筑在基础工程或者隐蔽工程施工前，应当向城乡规划主管部门申请初验。
阶段义务
-/
def check_f61218c63b89_53 : Clause := .duty "多层建筑在基础工程或者隐蔽工程施工前" "" "向城乡规划主管部门申请初验"
theorem rule_f61218c63b89_53 (f : Key → Fact) :
    evaluate check_f61218c63b89_53 f = .opposed ↔ Opposed check_f61218c63b89_53 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第八十八条（节选）　供水、供电单位接到通知后，应当及时断水、断电。
阶段义务
-/
def check_f61218c63b89_88 : Clause := .duty "供水、供电单位接到通知后" "" "及时断水、断电"
theorem rule_f61218c63b89_88 (f : Key → Fact) :
    evaluate check_f61218c63b89_88 f = .opposed ↔ Opposed check_f61218c63b89_88 f :=
  opposed_iff _ _
example : probes check_f61218c63b89_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第四十条（节选）　抢修结束后，应当依法予以修复或者补偿。
阶段义务
-/
def check_5134dad0058b_40 : Clause := .duty "抢修结束后" "" "依法予以修复或者补偿"
theorem rule_5134dad0058b_40 (f : Key → Fact) :
    evaluate check_5134dad0058b_40 f = .opposed ↔ Opposed check_5134dad0058b_40 f :=
  opposed_iff _ _
example : probes check_5134dad0058b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十一条（节选）　既有建筑围护结构进行节能改造时，应当同步进行供热分户控制、分户计量改造。
阶段义务
-/
def check_972a537b5bc5_11 : Clause := .duty "既有建筑围护结构进行节能改造时" "" "同步进行供热分户控制、分户计量改造"
theorem rule_972a537b5bc5_11 (f : Key → Fact) :
    evaluate check_972a537b5bc5_11 f = .opposed ↔ Opposed check_972a537b5bc5_11 f :=
  opposed_iff _ _
example : probes check_972a537b5bc5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十五条（节选）　新建、改建、扩建城市道路时，应当依据城市供热规划同时设计和敷设供热管网。
阶段义务
-/
def check_972a537b5bc5_15 : Clause := .duty "新建、改建、扩建城市道路时" "" "依据城市供热规划同时设计和敷设供热管网"
theorem rule_972a537b5bc5_15 (f : Key → Fact) :
    evaluate check_972a537b5bc5_15 f = .opposed ↔ Opposed check_972a537b5bc5_15 f :=
  opposed_iff _ _
example : probes check_972a537b5bc5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十五条（节选）　抢修结束后，应当依法予以修复或者补偿。
阶段义务
-/
def check_972a537b5bc5_45 : Clause := .duty "抢修结束后" "" "依法予以修复或者补偿"
theorem rule_972a537b5bc5_45 (f : Key → Fact) :
    evaluate check_972a537b5bc5_45 f = .opposed ↔ Opposed check_972a537b5bc5_45 f :=
  opposed_iff _ _
example : probes check_972a537b5bc5_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十八条（节选）　建设工程开工前，建设单位应当向热源单位、供热单位查询有关供热设施的情况。
阶段义务
-/
def check_972a537b5bc5_48 : Clause := .duty "建设工程开工前" "建设单位" "向热源单位、供热单位查询有关供热设施的情况"
theorem rule_972a537b5bc5_48 (f : Key → Fact) :
    evaluate check_972a537b5bc5_48 f = .opposed ↔ Opposed check_972a537b5bc5_48 f :=
  opposed_iff _ _
example : probes check_972a537b5bc5_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三十四条（节选）　未经批准，不得擅自关闭、拆除、迁移或者改变公共厕所及其他环境卫生设施的使用性质和内部结构。
批准或同意等前提
-/
def check_c4f271ab3711_34 : Clause := .ban "未经批准" "" "擅自关闭、拆除、迁移或者改变公共厕所及其他环境卫生设施的使用性质和内部结构"
theorem rule_c4f271ab3711_34 (f : Key → Fact) :
    evaluate check_c4f271ab3711_34 f = .opposed ↔ Opposed check_c4f271ab3711_34 f :=
  opposed_iff _ _
example : probes check_c4f271ab3711_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第二十三条（节选）　建设项目竣工后，市城市节约用水行政主管部门应当参与综合验收。
阶段义务
-/
def check_f0669015943f_23 : Clause := .duty "建设项目竣工后" "市城市节约用水行政主管部门" "参与综合验收"
theorem rule_f0669015943f_23 (f : Key → Fact) :
    evaluate check_f0669015943f_23 f = .opposed ↔ Opposed check_f0669015943f_23 f :=
  opposed_iff _ _
example : probes check_f0669015943f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第九条（节选）　建设工程开工前，建设单位应当查明工程建设范围内地下排水与污水处理设施的相关情况。
阶段义务
-/
def check_81893798a640_9 : Clause := .duty "建设工程开工前" "建设单位" "查明工程建设范围内地下排水与污水处理设施的相关情况"
theorem rule_81893798a640_9 (f : Key → Fact) :
    evaluate check_81893798a640_9 f = .opposed ↔ Opposed check_81893798a640_9 f :=
  opposed_iff _ _
example : probes check_81893798a640_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第八条（节选）　各级人民政府在规划和新建、改建、扩建学校时，应当严格执行国家规定的消防、卫生、规划、建设等各种标准。
阶段义务
-/
def check_ad8cd816021b_8 : Clause := .duty "各级人民政府在规划和新建、改建、扩建学校时" "" "严格执行国家规定的消防、卫生、规划、建设等各种标准"
theorem rule_ad8cd816021b_8 (f : Key → Fact) :
    evaluate check_ad8cd816021b_8 f = .opposed ↔ Opposed check_ad8cd816021b_8 f :=
  opposed_iff _ _
example : probes check_ad8cd816021b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第九条（节选）　新建（改建、扩建）、既有建筑节能改造工程竣工验收时，应当对建筑是否符合建筑节能强制性标准进行查验。
阶段义务
-/
def check_f8c9cf8043e2_9 : Clause := .duty "新建（改建、扩建）、既有建筑节能改造工程竣工验收时" "" "对建筑是否符合建筑节能强制性标准进行查验"
theorem rule_f8c9cf8043e2_9 (f : Key → Fact) :
    evaluate check_f8c9cf8043e2_9 f = .opposed ↔ Opposed check_f8c9cf8043e2_9 f :=
  opposed_iff _ _
example : probes check_f8c9cf8043e2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第二十一条（节选）　工程监理完成后，监理单位应当在建筑节能分部工程质量记录表中明确建筑节能标准的实施情况。
阶段义务
-/
def check_f8c9cf8043e2_21 : Clause := .duty "工程监理完成后" "监理单位" "在建筑节能分部工程质量记录表中明确建筑节能标准的实施情况"
theorem rule_f8c9cf8043e2_21 (f : Key → Fact) :
    evaluate check_f8c9cf8043e2_21 f = .opposed ↔ Opposed check_f8c9cf8043e2_21 f :=
  opposed_iff _ _
example : probes check_f8c9cf8043e2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十七条（节选）　散装水泥和预拌混凝土专用车辆需要进入禁行、禁停路段时，专用车辆所属单位或者个人应当到当地公安机关交通管理部门申请办理通行手续。
阶段义务
-/
def check_7eb7bb3d4109_17 : Clause := .duty "散装水泥和预拌混凝土专用车辆需要进入禁行、禁停路段时" "专用车辆所属单位或者个人" "到当地公安机关交通管理部门申请办理通行手续"
theorem rule_7eb7bb3d4109_17 (f : Key → Fact) :
    evaluate check_7eb7bb3d4109_17 f = .opposed ↔ Opposed check_7eb7bb3d4109_17 f :=
  opposed_iff _ _
example : probes check_7eb7bb3d4109_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第八条（节选）　未经批准，不得建立经营性公墓。
批准或同意等前提
-/
def check_4282971dfe6b_8 : Clause := .ban "未经批准" "" "建立经营性公墓"
theorem rule_4282971dfe6b_8 (f : Key → Fact) :
    evaluate check_4282971dfe6b_8 f = .opposed ↔ Opposed check_4282971dfe6b_8 f :=
  opposed_iff _ _
example : probes check_4282971dfe6b_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第二十一条（节选）　未经依法批准，任何单位或者个人不得擅自迁移气象台站。
批准或同意等前提
-/
def check_1559e72d6e75_21 : Clause := .ban "未经依法批准" "任何单位或者个人" "擅自迁移气象台站"
theorem rule_1559e72d6e75_21 (f : Key → Fact) :
    evaluate check_1559e72d6e75_21 f = .opposed ↔ Opposed check_1559e72d6e75_21 f :=
  opposed_iff _ _
example : probes check_1559e72d6e75_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第九条（节选）　建设项目经批准后，建设单位应当将施工安排方案报送水行政主管部门备案。
阶段义务
-/
def check_3d83fec97de0_9 : Clause := .duty "建设项目经批准后" "建设单位" "将施工安排方案报送水行政主管部门备案"
theorem rule_3d83fec97de0_9 (f : Key → Fact) :
    evaluate check_3d83fec97de0_9 f = .opposed ↔ Opposed check_3d83fec97de0_9 f :=
  opposed_iff _ _
example : probes check_3d83fec97de0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十九条（节选）　未获批准前，不得废除坑道及其他工程和设备。
阶段禁止
-/
def check_a58592d3c24a_19 : Clause := .ban "未获批准前" "" "废除坑道及其他工程和设备"
theorem rule_a58592d3c24a_19 (f : Key → Fact) :
    evaluate check_a58592d3c24a_19 f = .opposed ↔ Opposed check_a58592d3c24a_19 f :=
  opposed_iff _ _
example : probes check_a58592d3c24a_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四十九条（节选）　专业经营单位对专业经营设施设备进行维修、养护、更新时，业主应当予以配合。
阶段义务
-/
def check_e3545483c009_49 : Clause := .duty "专业经营单位对专业经营设施设备进行维修、养护、更新时" "业主" "予以配合"
theorem rule_e3545483c009_49 (f : Key → Fact) :
    evaluate check_e3545483c009_49 f = .opposed ↔ Opposed check_e3545483c009_49 f :=
  opposed_iff _ _
example : probes check_e3545483c009_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第五十四条（节选）　物业共用部分、共用设施设备维修养护时，相邻业主、使用人应当予以配合。
阶段义务
-/
def check_e3545483c009_54 : Clause := .duty "物业共用部分、共用设施设备维修养护时" "相邻业主、使用人" "予以配合"
theorem rule_e3545483c009_54 (f : Key → Fact) :
    evaluate check_e3545483c009_54 f = .opposed ↔ Opposed check_e3545483c009_54 f :=
  opposed_iff _ _
example : probes check_e3545483c009_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第三十一条（节选）　相关部门和单位接到报告后，应当立即赶赴现场开展救援。
阶段义务
-/
def check_939d1fcd30ea_31 : Clause := .duty "相关部门和单位接到报告后" "" "立即赶赴现场开展救援"
theorem rule_939d1fcd30ea_31 (f : Key → Fact) :
    evaluate check_939d1fcd30ea_31 f = .opposed ↔ Opposed check_939d1fcd30ea_31 f :=
  opposed_iff _ _
example : probes check_939d1fcd30ea_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十一条（节选）　对责任人作出责任追究处理决定后，处理机关应当及时将处理决定书面通知本人。
阶段义务
-/
def check_5fe93e8bc769_31 : Clause := .duty "对责任人作出责任追究处理决定后" "处理机关" "及时将处理决定书面通知本人"
theorem rule_5fe93e8bc769_31 (f : Key → Fact) :
    evaluate check_5fe93e8bc769_31 f = .opposed ↔ Opposed check_5fe93e8bc769_31 f :=
  opposed_iff _ _
example : probes check_5fe93e8bc769_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
