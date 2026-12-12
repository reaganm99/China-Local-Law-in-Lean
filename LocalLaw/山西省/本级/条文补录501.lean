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

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第八条（节选）　集中审批部门行使行政审批职权时，应当使用行政审批专用印章（含电子印章）。
阶段义务
-/
def check_674456536423_8 : Clause := .duty "集中审批部门行使行政审批职权时" "" "使用行政审批专用印章（含电子印章）"
theorem rule_674456536423_8 (f : Key → Fact) :
    evaluate check_674456536423_8 f = .opposed ↔ Opposed check_674456536423_8 f :=
  opposed_iff _ _
example : probes check_674456536423_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十五条（节选）　人力资源服务机构为其提供专业化服务时，应当就劳动者合法权益保护提出合理化建议。
阶段义务
-/
def check_39fb2ca919f5_25 : Clause := .duty "人力资源服务机构为其提供专业化服务时" "" "就劳动者合法权益保护提出合理化建议"
theorem rule_39fb2ca919f5_25 (f : Key → Fact) :
    evaluate check_39fb2ca919f5_25 f = .opposed ↔ Opposed check_39fb2ca919f5_25 f :=
  opposed_iff _ _
example : probes check_39fb2ca919f5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第九条（节选）　未经人事行政部门书面同意，任何组织和个人不得动用人才中介服务保证金。
批准或同意等前提
-/
def check_e0cc60f4ad96_9 : Clause := .ban "未经人事行政部门书面同意" "任何组织和个人" "动用人才中介服务保证金"
theorem rule_e0cc60f4ad96_9 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_9 f = .opposed ↔ Opposed check_e0cc60f4ad96_9 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十五条（节选）　人才中介服务机构在年审时，应当按照人事行政部门的要求提交年度审验报告书及相关材料。
阶段义务
-/
def check_e0cc60f4ad96_15 : Clause := .duty "人才中介服务机构在年审时" "" "按照人事行政部门的要求提交年度审验报告书及相关材料"
theorem rule_e0cc60f4ad96_15 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_15 f = .opposed ↔ Opposed check_e0cc60f4ad96_15 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十九条（节选）　人才所属单位出租或者转让人才时，应当与承租或者受让单位及本人签订合同。
阶段义务
-/
def check_e0cc60f4ad96_29 : Clause := .duty "人才所属单位出租或者转让人才时" "" "与承租或者受让单位及本人签订合同"
theorem rule_e0cc60f4ad96_29 (f : Key → Fact) :
    evaluate check_e0cc60f4ad96_29 f = .opposed ↔ Opposed check_e0cc60f4ad96_29 f :=
  opposed_iff _ _
example : probes check_e0cc60f4ad96_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四十一条（节选）　重点办理的建议、批评和意见办理答复后，承办单位应当及时向负责督办的省人民代表大会专门委员会、常务委员会工作机构和办事机构报告办理情况。
阶段义务
-/
def check_3cdd77cc9c63_41 : Clause := .duty "重点办理的建议、批评和意见办理答复后" "承办单位" "及时向负责督办的省人民代表大会专门委员会、常务委员会工作机构和办事机构报告办理情况"
theorem rule_3cdd77cc9c63_41 (f : Key → Fact) :
    evaluate check_3cdd77cc9c63_41 f = .opposed ↔ Opposed check_3cdd77cc9c63_41 f :=
  opposed_iff _ _
example : probes check_3cdd77cc9c63_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十条（节选）　设区的市人民代表大会常务委员会决定本级人民检察院代理检察长后，应当报常务委员会备案。
阶段义务
-/
def check_8e9e37f1adf5_10 : Clause := .duty "设区的市人民代表大会常务委员会决定本级人民检察院代理检察长后" "" "报常务委员会备案"
theorem rule_8e9e37f1adf5_10 (f : Key → Fact) :
    evaluate check_8e9e37f1adf5_10 f = .opposed ↔ Opposed check_8e9e37f1adf5_10 f :=
  opposed_iff _ _
example : probes check_8e9e37f1adf5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十二条（节选）　新的一届常务委员会依法选举产生后，应当由主任会议提请常务委员会任命代表资格审查委员会主任委员、副主任委员、委员。
阶段义务
-/
def check_8e9e37f1adf5_22 : Clause := .duty "新的一届常务委员会依法选举产生后" "" "由主任会议提请常务委员会任命代表资格审查委员会主任委员、副主任委员、委员"
theorem rule_8e9e37f1adf5_22 (f : Key → Fact) :
    evaluate check_8e9e37f1adf5_22 f = .opposed ↔ Opposed check_8e9e37f1adf5_22 f :=
  opposed_iff _ _
example : probes check_8e9e37f1adf5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十四条（节选）　新的一届省人民政府领导人员依法选举产生后，应当由省长在两个月内提请常务委员会决定任命省人民政府秘书长、厅长、委员会主任等。
阶段义务
-/
def check_8e9e37f1adf5_24 : Clause := .duty "新的一届省人民政府领导人员依法选举产生后" "" "由省长在两个月内提请常务委员会决定任命省人民政府秘书长、厅长、委员会主任等"
theorem rule_8e9e37f1adf5_24 (f : Key → Fact) :
    evaluate check_8e9e37f1adf5_24 f = .opposed ↔ Opposed check_8e9e37f1adf5_24 f :=
  opposed_iff _ _
example : probes check_8e9e37f1adf5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十二条（节选）　常务委员会会议举行前，常务委员会组成人员应当根据会议建议议程进行必要的视察、调查。
阶段义务
-/
def check_091aa65d4696_22 : Clause := .duty "常务委员会会议举行前" "常务委员会组成人员" "根据会议建议议程进行必要的视察、调查"
theorem rule_091aa65d4696_22 (f : Key → Fact) :
    evaluate check_091aa65d4696_22 f = .opposed ↔ Opposed check_091aa65d4696_22 f :=
  opposed_iff _ _
example : probes check_091aa65d4696_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十二条（节选）　代表大会举行会议时，常务委员会、省人民政府、省高级人民法院、省人民检察院应当分别向会议提出工作报告。
阶段义务
-/
def check_0e2a86c0d302_32 : Clause := .duty "代表大会举行会议时" "常务委员会、省人民政府、省高级人民法院、省人民检察院" "分别向会议提出工作报告"
theorem rule_0e2a86c0d302_32 (f : Key → Fact) :
    evaluate check_0e2a86c0d302_32 f = .opposed ↔ Opposed check_0e2a86c0d302_32 f :=
  opposed_iff _ _
example : probes check_0e2a86c0d302_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十四条（节选）　代表大会审议工作报告时，提出报告的机关应当派负责人到会听取意见。
阶段义务
-/
def check_0e2a86c0d302_34 : Clause := .duty "代表大会审议工作报告时" "提出报告的机关" "派负责人到会听取意见"
theorem rule_0e2a86c0d302_34 (f : Key → Fact) :
    evaluate check_0e2a86c0d302_34 f = .opposed ↔ Opposed check_0e2a86c0d302_34 f :=
  opposed_iff _ _
example : probes check_0e2a86c0d302_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第十九条（节选）　人民防空工程竣工后，建设单位应当及时报请提供建设项目人民防空工程设计条件表的人民防空行政主管部门进行专项验收。
阶段义务
-/
def check_ca579b765dad_19 : Clause := .duty "人民防空工程竣工后" "建设单位" "及时报请提供建设项目人民防空工程设计条件表的人民防空行政主管部门进行专项验收"
theorem rule_ca579b765dad_19 (f : Key → Fact) :
    evaluate check_ca579b765dad_19 f = .opposed ↔ Opposed check_ca579b765dad_19 f :=
  opposed_iff _ _
example : probes check_ca579b765dad_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第十一条（节选）　项目竣工后，应当组织验收并复核企业是否兑现承诺。
阶段义务
-/
def check_b55ef44ffe1b_11 : Clause := .duty "项目竣工后" "" "组织验收并复核企业是否兑现承诺"
theorem rule_b55ef44ffe1b_11 (f : Key → Fact) :
    evaluate check_b55ef44ffe1b_11 f = .opposed ↔ Opposed check_b55ef44ffe1b_11 f :=
  opposed_iff _ _
example : probes check_b55ef44ffe1b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十六条（节选）　企业申请办理行政许可事项时，行政机关应当依照法定的权限、范围、条件和程序实施。
阶段义务
-/
def check_375bd5577111_16 : Clause := .duty "企业申请办理行政许可事项时" "行政机关" "依照法定的权限、范围、条件和程序实施"
theorem rule_375bd5577111_16 (f : Key → Fact) :
    evaluate check_375bd5577111_16 f = .opposed ↔ Opposed check_375bd5577111_16 f :=
  opposed_iff _ _
example : probes check_375bd5577111_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十三条（节选）　职工（代表）大会通过的决议、决定和方案需要修改时，应当提请职工（代表）大会按照法定程序重新审议、表决。
阶段义务
-/
def check_eae9ad3893a9_23 : Clause := .duty "职工（代表）大会通过的决议、决定和方案需要修改时" "" "提请职工（代表）大会按照法定程序重新审议、表决"
theorem rule_eae9ad3893a9_23 (f : Key → Fact) :
    evaluate check_eae9ad3893a9_23 f = .opposed ↔ Opposed check_eae9ad3893a9_23 f :=
  opposed_iff _ _
example : probes check_eae9ad3893a9_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十一条（节选）　传统村落保护发展规划审批前，应当进行技术审查。
阶段义务
-/
def check_21c924dc56f4_11 : Clause := .duty "传统村落保护发展规划审批前" "" "进行技术审查"
theorem rule_21c924dc56f4_11 (f : Key → Fact) :
    evaluate check_21c924dc56f4_11 f = .opposed ↔ Opposed check_21c924dc56f4_11 f :=
  opposed_iff _ _
example : probes check_21c924dc56f4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第三十三条（节选）　相关部门和供热单位接到热用户投诉后，应当及时处理。
阶段义务
-/
def check_e238e6cd1021_33 : Clause := .duty "相关部门和供热单位接到热用户投诉后" "" "及时处理"
theorem rule_e238e6cd1021_33 (f : Key → Fact) :
    evaluate check_e238e6cd1021_33 f = .opposed ↔ Opposed check_e238e6cd1021_33 f :=
  opposed_iff _ _
example : probes check_e238e6cd1021_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十二条（节选）　公路报废后，原公路管理机构应当设置必要的标志和隔离设施。
阶段义务
-/
def check_42190a381f1e_12 : Clause := .duty "公路报废后" "原公路管理机构" "设置必要的标志和隔离设施"
theorem rule_42190a381f1e_12 (f : Key → Fact) :
    evaluate check_42190a381f1e_12 f = .opposed ↔ Opposed check_42190a381f1e_12 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第十九条（节选）　公路管理机构接到人民政府的处理意见后，应当按照公路工程技术标准进行排查和处置。
阶段义务
-/
def check_42190a381f1e_19 : Clause := .duty "公路管理机构接到人民政府的处理意见后" "" "按照公路工程技术标准进行排查和处置"
theorem rule_42190a381f1e_19 (f : Key → Fact) :
    evaluate check_42190a381f1e_19 f = .opposed ↔ Opposed check_42190a381f1e_19 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十一条（节选）　发生公路突发事件时，当地人民政府及有关部门、公路管理机构和公路经营者应当按照规定启动公路突发事件应急预案。
阶段义务
-/
def check_42190a381f1e_21 : Clause := .duty "发生公路突发事件时" "当地人民政府及有关部门、公路管理机构和公路经营者" "按照规定启动公路突发事件应急预案"
theorem rule_42190a381f1e_21 (f : Key → Fact) :
    evaluate check_42190a381f1e_21 f = .opposed ↔ Opposed check_42190a381f1e_21 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十九条（节选）　公路管理机构在巡查中发现交通事故时，应当及时向公安机关交通管理部门通报。
阶段义务
-/
def check_42190a381f1e_29 : Clause := .duty "公路管理机构在巡查中发现交通事故时" "" "及时向公安机关交通管理部门通报"
theorem rule_42190a381f1e_29 (f : Key → Fact) :
    evaluate check_42190a381f1e_29 f = .opposed ↔ Opposed check_42190a381f1e_29 f :=
  opposed_iff _ _
example : probes check_42190a381f1e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十条（节选）　各级人民政府接到动物疫情预警后，应当及时采取预防、控制措施。
阶段义务
-/
def check_3a8f10ad27ae_10 : Clause := .duty "各级人民政府接到动物疫情预警后" "" "及时采取预防、控制措施"
theorem rule_3a8f10ad27ae_10 (f : Key → Fact) :
    evaluate check_3a8f10ad27ae_10 f = .opposed ↔ Opposed check_3a8f10ad27ae_10 f :=
  opposed_iff _ _
example : probes check_3a8f10ad27ae_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十四条（节选）　保护规划批准后，组织编制的设区的市、县（市、区）人民政府应当按照国家和省有关规定予以公布。
阶段义务
-/
def check_19d203796cb7_24 : Clause := .duty "保护规划批准后" "组织编制的设区的市、县（市、区）人民政府" "按照国家和省有关规定予以公布"
theorem rule_19d203796cb7_24 (f : Key → Fact) :
    evaluate check_19d203796cb7_24 f = .opposed ↔ Opposed check_19d203796cb7_24 f :=
  opposed_iff _ _
example : probes check_19d203796cb7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十三条（节选）　使用政府资金的土地整治项目经立项后，项目申报单位应当依法通过招标投标方式确定设计单位。
阶段义务
-/
def check_eda67111f45a_13 : Clause := .duty "使用政府资金的土地整治项目经立项后" "项目申报单位" "依法通过招标投标方式确定设计单位"
theorem rule_eda67111f45a_13 (f : Key → Fact) :
    evaluate check_eda67111f45a_13 f = .opposed ↔ Opposed check_eda67111f45a_13 f :=
  opposed_iff _ _
example : probes check_eda67111f45a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十一条（节选）　法规案在提请省人民代表大会或者其常务委员会第一次审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_5801dd930fe3_21 : Clause := .duty "法规案在提请省人民代表大会或者其常务委员会第一次审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_5801dd930fe3_21 (f : Key → Fact) :
    evaluate check_5801dd930fe3_21 f = .opposed ↔ Opposed check_5801dd930fe3_21 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十五条（节选）　法规报请批准时，应当同时提交报请批准的书面报告、法规文本及其说明。
阶段义务
-/
def check_5801dd930fe3_65 : Clause := .duty "法规报请批准时" "" "同时提交报请批准的书面报告、法规文本及其说明"
theorem rule_5801dd930fe3_65 (f : Key → Fact) :
    evaluate check_5801dd930fe3_65 f = .opposed ↔ Opposed check_5801dd930fe3_65 f :=
  opposed_iff _ _
example : probes check_5801dd930fe3_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十六条（节选）　房地产抵押时，应当向省人民政府规定的部门办理抵押登记。
阶段义务
-/
def check_f9c337ff9d6b_26 : Clause := .duty "房地产抵押时" "" "向省人民政府规定的部门办理抵押登记"
theorem rule_f9c337ff9d6b_26 (f : Key → Fact) :
    evaluate check_f9c337ff9d6b_26 f = .opposed ↔ Opposed check_f9c337ff9d6b_26 f :=
  opposed_iff _ _
example : probes check_f9c337ff9d6b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第十四条（节选）　城市更新专项规划、片区策划编制前，应当组织开展城市文化遗产资源调查。
阶段义务
-/
def check_4f5332f62436_14 : Clause := .duty "城市更新专项规划、片区策划编制前" "" "组织开展城市文化遗产资源调查"
theorem rule_4f5332f62436_14 (f : Key → Fact) :
    evaluate check_4f5332f62436_14 f = .opposed ↔ Opposed check_4f5332f62436_14 f :=
  opposed_iff _ _
example : probes check_4f5332f62436_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第八条（节选）　职工依法参加和组织工会时，外商投资企业应当予以支持和保障。
阶段义务
-/
def check_0fb94d727ff2_8 : Clause := .duty "职工依法参加和组织工会时" "外商投资企业" "予以支持和保障"
theorem rule_0fb94d727ff2_8 (f : Key → Fact) :
    evaluate check_0fb94d727ff2_8 f = .opposed ↔ Opposed check_0fb94d727ff2_8 f :=
  opposed_iff _ _
example : probes check_0fb94d727ff2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十四条（节选）　外商投资企业工会主席、副主席任期未满时，不得随意变动其主席或副主席的职务。
阶段禁止
-/
def check_0fb94d727ff2_14 : Clause := .ban "外商投资企业工会主席、副主席任期未满时" "" "随意变动其主席或副主席的职务"
theorem rule_0fb94d727ff2_14 (f : Key → Fact) :
    evaluate check_0fb94d727ff2_14 f = .opposed ↔ Opposed check_0fb94d727ff2_14 f :=
  opposed_iff _ _
example : probes check_0fb94d727ff2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十五条（节选）　外商投资企业未终止时，任何单位、组织或个人不得撤销、解散工会或将其合并归属于其他工作部门。
阶段禁止
-/
def check_0fb94d727ff2_15 : Clause := .ban "外商投资企业未终止时" "任何单位、组织或个人" "撤销、解散工会或将其合并归属于其他工作部门"
theorem rule_0fb94d727ff2_15 (f : Key → Fact) :
    evaluate check_0fb94d727ff2_15 f = .opposed ↔ Opposed check_0fb94d727ff2_15 f :=
  opposed_iff _ _
example : probes check_0fb94d727ff2_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十三条（节选）　中外合资经营企业、中外合作经营企业研究决定职工奖惩、工资分配、劳动保险、生活福利、职业培训、劳动保护、劳动工时等涉及职工利益的问题时，应当听取工会的意见。
阶段义务
-/
def check_0fb94d727ff2_23 : Clause := .duty "中外合资经营企业、中外合作经营企业研究决定职工奖惩、工资分配、劳动保险、生活福利、职业培训、劳动保护、劳动工时等涉及职工利益的问题时" "" "听取工会的意见"
theorem rule_0fb94d727ff2_23 (f : Key → Fact) :
    evaluate check_0fb94d727ff2_23 f = .opposed ↔ Opposed check_0fb94d727ff2_23 f :=
  opposed_iff _ _
example : probes check_0fb94d727ff2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第四十三条（节选）　学校组织学生开展实验、实训、体育、舞蹈、研学、社会实践等教育教学活动前，应当按照课程规范、教学大纲或者活动特点对学生进行安全教育。
阶段义务
-/
def check_e27fb7a7b4a1_43 : Clause := .duty "学校组织学生开展实验、实训、体育、舞蹈、研学、社会实践等教育教学活动前" "" "按照课程规范、教学大纲或者活动特点对学生进行安全教育"
theorem rule_e27fb7a7b4a1_43 (f : Key → Fact) :
    evaluate check_e27fb7a7b4a1_43 f = .opposed ↔ Opposed check_e27fb7a7b4a1_43 f :=
  opposed_iff _ _
example : probes check_e27fb7a7b4a1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第四十六条（节选）　伤害事故应急处置结束后，学校应当及时对学生开展心理疏导教育。
阶段义务
-/
def check_e27fb7a7b4a1_46 : Clause := .duty "伤害事故应急处置结束后" "学校" "及时对学生开展心理疏导教育"
theorem rule_e27fb7a7b4a1_46 (f : Key → Fact) :
    evaluate check_e27fb7a7b4a1_46 f = .opposed ↔ Opposed check_e27fb7a7b4a1_46 f :=
  opposed_iff _ _
example : probes check_e27fb7a7b4a1_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第十一条（节选）　宗教活动场所建设完成后，应当向所在地县（市、区）宗教事务部门申请登记。
阶段义务
-/
def check_3db002981768_11 : Clause := .duty "宗教活动场所建设完成后" "" "向所在地县（市、区）宗教事务部门申请登记"
theorem rule_3db002981768_11 (f : Key → Fact) :
    evaluate check_3db002981768_11 f = .opposed ↔ Opposed check_3db002981768_11 f :=
  opposed_iff _ _
example : probes check_3db002981768_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十六条（节选）　常务委员会认为必要时，应当对审计工作报告作出决议。
阶段义务
-/
def check_3b4db355cb08_16 : Clause := .duty "常务委员会认为必要时" "" "对审计工作报告作出决议"
theorem rule_3b4db355cb08_16 (f : Key → Fact) :
    evaluate check_3b4db355cb08_16 f = .opposed ↔ Opposed check_3b4db355cb08_16 f :=
  opposed_iff _ _
example : probes check_3b4db355cb08_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十二条（节选）　执照、票据、报表、电子屏幕、商品名称及说明等使用外国文字时，应当同时使用规范汉字。
阶段义务
-/
def check_9d43749ef6bb_12 : Clause := .duty "执照、票据、报表、电子屏幕、商品名称及说明等使用外国文字时" "" "同时使用规范汉字"
theorem rule_9d43749ef6bb_12 (f : Key → Fact) :
    evaluate check_9d43749ef6bb_12 f = .opposed ↔ Opposed check_9d43749ef6bb_12 f :=
  opposed_iff _ _
example : probes check_9d43749ef6bb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十六条（节选）　决定涉及女职工权益保护事项时，应当有女职工代表参与。
阶段义务
-/
def check_fac3b17b4d69_16 : Clause := .duty "决定涉及女职工权益保护事项时" "" "有女职工代表参与"
theorem rule_fac3b17b4d69_16 (f : Key → Fact) :
    evaluate check_fac3b17b4d69_16 f = .opposed ↔ Opposed check_fac3b17b4d69_16 f :=
  opposed_iff _ _
example : probes check_fac3b17b4d69_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第十五条（节选）　未经审批机关书面同意，任何组织和个人不得动用风险保证金。
批准或同意等前提
-/
def check_047247a013ef_15 : Clause := .ban "未经审批机关书面同意" "任何组织和个人" "动用风险保证金"
theorem rule_047247a013ef_15 (f : Key → Fact) :
    evaluate check_047247a013ef_15 f = .opposed ↔ Opposed check_047247a013ef_15 f :=
  opposed_iff _ _
example : probes check_047247a013ef_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十四条（节选）　大型公共建筑、民用建筑以及其他重大建设项目立项时，县级以上人民政府有关部门应当根据道路交通安全管理规划的要求进行道路交通影响评价。
阶段义务
-/
def check_4729a5747ba5_24 : Clause := .duty "大型公共建筑、民用建筑以及其他重大建设项目立项时" "县级以上人民政府有关部门" "根据道路交通安全管理规划的要求进行道路交通影响评价"
theorem rule_4729a5747ba5_24 (f : Key → Fact) :
    evaluate check_4729a5747ba5_24 f = .opposed ↔ Opposed check_4729a5747ba5_24 f :=
  opposed_iff _ _
example : probes check_4729a5747ba5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十四条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车时，应当提前100米至50米开启转向灯。
阶段义务
-/
def check_4729a5747ba5_34 : Clause := .duty "机动车转弯、变更车道、超车、掉头、靠路边停车时" "" "提前100米至50米开启转向灯"
theorem rule_4729a5747ba5_34 (f : Key → Fact) :
    evaluate check_4729a5747ba5_34 f = .opposed ↔ Opposed check_4729a5747ba5_34 f :=
  opposed_iff _ _
example : probes check_4729a5747ba5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十六条（节选）　采取交通管制措施时，应当设置交通标志并及时发布公告。
阶段义务
-/
def check_4729a5747ba5_46 : Clause := .duty "采取交通管制措施时" "" "设置交通标志并及时发布公告"
theorem rule_4729a5747ba5_46 (f : Key → Fact) :
    evaluate check_4729a5747ba5_46 f = .opposed ↔ Opposed check_4729a5747ba5_46 f :=
  opposed_iff _ _
example : probes check_4729a5747ba5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十八条（节选）　狩猎者取得特许猎捕证或狩猎证后，应当按照有关规定进行捕捉或猎捕。
阶段义务
-/
def check_d9f667b498b0_18 : Clause := .duty "狩猎者取得特许猎捕证或狩猎证后" "" "按照有关规定进行捕捉或猎捕"
theorem rule_d9f667b498b0_18 (f : Key → Fact) :
    evaluate check_d9f667b498b0_18 f = .opposed ↔ Opposed check_d9f667b498b0_18 f :=
  opposed_iff _ _
example : probes check_d9f667b498b0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十九条（节选）　省外建设工程勘察、设计单位在本省行政区域内承揽建设工程勘察、设计业务前，应当向省建设行政主管部门提供建设工程勘察资质证书、设计资质证书及有关资料。
阶段义务
-/
def check_b38087747f40_19 : Clause := .duty "省外建设工程勘察、设计单位在本省行政区域内承揽建设工程勘察、设计业务前" "" "向省建设行政主管部门提供建设工程勘察资质证书、设计资质证书及有关资料"
theorem rule_b38087747f40_19 (f : Key → Fact) :
    evaluate check_b38087747f40_19 f = .opposed ↔ Opposed check_b38087747f40_19 f :=
  opposed_iff _ _
example : probes check_b38087747f40_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十二条（节选）　县级以上人民政府征兵办公室在审定新兵前，应当组织体格检查、政治考核合格和符合征集条件的应征公民开展役前教育。
阶段义务
-/
def check_a825328a09d5_22 : Clause := .duty "县级以上人民政府征兵办公室在审定新兵前" "" "组织体格检查、政治考核合格和符合征集条件的应征公民开展役前教育"
theorem rule_a825328a09d5_22 (f : Key → Fact) :
    evaluate check_a825328a09d5_22 f = .opposed ↔ Opposed check_a825328a09d5_22 f :=
  opposed_iff _ _
example : probes check_a825328a09d5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十三条（节选）　承办律师在接到通知后，应当依照法律规定阅卷并向二审法院提交辩护词或者代理词。
阶段义务
-/
def check_772230c88c82_23 : Clause := .duty "承办律师在接到通知后" "" "依照法律规定阅卷并向二审法院提交辩护词或者代理词"
theorem rule_772230c88c82_23 (f : Key → Fact) :
    evaluate check_772230c88c82_23 f = .opposed ↔ Opposed check_772230c88c82_23 f :=
  opposed_iff _ _
example : probes check_772230c88c82_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第二十一条（节选）　志愿服务组织、志愿者在开展应对突发事件的志愿服务时，应当接受突发事件发生地人民政府应急指挥机构的统一指挥和管理。
阶段义务
-/
def check_ff656b7e3f30_21 : Clause := .duty "志愿服务组织、志愿者在开展应对突发事件的志愿服务时" "" "接受突发事件发生地人民政府应急指挥机构的统一指挥和管理"
theorem rule_ff656b7e3f30_21 (f : Key → Fact) :
    evaluate check_ff656b7e3f30_21 f = .opposed ↔ Opposed check_ff656b7e3f30_21 f :=
  opposed_iff _ _
example : probes check_ff656b7e3f30_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第二十九条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_ff656b7e3f30_29 : Clause := .duty "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_ff656b7e3f30_29 (f : Key → Fact) :
    evaluate check_ff656b7e3f30_29 f = .opposed ↔ Opposed check_ff656b7e3f30_29 f :=
  opposed_iff _ _
example : probes check_ff656b7e3f30_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十八条（节选）　政务服务实施机构与自然人、法人和非法人组织开展政务数据合作时，应当签订书面合作协议。
阶段义务
-/
def check_85f02f3fc469_18 : Clause := .duty "政务服务实施机构与自然人、法人和非法人组织开展政务数据合作时" "" "签订书面合作协议"
theorem rule_85f02f3fc469_18 (f : Key → Fact) :
    evaluate check_85f02f3fc469_18 f = .opposed ↔ Opposed check_85f02f3fc469_18 f :=
  opposed_iff _ _
example : probes check_85f02f3fc469_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三十条（节选）　有关管理部门在办理旅游经营有关证件时，不得收取国家和省人民政府核定的收费项目以外的费用。
阶段禁止
-/
def check_d1eefdaebe9d_30 : Clause := .ban "有关管理部门在办理旅游经营有关证件时" "" "收取国家和省人民政府核定的收费项目以外的费用"
theorem rule_d1eefdaebe9d_30 (f : Key → Fact) :
    evaluate check_d1eefdaebe9d_30 f = .opposed ↔ Opposed check_d1eefdaebe9d_30 f :=
  opposed_iff _ _
example : probes check_d1eefdaebe9d_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第二十七条（节选）　城乡规划行政主管部门在制定城乡规划时，应当对重要的无线电电波通道予以保护。
阶段义务
-/
def check_86d81edf253f_27 : Clause := .duty "城乡规划行政主管部门在制定城乡规划时" "" "对重要的无线电电波通道予以保护"
theorem rule_86d81edf253f_27 (f : Key → Fact) :
    evaluate check_86d81edf253f_27 f = .opposed ↔ Opposed check_86d81edf253f_27 f :=
  opposed_iff _ _
example : probes check_86d81edf253f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第三十一条（节选）　未经未成年人父母或者其他监护人同意，任何企业、组织和个人不得向未成年人提供医疗美容服务。
批准或同意等前提
-/
def check_cb49d8ffcad8_31 : Clause := .ban "未经未成年人父母或者其他监护人同意" "任何企业、组织和个人" "向未成年人提供医疗美容服务"
theorem rule_cb49d8ffcad8_31 (f : Key → Fact) :
    evaluate check_cb49d8ffcad8_31 f = .opposed ↔ Opposed check_cb49d8ffcad8_31 f :=
  opposed_iff _ _
example : probes check_cb49d8ffcad8_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十条（节选）　标准化行政主管部门收到有关地方标准的立项建议后，应当移交同级有关行政主管部门。
阶段义务
-/
def check_53ed42c2849c_10 : Clause := .duty "标准化行政主管部门收到有关地方标准的立项建议后" "" "移交同级有关行政主管部门"
theorem rule_53ed42c2849c_10 (f : Key → Fact) :
    evaluate check_53ed42c2849c_10 f = .opposed ↔ Opposed check_53ed42c2849c_10 f :=
  opposed_iff _ _
example : probes check_53ed42c2849c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处在收到气象主管机构所属的气象台（站）提供的灾害性天气警报、预警信号后，应当及时告知本辖区公众。
阶段义务
-/
def check_19e7972f0834_21 : Clause := .duty "乡（镇）人民政府、街道办事处在收到气象主管机构所属的气象台（站）提供的灾害性天气警报、预警信号后" "" "及时告知本辖区公众"
theorem rule_19e7972f0834_21 (f : Key → Fact) :
    evaluate check_19e7972f0834_21 f = .opposed ↔ Opposed check_19e7972f0834_21 f :=
  opposed_iff _ _
example : probes check_19e7972f0834_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二十八条（节选）　对人民生产、生活造成重大影响的气象灾害发生后，县级以上人民政府应当组织气象主管机构和民政、国土资源、农业、水利、林业、安全生产监督管理等有关部门及时对气象灾害的影响程度、受灾规模、经济损失和可能存在的安全隐患进行调查评估。
阶段义务
-/
def check_19e7972f0834_28 : Clause := .duty "对人民生产、生活造成重大影响的气象灾害发生后" "县级以上人民政府" "组织气象主管机构和民政、国土资源、农业、水利、林业、安全生产监督管理等有关部门及时对气象灾害的影响程度、受灾规模、经济损失和可能存在的安全隐患进行调查评估"
theorem rule_19e7972f0834_28 (f : Key → Fact) :
    evaluate check_19e7972f0834_28 f = .opposed ↔ Opposed check_19e7972f0834_28 f :=
  opposed_iff _ _
example : probes check_19e7972f0834_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第三十四条（节选）　县级以上人民政府水行政主管部门、流域管理机构以及其他有关部门在实施水资源调度时，应当保障基本的生态流量。
阶段义务
-/
def check_13905b1b4cad_34 : Clause := .duty "县级以上人民政府水行政主管部门、流域管理机构以及其他有关部门在实施水资源调度时" "" "保障基本的生态流量"
theorem rule_13905b1b4cad_34 (f : Key → Fact) :
    evaluate check_13905b1b4cad_34 f = .opposed ↔ Opposed check_13905b1b4cad_34 f :=
  opposed_iff _ _
example : probes check_13905b1b4cad_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十一条（节选）　排污单位通过排污权交易转让富余排放量后，应当及时报请核发排污许可证的生态环境主管部门变更排污许可证。
阶段义务
-/
def check_13905b1b4cad_51 : Clause := .duty "排污单位通过排污权交易转让富余排放量后" "" "及时报请核发排污许可证的生态环境主管部门变更排污许可证"
theorem rule_13905b1b4cad_51 (f : Key → Fact) :
    evaluate check_13905b1b4cad_51 f = .opposed ↔ Opposed check_13905b1b4cad_51 f :=
  opposed_iff _ _
example : probes check_13905b1b4cad_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第十九条（节选）　在建设城市污水集中处理设施和垃圾处理厂时，应当配套建设市政污水排放管网和垃圾收集设施。
阶段义务
-/
def check_65a5093646bd_19 : Clause := .duty "在建设城市污水集中处理设施和垃圾处理厂时" "" "配套建设市政污水排放管网和垃圾收集设施"
theorem rule_65a5093646bd_19 (f : Key → Fact) :
    evaluate check_65a5093646bd_19 f = .opposed ↔ Opposed check_65a5093646bd_19 f :=
  opposed_iff _ _
example : probes check_65a5093646bd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十四条（节选）　价格变动时，应当及时调整标价。
阶段义务
-/
def check_1e40c6ff9d63_14 : Clause := .duty "价格变动时" "" "及时调整标价"
theorem rule_1e40c6ff9d63_14 (f : Key → Fact) :
    evaluate check_1e40c6ff9d63_14 f = .opposed ↔ Opposed check_1e40c6ff9d63_14 f :=
  opposed_iff _ _
example : probes check_1e40c6ff9d63_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十五条（节选）　公共娱乐场所营业时，不得进行设备检修、油漆粉刷或者电气焊接、切割等具有火灾危险性的施工、维修作业。
阶段禁止
-/
def check_926a84e4ae54_35 : Clause := .ban "公共娱乐场所营业时" "" "进行设备检修、油漆粉刷或者电气焊接、切割等具有火灾危险性的施工、维修作业"
theorem rule_926a84e4ae54_35 (f : Key → Fact) :
    evaluate check_926a84e4ae54_35 f = .opposed ↔ Opposed check_926a84e4ae54_35 f :=
  opposed_iff _ _
example : probes check_926a84e4ae54_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十二条（节选）　国家综合性消防救援队、专职消防队执行火灾扑救和应急救援任务时，不得向事故单位和个人收取任何费用。
阶段禁止
-/
def check_926a84e4ae54_52 : Clause := .ban "国家综合性消防救援队、专职消防队执行火灾扑救和应急救援任务时" "" "向事故单位和个人收取任何费用"
theorem rule_926a84e4ae54_52 (f : Key → Fact) :
    evaluate check_926a84e4ae54_52 f = .opposed ↔ Opposed check_926a84e4ae54_52 f :=
  opposed_iff _ _
example : probes check_926a84e4ae54_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十六条（节选）　县级人民政府燃气管理、应急管理等有关部门以及消防救援机构接到报告后，应当立即启动燃气安全事故应急预案。
阶段义务
-/
def check_4af4c06e380b_46 : Clause := .duty "县级人民政府燃气管理、应急管理等有关部门以及消防救援机构接到报告后" "" "立即启动燃气安全事故应急预案"
theorem rule_4af4c06e380b_46 (f : Key → Fact) :
    evaluate check_4af4c06e380b_46 f = .opposed ↔ Opposed check_4af4c06e380b_46 f :=
  opposed_iff _ _
example : probes check_4af4c06e380b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第四十五条（节选）　专业经营单位对专业经营设施设备和相关管线进行维修、养护时，物业服务企业或者业主应当予以配合。
阶段义务
-/
def check_17b1f4937134_45 : Clause := .duty "专业经营单位对专业经营设施设备和相关管线进行维修、养护时" "物业服务企业或者业主" "予以配合"
theorem rule_17b1f4937134_45 (f : Key → Fact) :
    evaluate check_17b1f4937134_45 f = .opposed ↔ Opposed check_17b1f4937134_45 f :=
  opposed_iff _ _
example : probes check_17b1f4937134_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第五十八条（节选）　业主委员会或者物业管理委员会成立后，建设单位、物业服务企业应当及时将代为保管的公共收益结余转入其专用账户。
阶段义务
-/
def check_17b1f4937134_58 : Clause := .duty "业主委员会或者物业管理委员会成立后" "建设单位、物业服务企业" "及时将代为保管的公共收益结余转入其专用账户"
theorem rule_17b1f4937134_58 (f : Key → Fact) :
    evaluate check_17b1f4937134_58 f = .opposed ↔ Opposed check_17b1f4937134_58 f :=
  opposed_iff _ _
example : probes check_17b1f4937134_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十八条（节选）　对电动自行车驾驶人违反道路交通安全法律、法规的行为实施行政处罚时，公安机关交通管理部门应当坚持处罚与教育相结合。
阶段义务
-/
def check_dadaa28b07cc_38 : Clause := .duty "对电动自行车驾驶人违反道路交通安全法律、法规的行为实施行政处罚时" "公安机关交通管理部门" "坚持处罚与教育相结合"
theorem rule_dadaa28b07cc_38 (f : Key → Fact) :
    evaluate check_dadaa28b07cc_38 f = .opposed ↔ Opposed check_dadaa28b07cc_38 f :=
  opposed_iff _ _
example : probes check_dadaa28b07cc_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第三十三条（节选）　未经权利人许可，不得将其知识产权用于商业用途。
批准或同意等前提
-/
def check_89a4654f3225_33 : Clause := .ban "未经权利人许可" "" "将其知识产权用于商业用途"
theorem rule_89a4654f3225_33 (f : Key → Fact) :
    evaluate check_89a4654f3225_33 f = .opposed ↔ Opposed check_89a4654f3225_33 f :=
  opposed_iff _ _
example : probes check_89a4654f3225_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十七条（节选）　采矿权申请人在提出采矿权申请前，应当按照国家规定向采矿登记管理机关申请划定矿区范围。
阶段义务
-/
def check_d758c040305c_17 : Clause := .duty "采矿权申请人在提出采矿权申请前" "" "按照国家规定向采矿登记管理机关申请划定矿区范围"
theorem rule_d758c040305c_17 (f : Key → Fact) :
    evaluate check_d758c040305c_17 f = .opposed ↔ Opposed check_d758c040305c_17 f :=
  opposed_iff _ _
example : probes check_d758c040305c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十八条（节选）　矿山建成后，有关部门应当按照批准的矿山设计或者矿产开发利用方案组织验收。
阶段义务
-/
def check_d758c040305c_28 : Clause := .duty "矿山建成后" "有关部门" "按照批准的矿山设计或者矿产开发利用方案组织验收"
theorem rule_d758c040305c_28 (f : Key → Fact) :
    evaluate check_d758c040305c_28 f = .opposed ↔ Opposed check_d758c040305c_28 f :=
  opposed_iff _ _
example : probes check_d758c040305c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十五条（节选）　有关部门接到投诉、举报后，应当按照规定及时处理。
阶段义务
-/
def check_1921ee1cca1e_45 : Clause := .duty "有关部门接到投诉、举报后" "" "按照规定及时处理"
theorem rule_1921ee1cca1e_45 (f : Key → Fact) :
    evaluate check_1921ee1cca1e_45 f = .opposed ↔ Opposed check_1921ee1cca1e_45 f :=
  opposed_iff _ _
example : probes check_1921ee1cca1e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十三条（节选）　未经授权，红十字会基层组织不得以红十字会名义开展募捐和接受捐赠。
批准或同意等前提
-/
def check_ff18f64d3188_23 : Clause := .ban "未经授权" "红十字会基层组织" "以红十字会名义开展募捐和接受捐赠"
theorem rule_ff18f64d3188_23 (f : Key → Fact) :
    evaluate check_ff18f64d3188_23 f = .opposed ↔ Opposed check_ff18f64d3188_23 f :=
  opposed_iff _ _
example : probes check_ff18f64d3188_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第十条（节选）　设区的市、县(市)人民政府自然资源主管部门在土地出让或者划拨时，应当将绿色建筑建设指标纳入国有土地使用权出让合同或者国有土地划拨决定书。
阶段义务
-/
def check_604cbc00275b_10 : Clause := .duty "设区的市、县(市)人民政府自然资源主管部门在土地出让或者划拨时" "" "将绿色建筑建设指标纳入国有土地使用权出让合同或者国有土地划拨决定书"
theorem rule_604cbc00275b_10 (f : Key → Fact) :
    evaluate check_604cbc00275b_10 f = .opposed ↔ Opposed check_604cbc00275b_10 f :=
  opposed_iff _ _
example : probes check_604cbc00275b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第二十条（节选）　行政检查结束时，行政执法人员应当将行政检查的结果当场告知被检查人。
阶段义务
-/
def check_c7eb78371378_20 : Clause := .duty "行政检查结束时" "行政执法人员" "将行政检查的结果当场告知被检查人"
theorem rule_c7eb78371378_20 (f : Key → Fact) :
    evaluate check_c7eb78371378_20 f = .opposed ↔ Opposed check_c7eb78371378_20 f :=
  opposed_iff _ _
example : probes check_c7eb78371378_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十一条（节选）　公安机关和国家安全机关查处违法犯罪行为时，互联网服务提供者和联网使用单位应当如实提供有关信息、资料、数据文件和原始记录。
阶段义务
-/
def check_8412fa87a1a9_11 : Clause := .duty "公安机关和国家安全机关查处违法犯罪行为时" "互联网服务提供者和联网使用单位" "如实提供有关信息、资料、数据文件和原始记录"
theorem rule_8412fa87a1a9_11 (f : Key → Fact) :
    evaluate check_8412fa87a1a9_11 f = .opposed ↔ Opposed check_8412fa87a1a9_11 f :=
  opposed_iff _ _
example : probes check_8412fa87a1a9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第十六条（节选）　计算机信息系统运营、使用单位在计算机信息系统建设前，应当根据国家规定确定信息系统安全保护等级。
阶段义务
-/
def check_8412fa87a1a9_16 : Clause := .duty "计算机信息系统运营、使用单位在计算机信息系统建设前" "" "根据国家规定确定信息系统安全保护等级"
theorem rule_8412fa87a1a9_16 (f : Key → Fact) :
    evaluate check_8412fa87a1a9_16 f = .opposed ↔ Opposed check_8412fa87a1a9_16 f :=
  opposed_iff _ _
example : probes check_8412fa87a1a9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第十四条（节选）　货运经营者在承接法律、行政法规规定限运、凭证运输的货物时，应当查验并确认有关手续齐全有效后方可运输。
阶段义务
-/
def check_299b4f41a4cb_14 : Clause := .duty "货运经营者在承接法律、行政法规规定限运、凭证运输的货物时" "" "查验并确认有关手续齐全有效后方可运输"
theorem rule_299b4f41a4cb_14 (f : Key → Fact) :
    evaluate check_299b4f41a4cb_14 f = .opposed ↔ Opposed check_299b4f41a4cb_14 f :=
  opposed_iff _ _
example : probes check_299b4f41a4cb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十一条（节选）　信报箱设置、维护和更换期间，产权单位或者其委托的物业管理单位应当为邮政企业投递邮件提供便利。
阶段义务
-/
def check_0a109722ec7b_11 : Clause := .duty "信报箱设置、维护和更换期间" "产权单位或者其委托的物业管理单位" "为邮政企业投递邮件提供便利"
theorem rule_0a109722ec7b_11 (f : Key → Fact) :
    evaluate check_0a109722ec7b_11 f = .opposed ↔ Opposed check_0a109722ec7b_11 f :=
  opposed_iff _ _
example : probes check_0a109722ec7b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十八条（节选）　带有邮政专用标志的车辆通过检查站、桥梁、高速公路收费站时，应当优先通行。
阶段义务
-/
def check_0a109722ec7b_18 : Clause := .duty "带有邮政专用标志的车辆通过检查站、桥梁、高速公路收费站时" "" "优先通行"
theorem rule_0a109722ec7b_18 (f : Key → Fact) :
    evaluate check_0a109722ec7b_18 f = .opposed ↔ Opposed check_0a109722ec7b_18 f :=
  opposed_iff _ _
example : probes check_0a109722ec7b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十条（节选）　审查结果报告经大会主席团通过后，应当印发本级人大代表。
阶段义务
-/
def check_b4b156ea0d40_20 : Clause := .duty "审查结果报告经大会主席团通过后" "" "印发本级人大代表"
theorem rule_b4b156ea0d40_20 (f : Key → Fact) :
    evaluate check_b4b156ea0d40_20 f = .opposed ↔ Opposed check_b4b156ea0d40_20 f :=
  opposed_iff _ _
example : probes check_b4b156ea0d40_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第四十二条（节选）　县级以上人民政府在提请本级人民代表大会常务委员会审查和批准本级决算草案时，应当提出审计部门对预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_b4b156ea0d40_42 : Clause := .duty "县级以上人民政府在提请本级人民代表大会常务委员会审查和批准本级决算草案时" "" "提出审计部门对预算执行和其他财政收支的审计工作报告"
theorem rule_b4b156ea0d40_42 (f : Key → Fact) :
    evaluate check_b4b156ea0d40_42 f = .opposed ↔ Opposed check_b4b156ea0d40_42 f :=
  opposed_iff _ _
example : probes check_b4b156ea0d40_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第十八条（节选）　建设、金融、医药卫生、教育和政府采购等领域在公开招标时，招标单位应当对投标单位进行行贿犯罪档案查询。
阶段义务
-/
def check_cbf45a24c78a_18 : Clause := .duty "建设、金融、医药卫生、教育和政府采购等领域在公开招标时" "招标单位" "对投标单位进行行贿犯罪档案查询"
theorem rule_cbf45a24c78a_18 (f : Key → Fact) :
    evaluate check_cbf45a24c78a_18 f = .opposed ↔ Opposed check_cbf45a24c78a_18 f :=
  opposed_iff _ _
example : probes check_cbf45a24c78a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十三条（节选）　风景名胜区的设立经过批准并公布后，风景名胜区管理机构应当按照批准的范围设立界碑并设置标志和路标、安全警示等标牌。
阶段义务
-/
def check_3b799e172a21_13 : Clause := .duty "风景名胜区的设立经过批准并公布后" "风景名胜区管理机构" "按照批准的范围设立界碑并设置标志和路标、安全警示等标牌"
theorem rule_3b799e172a21_13 (f : Key → Fact) :
    evaluate check_3b799e172a21_13 f = .opposed ↔ Opposed check_3b799e172a21_13 f :=
  opposed_iff _ _
example : probes check_3b799e172a21_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十三条（节选）　未经省人民政府交通运输主管部门批准，不得在高速公路用地范围内设置非公路标志。
批准或同意等前提
-/
def check_bc3d1024eb4a_33 : Clause := .ban "未经省人民政府交通运输主管部门批准" "" "在高速公路用地范围内设置非公路标志"
theorem rule_bc3d1024eb4a_33 (f : Key → Fact) :
    evaluate check_bc3d1024eb4a_33 f = .opposed ↔ Opposed check_bc3d1024eb4a_33 f :=
  opposed_iff _ _
example : probes check_bc3d1024eb4a_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
