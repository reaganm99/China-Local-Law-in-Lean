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

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十条（节选）　未经省人民政府同意并报国务院批准，任何单位和个人不得占用延安革命遗址。
批准或同意等前提
-/
def check_da67c7d32c61_10 : Clause := .ban "未经省人民政府同意并报国务院批准" "任何单位和个人" "占用延安革命遗址"
theorem rule_da67c7d32c61_10 (f : Key → Fact) :
    evaluate check_da67c7d32c61_10 f = .opposed ↔ Opposed check_da67c7d32c61_10 f :=
  opposed_iff _ _
example : probes check_da67c7d32c61_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十条（节选）　工程竣工时，应当经审批机关验收。
阶段义务
-/
def check_da67c7d32c61_20 : Clause := .duty "工程竣工时" "" "经审批机关验收"
theorem rule_da67c7d32c61_20 (f : Key → Fact) :
    evaluate check_da67c7d32c61_20 f = .opposed ↔ Opposed check_da67c7d32c61_20 f :=
  opposed_iff _ _
example : probes check_da67c7d32c61_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第三十九条（节选）　企业事业单位在从事技术开发、进出口贸易或者以专利权作价出资以及设立合资或者合作企业前，应当自行或者委托专利中介服务机构开展相关的专利检索和评估。
阶段义务
-/
def check_f7f5119d8a14_39 : Clause := .duty "企业事业单位在从事技术开发、进出口贸易或者以专利权作价出资以及设立合资或者合作企业前" "" "自行或者委托专利中介服务机构开展相关的专利检索和评估"
theorem rule_f7f5119d8a14_39 (f : Key → Fact) :
    evaluate check_f7f5119d8a14_39 f = .opposed ↔ Opposed check_f7f5119d8a14_39 f :=
  opposed_iff _ _
example : probes check_f7f5119d8a14_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第五十四条（节选）　管理专利工作的部门、负责专利执法的部门作出二万元以上处罚决定或者没收与罚款数额相当的违法所得时，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_f7f5119d8a14_54 : Clause := .duty "管理专利工作的部门、负责专利执法的部门作出二万元以上处罚决定或者没收与罚款数额相当的违法所得时" "" "告知当事人有要求举行听证的权利"
theorem rule_f7f5119d8a14_54 (f : Key → Fact) :
    evaluate check_f7f5119d8a14_54 f = .opposed ↔ Opposed check_f7f5119d8a14_54 f :=
  opposed_iff _ _
example : probes check_f7f5119d8a14_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第二十四条（节选）　未经审查批准，不得发布。
批准或同意等前提
-/
def check_c552c996af78_24 : Clause := .ban "未经审查批准" "" "发布"
theorem rule_c552c996af78_24 (f : Key → Fact) :
    evaluate check_c552c996af78_24 f = .opposed ↔ Opposed check_c552c996af78_24 f :=
  opposed_iff _ _
example : probes check_c552c996af78_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十四条（节选）　在确定中医医疗服务收费项目和标准时，应当征求中医药专家的意见。
阶段义务
-/
def check_c552c996af78_54 : Clause := .duty "在确定中医医疗服务收费项目和标准时" "" "征求中医药专家的意见"
theorem rule_c552c996af78_54 (f : Key → Fact) :
    evaluate check_c552c996af78_54 f = .opposed ↔ Opposed check_c552c996af78_54 f :=
  opposed_iff _ _
example : probes check_c552c996af78_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十九条（节选）　在本级人民代表大会未决定接受辞职前，不得离职。
阶段禁止
-/
def check_3a51a5bc3d4f_19 : Clause := .ban "在本级人民代表大会未决定接受辞职前" "" "离职"
theorem rule_3a51a5bc3d4f_19 (f : Key → Fact) :
    evaluate check_3a51a5bc3d4f_19 f = .opposed ↔ Opposed check_3a51a5bc3d4f_19 f :=
  opposed_iff _ _
example : probes check_3a51a5bc3d4f_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十二条（节选）　产品生产者印制名优标志、认证标志和其他含有产品质量指标的印刷品时，应当提供相关的证明文件。
阶段义务
-/
def check_e3da6f85d14c_22 : Clause := .duty "产品生产者印制名优标志、认证标志和其他含有产品质量指标的印刷品时" "" "提供相关的证明文件"
theorem rule_e3da6f85d14c_22 (f : Key → Fact) :
    evaluate check_e3da6f85d14c_22 f = .opposed ↔ Opposed check_e3da6f85d14c_22 f :=
  opposed_iff _ _
example : probes check_e3da6f85d14c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十一条（节选）　新的一届省人民政府领导人员依法选举产生后，应当在两个月内提请省人民代表大会常务委员会重新任命省人民政府秘书长、厅长、委员会主任。
阶段义务
-/
def check_c57462ae784f_11 : Clause := .duty "新的一届省人民政府领导人员依法选举产生后" "" "在两个月内提请省人民代表大会常务委员会重新任命省人民政府秘书长、厅长、委员会主任"
theorem rule_c57462ae784f_11 (f : Key → Fact) :
    evaluate check_c57462ae784f_11 f = .opposed ↔ Opposed check_c57462ae784f_11 f :=
  opposed_iff _ _
example : probes check_c57462ae784f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十七条（节选）　常务委员会审议任免事项时，提请人或者有关部门负责人应当到会介绍情况、回答询问。
阶段义务
-/
def check_c57462ae784f_17 : Clause := .duty "常务委员会审议任免事项时" "提请人或者有关部门负责人" "到会介绍情况、回答询问"
theorem rule_c57462ae784f_17 (f : Key → Fact) :
    evaluate check_c57462ae784f_17 f = .opposed ↔ Opposed check_c57462ae784f_17 f :=
  opposed_iff _ _
example : probes check_c57462ae784f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十条（节选）　会议期间，不得无故退席。
阶段禁止
-/
def check_91fc532e592d_10 : Clause := .ban "会议期间" "" "无故退席"
theorem rule_91fc532e592d_10 (f : Key → Fact) :
    evaluate check_91fc532e592d_10 f = .opposed ↔ Opposed check_91fc532e592d_10 f :=
  opposed_iff _ _
example : probes check_91fc532e592d_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十一条（节选）　常务委员会会议举行前，常务委员会组成人员应当就会议议题做好审议准备。
阶段义务
-/
def check_91fc532e592d_11 : Clause := .duty "常务委员会会议举行前" "常务委员会组成人员" "就会议议题做好审议准备"
theorem rule_91fc532e592d_11 (f : Key → Fact) :
    evaluate check_91fc532e592d_11 f = .opposed ↔ Opposed check_91fc532e592d_11 f :=
  opposed_iff _ _
example : probes check_91fc532e592d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十四条（节选）　分组会议或者联组会议审议议案和审查报批法规时，应当宣读议案内容、有关委员会审议审查报告和法制委员会对报批法规审查意见的报告。
阶段义务
-/
def check_52d9ef2a5f71_14 : Clause := .duty "分组会议或者联组会议审议议案和审查报批法规时" "" "宣读议案内容、有关委员会审议审查报告和法制委员会对报批法规审查意见的报告"
theorem rule_52d9ef2a5f71_14 (f : Key → Fact) :
    evaluate check_52d9ef2a5f71_14 f = .opposed ↔ Opposed check_52d9ef2a5f71_14 f :=
  opposed_iff _ _
example : probes check_52d9ef2a5f71_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十九条（节选）　财政经济委员会进行初步审查前，应当将本年度财政预算草案的初步方案及上一年度预算执行情况的主要内容送常务委员会预算工作委员会预先审查。
阶段义务
-/
def check_39dd36ea59f5_29 : Clause := .duty "财政经济委员会进行初步审查前" "" "将本年度财政预算草案的初步方案及上一年度预算执行情况的主要内容送常务委员会预算工作委员会预先审查"
theorem rule_39dd36ea59f5_29 (f : Key → Fact) :
    evaluate check_39dd36ea59f5_29 f = .opposed ↔ Opposed check_39dd36ea59f5_29 f :=
  opposed_iff _ _
example : probes check_39dd36ea59f5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第三十三条（节选）　省人民政府做出采取价格干预措施的决定后，应当及时向社会公告实施价格干预措施的地域范围、商品或者服务品种和具体措施。
阶段义务
-/
def check_1a4f310e09fc_33 : Clause := .duty "省人民政府做出采取价格干预措施的决定后" "" "及时向社会公告实施价格干预措施的地域范围、商品或者服务品种和具体措施"
theorem rule_1a4f310e09fc_33 (f : Key → Fact) :
    evaluate check_1a4f310e09fc_33 f = .opposed ↔ Opposed check_1a4f310e09fc_33 f :=
  opposed_iff _ _
example : probes check_1a4f310e09fc_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第二十条（节选）　体育行政管理部门及其工作人员在进行行政处罚时，必须依照法律、法规的规定执行。
阶段义务
-/
def check_cbecf423e4da_20 : Clause := .duty "体育行政管理部门及其工作人员在进行行政处罚时" "" "依照法律、法规的规定执行"
theorem rule_cbecf423e4da_20 (f : Key → Fact) :
    evaluate check_cbecf423e4da_20 f = .opposed ↔ Opposed check_cbecf423e4da_20 f :=
  opposed_iff _ _
example : probes check_cbecf423e4da_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十六条（节选）　保健用品经营者购进保健用品时，应当索取加盖原件持有者印章的保健用品生产批准证明文件、质量标准的复印件。
阶段义务
-/
def check_96f5d98f296a_26 : Clause := .duty "保健用品经营者购进保健用品时" "" "索取加盖原件持有者印章的保健用品生产批准证明文件、质量标准的复印件"
theorem rule_96f5d98f296a_26 (f : Key → Fact) :
    evaluate check_96f5d98f296a_26 f = .opposed ↔ Opposed check_96f5d98f296a_26 f :=
  opposed_iff _ _
example : probes check_96f5d98f296a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十四条（节选）　食品药品监督管理部门抽取样品和索取有关资料时，有关单位、人员不得拒绝或者隐瞒。
阶段禁止
-/
def check_96f5d98f296a_34 : Clause := .ban "食品药品监督管理部门抽取样品和索取有关资料时" "有关单位、人员" "拒绝或者隐瞒"
theorem rule_96f5d98f296a_34 (f : Key → Fact) :
    evaluate check_96f5d98f296a_34 f = .opposed ↔ Opposed check_96f5d98f296a_34 f :=
  opposed_iff _ _
example : probes check_96f5d98f296a_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十九条（节选）　未经本人书面同意，公共信用信息工作机构不得征集个人收入、存款、纳税数额、有价证券、不动产的信息。
批准或同意等前提
-/
def check_dc5012fa6e24_19 : Clause := .ban "未经本人书面同意" "公共信用信息工作机构" "征集个人收入、存款、纳税数额、有价证券、不动产的信息"
theorem rule_dc5012fa6e24_19 (f : Key → Fact) :
    evaluate check_dc5012fa6e24_19 f = .opposed ↔ Opposed check_dc5012fa6e24_19 f :=
  opposed_iff _ _
example : probes check_dc5012fa6e24_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十三条（节选）　公路管理机构接到人民政府的处理意见后，应当按照公路工程技术标准进行排查和处置。
阶段义务
-/
def check_d932bb9df816_43 : Clause := .duty "公路管理机构接到人民政府的处理意见后" "" "按照公路工程技术标准进行排查和处置"
theorem rule_d932bb9df816_43 (f : Key → Fact) :
    evaluate check_d932bb9df816_43 f = .opposed ↔ Opposed check_d932bb9df816_43 f :=
  opposed_iff _ _
example : probes check_d932bb9df816_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十九条（节选）　换发农业机械驾驶证时，农业农村主管部门应当对农业机械驾驶证进行审验。
阶段义务
-/
def check_711a5c838513_19 : Clause := .duty "换发农业机械驾驶证时" "农业农村主管部门" "对农业机械驾驶证进行审验"
theorem rule_711a5c838513_19 (f : Key → Fact) :
    evaluate check_711a5c838513_19 f = .opposed ↔ Opposed check_711a5c838513_19 f :=
  opposed_iff _ _
example : probes check_711a5c838513_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第四条（节选）　审计机关依法对国家建设项目实施审计监督时，有关单位和个人应当予以协助配合。
阶段义务
-/
def check_17f1625481ff_4 : Clause := .duty "审计机关依法对国家建设项目实施审计监督时" "有关单位和个人" "予以协助配合"
theorem rule_17f1625481ff_4 (f : Key → Fact) :
    evaluate check_17f1625481ff_4 f = .opposed ↔ Opposed check_17f1625481ff_4 f :=
  opposed_iff _ _
example : probes check_17f1625481ff_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十二条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_83bf6fcfef56_32 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_83bf6fcfef56_32 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_32 f = .opposed ↔ Opposed check_83bf6fcfef56_32 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十二条（节选）　向省人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_83bf6fcfef56_52 : Clause := .duty "向省人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_83bf6fcfef56_52 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_52 f = .opposed ↔ Opposed check_83bf6fcfef56_52 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第五十九条（节选）　省地方性法规修改后，应当公布新的法规文本。
阶段义务
-/
def check_83bf6fcfef56_59 : Clause := .duty "省地方性法规修改后" "" "公布新的法规文本"
theorem rule_83bf6fcfef56_59 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_59 f = .opposed ↔ Opposed check_83bf6fcfef56_59 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十四条（节选）　省人民代表大会及其常务委员会制定或者修改的省地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_83bf6fcfef56_64 : Clause := .duty "省人民代表大会及其常务委员会制定或者修改的省地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_83bf6fcfef56_64 (f : Key → Fact) :
    evaluate check_83bf6fcfef56_64 f = .opposed ↔ Opposed check_83bf6fcfef56_64 f :=
  opposed_iff _ _
example : probes check_83bf6fcfef56_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十七条（节选）　突发性地质灾害应急预案编制后，各级人民政府、防护重点单位应当定期组织演练、评估和适时修订。
阶段义务
-/
def check_370b732889c7_27 : Clause := .duty "突发性地质灾害应急预案编制后" "各级人民政府、防护重点单位" "定期组织演练、评估和适时修订"
theorem rule_370b732889c7_27 (f : Key → Fact) :
    evaluate check_370b732889c7_27 f = .opposed ↔ Opposed check_370b732889c7_27 f :=
  opposed_iff _ _
example : probes check_370b732889c7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十三条（节选）　城乡供水工程竣工验收合格后，建设单位应当在三个月内将工程档案资料移交城乡建设档案机构并向当地供水行政主管部门备案。
阶段义务
-/
def check_d676c5667999_13 : Clause := .duty "城乡供水工程竣工验收合格后" "建设单位" "在三个月内将工程档案资料移交城乡建设档案机构并向当地供水行政主管部门备案"
theorem rule_d676c5667999_13 (f : Key → Fact) :
    evaluate check_d676c5667999_13 f = .opposed ↔ Opposed check_d676c5667999_13 f :=
  opposed_iff _ _
example : probes check_d676c5667999_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第二十二条（节选）　未经供水单位的同意，任何单位和个人不得在城镇公共供水管道、乡村集中供水管道上连接取水设施。
批准或同意等前提
-/
def check_d676c5667999_22 : Clause := .ban "未经供水单位的同意" "任何单位和个人" "在城镇公共供水管道、乡村集中供水管道上连接取水设施"
theorem rule_d676c5667999_22 (f : Key → Fact) :
    evaluate check_d676c5667999_22 f = .opposed ↔ Opposed check_d676c5667999_22 f :=
  opposed_iff _ _
example : probes check_d676c5667999_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十一条（节选）　省域城镇体系规划、城乡一体化建设规划、城市总体规划、县人民政府所在地镇的总体规划在报送审批前，应当先经本级人民代表大会常务委员会审议。
阶段义务
-/
def check_ec7ce2025d74_21 : Clause := .duty "省域城镇体系规划、城乡一体化建设规划、城市总体规划、县人民政府所在地镇的总体规划在报送审批前" "" "先经本级人民代表大会常务委员会审议"
theorem rule_ec7ce2025d74_21 (f : Key → Fact) :
    evaluate check_ec7ce2025d74_21 f = .opposed ↔ Opposed check_ec7ce2025d74_21 f :=
  opposed_iff _ _
example : probes check_ec7ce2025d74_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十四条（节选）　省人民政府、设区的市人民政府在批准区域性城镇体系规划前，应当征求本级人民代表大会常务委员会的意见。
阶段义务
-/
def check_ec7ce2025d74_24 : Clause := .duty "省人民政府、设区的市人民政府在批准区域性城镇体系规划前" "" "征求本级人民代表大会常务委员会的意见"
theorem rule_ec7ce2025d74_24 (f : Key → Fact) :
    evaluate check_ec7ce2025d74_24 f = .opposed ↔ Opposed check_ec7ce2025d74_24 f :=
  opposed_iff _ _
example : probes check_ec7ce2025d74_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十七条（节选）　城市公共空间主管部门在审查公共停车场和专用停车场建设工程的规划方案和初步设计方案时，应当征求公安交通管理部门的意见。
阶段义务
-/
def check_36bb073df22f_27 : Clause := .duty "城市公共空间主管部门在审查公共停车场和专用停车场建设工程的规划方案和初步设计方案时" "" "征求公安交通管理部门的意见"
theorem rule_36bb073df22f_27 (f : Key → Fact) :
    evaluate check_36bb073df22f_27 f = .opposed ↔ Opposed check_36bb073df22f_27 f :=
  opposed_iff _ _
example : probes check_36bb073df22f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十一条（节选）　公共停车场投入使用后，不得擅自停止使用或者改作他用。
阶段禁止
-/
def check_36bb073df22f_31 : Clause := .ban "公共停车场投入使用后" "" "擅自停止使用或者改作他用"
theorem rule_36bb073df22f_31 (f : Key → Fact) :
    evaluate check_36bb073df22f_31 f = .opposed ↔ Opposed check_36bb073df22f_31 f :=
  opposed_iff _ _
example : probes check_36bb073df22f_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十五条（节选）　建设单位申请办理地下管线建设工程规划许可证时，应当向所在地城乡规划主管部门报送地下管线现状资料。
阶段义务
-/
def check_9243aba48f93_15 : Clause := .duty "建设单位申请办理地下管线建设工程规划许可证时" "" "向所在地城乡规划主管部门报送地下管线现状资料"
theorem rule_9243aba48f93_15 (f : Key → Fact) :
    evaluate check_9243aba48f93_15 f = .opposed ↔ Opposed check_9243aba48f93_15 f :=
  opposed_iff _ _
example : probes check_9243aba48f93_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十二条（节选）　新建、改建、扩建城市道路时，道路建设单位应当按照规划要求为地下管线预埋横穿道路的管道。
阶段义务
-/
def check_9243aba48f93_22 : Clause := .duty "新建、改建、扩建城市道路时" "道路建设单位" "按照规划要求为地下管线预埋横穿道路的管道"
theorem rule_9243aba48f93_22 (f : Key → Fact) :
    evaluate check_9243aba48f93_22 f = .opposed ↔ Opposed check_9243aba48f93_22 f :=
  opposed_iff _ _
example : probes check_9243aba48f93_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十七条（节选）　地下管线工程开工前，建设单位应当到城市城建档案管理机构办理地下管线工程建档手续。
阶段义务
-/
def check_9243aba48f93_47 : Clause := .duty "地下管线工程开工前" "建设单位" "到城市城建档案管理机构办理地下管线工程建档手续"
theorem rule_9243aba48f93_47 (f : Key → Fact) :
    evaluate check_9243aba48f93_47 f = .opposed ↔ Opposed check_9243aba48f93_47 f :=
  opposed_iff _ _
example : probes check_9243aba48f93_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第十九条（节选）　天然林保护重点区域确定后，不得随意调整。
阶段禁止
-/
def check_06f6b2a2872b_19 : Clause := .ban "天然林保护重点区域确定后" "" "随意调整"
theorem rule_06f6b2a2872b_19 (f : Key → Fact) :
    evaluate check_06f6b2a2872b_19 f = .opposed ↔ Opposed check_06f6b2a2872b_19 f :=
  opposed_iff _ _
example : probes check_06f6b2a2872b_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十条（节选）　发生紧急情况时，应当立即报告负有安全生产监督管理职责的部门。
阶段义务
-/
def check_a97f9804cb12_20 : Clause := .duty "发生紧急情况时" "" "立即报告负有安全生产监督管理职责的部门"
theorem rule_a97f9804cb12_20 (f : Key → Fact) :
    evaluate check_a97f9804cb12_20 f = .opposed ↔ Opposed check_a97f9804cb12_20 f :=
  opposed_iff _ _
example : probes check_a97f9804cb12_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第四十八条（节选）　居民委员会、村民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时，应当及时向所在地乡镇人民政府、街道办事处或者有关部门报告并协助查处。
阶段义务
-/
def check_a97f9804cb12_48 : Clause := .duty "居民委员会、村民委员会发现其所在区域内的生产经营单位存在事故隐患或者安全生产违法行为时" "" "及时向所在地乡镇人民政府、街道办事处或者有关部门报告并协助查处"
theorem rule_a97f9804cb12_48 (f : Key → Fact) :
    evaluate check_a97f9804cb12_48 f = .opposed ↔ Opposed check_a97f9804cb12_48 f :=
  opposed_iff _ _
example : probes check_a97f9804cb12_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十七条（节选）　宗教院校建成后，应当按照国家有关规定经审核验收合格方可挂牌和招生。
阶段义务
-/
def check_c35710361adb_27 : Clause := .duty "宗教院校建成后" "" "按照国家有关规定经审核验收合格方可挂牌和招生"
theorem rule_c35710361adb_27 (f : Key → Fact) :
    evaluate check_c35710361adb_27 f = .opposed ↔ Opposed check_c35710361adb_27 f :=
  opposed_iff _ _
example : probes check_c35710361adb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十九条（节选）　宗教院校学员毕业后，应当报当地县级宗教事务行政管理部门备案。
阶段义务
-/
def check_c35710361adb_29 : Clause := .duty "宗教院校学员毕业后" "" "报当地县级宗教事务行政管理部门备案"
theorem rule_c35710361adb_29 (f : Key → Fact) :
    evaluate check_c35710361adb_29 f = .opposed ↔ Opposed check_c35710361adb_29 f :=
  opposed_iff _ _
example : probes check_c35710361adb_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十三条（节选）　结合地面建筑修建的防空地下室或者单位的人民防空工程平时使用、变更使用时，应当向县级以上人民政府人民防空主管部门备案。
阶段义务
-/
def check_b125842349c3_13 : Clause := .duty "结合地面建筑修建的防空地下室或者单位的人民防空工程平时使用、变更使用时" "" "向县级以上人民政府人民防空主管部门备案"
theorem rule_b125842349c3_13 (f : Key → Fact) :
    evaluate check_b125842349c3_13 f = .opposed ↔ Opposed check_b125842349c3_13 f :=
  opposed_iff _ _
example : probes check_b125842349c3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第三十一条（节选）　县级以上人民政府人民防空主管部门进行行政处罚时，必须依照《中华人民共和国行政处罚法》的有关规定执行。
阶段义务
-/
def check_b125842349c3_31 : Clause := .duty "县级以上人民政府人民防空主管部门进行行政处罚时" "" "依照《中华人民共和国行政处罚法》的有关规定执行"
theorem rule_b125842349c3_31 (f : Key → Fact) :
    evaluate check_b125842349c3_31 f = .opposed ↔ Opposed check_b125842349c3_31 f :=
  opposed_iff _ _
example : probes check_b125842349c3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第十四条（节选）　各级人民政府接到动物疫情预警后，应当及时采取预防、控制措施。
阶段义务
-/
def check_ea4629deffd2_14 : Clause := .duty "各级人民政府接到动物疫情预警后" "" "及时采取预防、控制措施"
theorem rule_ea4629deffd2_14 (f : Key → Fact) :
    evaluate check_ea4629deffd2_14 f = .opposed ↔ Opposed check_ea4629deffd2_14 f :=
  opposed_iff _ _
example : probes check_ea4629deffd2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第四十条（节选）　有关部门或者单位接到投诉、举报后，应当及时予以处置。
阶段义务
-/
def check_14f4b20b85f3_40 : Clause := .duty "有关部门或者单位接到投诉、举报后" "" "及时予以处置"
theorem rule_14f4b20b85f3_40 (f : Key → Fact) :
    evaluate check_14f4b20b85f3_40 f = .opposed ↔ Opposed check_14f4b20b85f3_40 f :=
  opposed_iff _ _
example : probes check_14f4b20b85f3_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十七条（节选）　归侨、侨眷因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况出境时，公安机关应当根据申请人提供的有效证明优先办理。
阶段义务
-/
def check_00cac4a9806e_17 : Clause := .duty "归侨、侨眷因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况出境时" "公安机关" "根据申请人提供的有效证明优先办理"
theorem rule_00cac4a9806e_17 (f : Key → Fact) :
    evaluate check_00cac4a9806e_17 f = .opposed ↔ Opposed check_00cac4a9806e_17 f :=
  opposed_iff _ _
example : probes check_00cac4a9806e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第二十条（节选）　有关主管部门在处理涉侨案件过程中，应当加强与侨务工作机构的沟通。
阶段义务
-/
def check_00cac4a9806e_20 : Clause := .duty "有关主管部门在处理涉侨案件过程中" "" "加强与侨务工作机构的沟通"
theorem rule_00cac4a9806e_20 (f : Key → Fact) :
    evaluate check_00cac4a9806e_20 f = .opposed ↔ Opposed check_00cac4a9806e_20 f :=
  opposed_iff _ _
example : probes check_00cac4a9806e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十九条（节选）　招标公告、投标邀请书所载事项发生变更时，招标人应当在原发布招标公告的媒体上发布变更公告或者书面通知被邀请人。
阶段义务
-/
def check_cea0dbc5abea_29 : Clause := .duty "招标公告、投标邀请书所载事项发生变更时" "招标人" "在原发布招标公告的媒体上发布变更公告或者书面通知被邀请人"
theorem rule_cea0dbc5abea_29 (f : Key → Fact) :
    evaluate check_cea0dbc5abea_29 f = .opposed ↔ Opposed check_cea0dbc5abea_29 f :=
  opposed_iff _ _
example : probes check_cea0dbc5abea_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十三条（节选）　电视或者视频采访受侵害未成年人时，应当对面部进行技术处理。
阶段义务
-/
def check_22c5cd8c48b6_33 : Clause := .duty "电视或者视频采访受侵害未成年人时" "" "对面部进行技术处理"
theorem rule_22c5cd8c48b6_33 (f : Key → Fact) :
    evaluate check_22c5cd8c48b6_33 f = .opposed ↔ Opposed check_22c5cd8c48b6_33 f :=
  opposed_iff _ _
example : probes check_22c5cd8c48b6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十三条（节选）　因城市建设规划拆迁残疾人房屋时，应当本着方便残疾人生活的原则给予照顾。
阶段义务
-/
def check_bed25dc007e5_43 : Clause := .duty "因城市建设规划拆迁残疾人房屋时" "" "本着方便残疾人生活的原则给予照顾"
theorem rule_bed25dc007e5_43 (f : Key → Fact) :
    evaluate check_bed25dc007e5_43 f = .opposed ↔ Opposed check_bed25dc007e5_43 f :=
  opposed_iff _ _
example : probes check_bed25dc007e5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十一条（节选）　经批准的规划需要修改时，应当按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_c8ac1cd755d4_11 : Clause := .duty "经批准的规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_c8ac1cd755d4_11 (f : Key → Fact) :
    evaluate check_c8ac1cd755d4_11 f = .opposed ↔ Opposed check_c8ac1cd755d4_11 f :=
  opposed_iff _ _
example : probes check_c8ac1cd755d4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第五条（节选）　渔业行政执法人员在行政执法时，应当统一着装、佩戴标志、出示行政执法证件。
阶段义务
-/
def check_94e5dbdee1f6_5 : Clause := .duty "渔业行政执法人员在行政执法时" "" "统一着装、佩戴标志、出示行政执法证件"
theorem rule_94e5dbdee1f6_5 (f : Key → Fact) :
    evaluate check_94e5dbdee1f6_5 f = .opposed ↔ Opposed check_94e5dbdee1f6_5 f :=
  opposed_iff _ _
example : probes check_94e5dbdee1f6_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十二条（节选）　在危险源、危险区域进行检查、排查时，相关单位和个人应当予以配合。
阶段义务
-/
def check_8aee92e0b832_32 : Clause := .duty "在危险源、危险区域进行检查、排查时" "相关单位和个人" "予以配合"
theorem rule_8aee92e0b832_32 (f : Key → Fact) :
    evaluate check_8aee92e0b832_32 f = .opposed ↔ Opposed check_8aee92e0b832_32 f :=
  opposed_iff _ _
example : probes check_8aee92e0b832_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十四条（节选）　〔应急救援保障〕处置突发事件期间，铁路、公路、航空、水路等相关运输单位应当确保救援人员和物资、设备优先运输、通行。
阶段义务
-/
def check_8aee92e0b832_44 : Clause := .duty "〔应急救援保障〕处置突发事件期间" "铁路、公路、航空、水路等相关运输单位" "确保救援人员和物资、设备优先运输、通行"
theorem rule_8aee92e0b832_44 (f : Key → Fact) :
    evaluate check_8aee92e0b832_44 f = .opposed ↔ Opposed check_8aee92e0b832_44 f :=
  opposed_iff _ _
example : probes check_8aee92e0b832_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第七条（节选）　统计人员调离时，应当及时补充。
阶段义务
-/
def check_6130e969ab9d_7 : Clause := .duty "统计人员调离时" "" "及时补充"
theorem rule_6130e969ab9d_7 (f : Key → Fact) :
    evaluate check_6130e969ab9d_7 f = .opposed ↔ Opposed check_6130e969ab9d_7 f :=
  opposed_iff _ _
example : probes check_6130e969ab9d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十一条（节选）　未经县级以上草原行政主管部门同意，任何单位和个人不得擅自在草原上从事挖药材、搂发菜、勘探等活动。
批准或同意等前提
-/
def check_f7d01ea47b07_41 : Clause := .ban "未经县级以上草原行政主管部门同意" "任何单位和个人" "擅自在草原上从事挖药材、搂发菜、勘探等活动"
theorem rule_f7d01ea47b07_41 (f : Key → Fact) :
    evaluate check_f7d01ea47b07_41 f = .opposed ↔ Opposed check_f7d01ea47b07_41 f :=
  opposed_iff _ _
example : probes check_f7d01ea47b07_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十六条（节选）　气温在0℃以下时，不得对路面进行洒水作业。
阶段禁止
-/
def check_d4eb0b0ee6bd_36 : Clause := .ban "气温在0℃以下时" "" "对路面进行洒水作业"
theorem rule_d4eb0b0ee6bd_36 (f : Key → Fact) :
    evaluate check_d4eb0b0ee6bd_36 f = .opposed ↔ Opposed check_d4eb0b0ee6bd_36 f :=
  opposed_iff _ _
example : probes check_d4eb0b0ee6bd_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第八条（节选）　县级以上林业行政主管部门、乡（镇）人民政府、街道办事处受理投诉、举报后，应当及时查处。
阶段义务
-/
def check_75cde207c4a6_8 : Clause := .duty "县级以上林业行政主管部门、乡（镇）人民政府、街道办事处受理投诉、举报后" "" "及时查处"
theorem rule_75cde207c4a6_8 (f : Key → Fact) :
    evaluate check_75cde207c4a6_8 f = .opposed ↔ Opposed check_75cde207c4a6_8 f :=
  opposed_iff _ _
example : probes check_75cde207c4a6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十五条（节选）　保护管理责任人变更时，应当到设区的市、县（市）负责建筑保护的部门办理保护管理责任转移手续。
阶段义务
-/
def check_08393770acca_15 : Clause := .duty "保护管理责任人变更时" "" "到设区的市、县（市）负责建筑保护的部门办理保护管理责任转移手续"
theorem rule_08393770acca_15 (f : Key → Fact) :
    evaluate check_08393770acca_15 f = .opposed ↔ Opposed check_08393770acca_15 f :=
  opposed_iff _ _
example : probes check_08393770acca_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十一条（节选）　建设单位在工程开工前，应当到住房和城乡建设主管部门办理施工许可证。
阶段义务
-/
def check_7e62a9b07b49_21 : Clause := .duty "建设单位在工程开工前" "" "到住房和城乡建设主管部门办理施工许可证"
theorem rule_7e62a9b07b49_21 (f : Key → Fact) :
    evaluate check_7e62a9b07b49_21 f = .opposed ↔ Opposed check_7e62a9b07b49_21 f :=
  opposed_iff _ _
example : probes check_7e62a9b07b49_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十二条（节选）　建设单位在开工前，应当向建设工程质量安全监督机构办理监督手续。
阶段义务
-/
def check_7e62a9b07b49_32 : Clause := .duty "建设单位在开工前" "" "向建设工程质量安全监督机构办理监督手续"
theorem rule_7e62a9b07b49_32 (f : Key → Fact) :
    evaluate check_7e62a9b07b49_32 f = .opposed ↔ Opposed check_7e62a9b07b49_32 f :=
  opposed_iff _ _
example : probes check_7e62a9b07b49_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十六条（节选）　建筑市场行政管理部门及其工作人员在进行行政处罚时，必须依照法律、法规的规定执行。
阶段义务
-/
def check_7e62a9b07b49_46 : Clause := .duty "建筑市场行政管理部门及其工作人员在进行行政处罚时" "" "依照法律、法规的规定执行"
theorem rule_7e62a9b07b49_46 (f : Key → Fact) :
    evaluate check_7e62a9b07b49_46 f = .opposed ↔ Opposed check_7e62a9b07b49_46 f :=
  opposed_iff _ _
example : probes check_7e62a9b07b49_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十条（节选）　建设工程竣工验收合格后，建设单位应当在十五日内将竣工验收备案表、建设工程竣工验收报告、施工单位签署的工程质量保修书等文件报工程所在地县级以上住房城乡建设行政主管部门备案。
阶段义务
-/
def check_942a65b11222_20 : Clause := .duty "建设工程竣工验收合格后" "建设单位" "在十五日内将竣工验收备案表、建设工程竣工验收报告、施工单位签署的工程质量保修书等文件报工程所在地县级以上住房城乡建设行政主管部门备案"
theorem rule_942a65b11222_20 (f : Key → Fact) :
    evaluate check_942a65b11222_20 f = .opposed ↔ Opposed check_942a65b11222_20 f :=
  opposed_iff _ _
example : probes check_942a65b11222_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十二条（节选）　施工单位在向建设单位提交工程竣工报告时，应当出具建设工程质量保修书。
阶段义务
-/
def check_942a65b11222_52 : Clause := .duty "施工单位在向建设单位提交工程竣工报告时" "" "出具建设工程质量保修书"
theorem rule_942a65b11222_52 (f : Key → Fact) :
    evaluate check_942a65b11222_52 f = .opposed ↔ Opposed check_942a65b11222_52 f :=
  opposed_iff _ _
example : probes check_942a65b11222_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十一条（节选）　新兵起运时，县级以上人民政府应当组织欢送。
阶段义务
-/
def check_bdb3d05b3392_31 : Clause := .duty "新兵起运时" "县级以上人民政府" "组织欢送"
theorem rule_bdb3d05b3392_31 (f : Key → Fact) :
    evaluate check_bdb3d05b3392_31 f = .opposed ↔ Opposed check_bdb3d05b3392_31 f :=
  opposed_iff _ _
example : probes check_bdb3d05b3392_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十三条（节选）　律师接受犯罪嫌疑人、被告人委托后，不得接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人。
阶段禁止
-/
def check_90dd1051502b_33 : Clause := .ban "律师接受犯罪嫌疑人、被告人委托后" "" "接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人"
theorem rule_90dd1051502b_33 (f : Key → Fact) :
    evaluate check_90dd1051502b_33 f = .opposed ↔ Opposed check_90dd1051502b_33 f :=
  opposed_iff _ _
example : probes check_90dd1051502b_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十三条（节选）　县级以上人民政府及其有关部门编制国民经济和社会发展规划、年度计划以及生态环境、科学技术、城乡建设、土地利用、矿产资源开发、区域发展等专项规划时，应当包括发展循环经济的内容。
阶段义务
-/
def check_3d8e0b707c23_13 : Clause := .duty "县级以上人民政府及其有关部门编制国民经济和社会发展规划、年度计划以及生态环境、科学技术、城乡建设、土地利用、矿产资源开发、区域发展等专项规划时" "" "包括发展循环经济的内容"
theorem rule_3d8e0b707c23_13 (f : Key → Fact) :
    evaluate check_3d8e0b707c23_13 f = .opposed ↔ Opposed check_3d8e0b707c23_13 f :=
  opposed_iff _ _
example : probes check_3d8e0b707c23_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十八条（节选）　有志愿服务需求的组织、个人向志愿服务组织提出申请时，应当告知需要志愿服务事项的完整信息和潜在风险。
阶段义务
-/
def check_9a8640773da2_18 : Clause := .duty "有志愿服务需求的组织、个人向志愿服务组织提出申请时" "" "告知需要志愿服务事项的完整信息和潜在风险"
theorem rule_9a8640773da2_18 (f : Key → Fact) :
    evaluate check_9a8640773da2_18 f = .opposed ↔ Opposed check_9a8640773da2_18 f :=
  opposed_iff _ _
example : probes check_9a8640773da2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十三条（节选）　志愿者参加志愿服务组织安排的志愿服务活动时，应当佩戴志愿服务标识。
阶段义务
-/
def check_9a8640773da2_23 : Clause := .duty "志愿者参加志愿服务组织安排的志愿服务活动时" "" "佩戴志愿服务标识"
theorem rule_9a8640773da2_23 (f : Key → Fact) :
    evaluate check_9a8640773da2_23 f = .opposed ↔ Opposed check_9a8640773da2_23 f :=
  opposed_iff _ _
example : probes check_9a8640773da2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十五条（节选）　志愿服务组织和志愿者在参与应急救援志愿服务时，应当接受当地人民政府及其指定的志愿服务组织的统一指挥和管理。
阶段义务
-/
def check_9a8640773da2_25 : Clause := .duty "志愿服务组织和志愿者在参与应急救援志愿服务时" "" "接受当地人民政府及其指定的志愿服务组织的统一指挥和管理"
theorem rule_9a8640773da2_25 (f : Key → Fact) :
    evaluate check_9a8640773da2_25 f = .opposed ↔ Opposed check_9a8640773da2_25 f :=
  opposed_iff _ _
example : probes check_9a8640773da2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十条（节选）　在发生重大自然灾害等紧急情况时，省无线电主管部门及其派出机构应当配合政府及应急管理部门做好无线电频率保障。
阶段义务
-/
def check_7b73e7fdc556_30 : Clause := .duty "在发生重大自然灾害等紧急情况时" "省无线电主管部门及其派出机构" "配合政府及应急管理部门做好无线电频率保障"
theorem rule_7b73e7fdc556_30 (f : Key → Fact) :
    evaluate check_7b73e7fdc556_30 f = .opposed ↔ Opposed check_7b73e7fdc556_30 f :=
  opposed_iff _ _
example : probes check_7b73e7fdc556_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第三十四条（节选）　障碍消除后，应当及时组织投票选举。
阶段义务
-/
def check_9aa1d2537adf_34 : Clause := .duty "障碍消除后" "" "及时组织投票选举"
theorem rule_9aa1d2537adf_34 (f : Key → Fact) :
    evaluate check_9aa1d2537adf_34 f = .opposed ↔ Opposed check_9aa1d2537adf_34 f :=
  opposed_iff _ _
example : probes check_9aa1d2537adf_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第十四条（节选）　未经授权，任何单位和个人不得以任何形式向社会发布预警预报信息。
批准或同意等前提
-/
def check_c71534bd0c83_14 : Clause := .ban "未经授权" "任何单位和个人" "以任何形式向社会发布预警预报信息"
theorem rule_c71534bd0c83_14 (f : Key → Fact) :
    evaluate check_c71534bd0c83_14 f = .opposed ↔ Opposed check_c71534bd0c83_14 f :=
  opposed_iff _ _
example : probes check_c71534bd0c83_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十三条（节选）　林木种苗、花卉、草种草皮和其他繁殖材料在生产期间，繁育单位或者个人应当向所在地县级林检机构申请产地检疫。
阶段义务
-/
def check_c71534bd0c83_23 : Clause := .duty "林木种苗、花卉、草种草皮和其他繁殖材料在生产期间" "繁育单位或者个人" "向所在地县级林检机构申请产地检疫"
theorem rule_c71534bd0c83_23 (f : Key → Fact) :
    evaluate check_c71534bd0c83_23 f = .opposed ↔ Opposed check_c71534bd0c83_23 f :=
  opposed_iff _ _
example : probes check_c71534bd0c83_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十二条（节选）　标准化行政主管部门收到立项建议后，应当通报同级有关主管部门。
阶段义务
-/
def check_68fd06760ad0_12 : Clause := .duty "标准化行政主管部门收到立项建议后" "" "通报同级有关主管部门"
theorem rule_68fd06760ad0_12 (f : Key → Fact) :
    evaluate check_68fd06760ad0_12 f = .opposed ↔ Opposed check_68fd06760ad0_12 f :=
  opposed_iff _ _
example : probes check_68fd06760ad0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第十七条（节选）　省、设区的市、县（市、区）在重大建设项目竣工验收和重大科学技术研究项目鉴定时，应当由本级档案行政管理部门组织项目档案的验收。
阶段义务
-/
def check_39788490fa08_17 : Clause := .duty "省、设区的市、县（市、区）在重大建设项目竣工验收和重大科学技术研究项目鉴定时" "" "由本级档案行政管理部门组织项目档案的验收"
theorem rule_39788490fa08_17 (f : Key → Fact) :
    evaluate check_39788490fa08_17 f = .opposed ↔ Opposed check_39788490fa08_17 f :=
  opposed_iff _ _
example : probes check_39788490fa08_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第十五条（节选）　森林公园批准设立后，应当报国家林业行政主管部门备案。
阶段义务
-/
def check_47c4715ba7f8_15 : Clause := .duty "森林公园批准设立后" "" "报国家林业行政主管部门备案"
theorem rule_47c4715ba7f8_15 (f : Key → Fact) :
    evaluate check_47c4715ba7f8_15 f = .opposed ↔ Opposed check_47c4715ba7f8_15 f :=
  opposed_iff _ _
example : probes check_47c4715ba7f8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第四十三条（节选）　林业主管部门对个人作出二万元以上、对单位作出十万元以上罚款处罚决定前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_d5a3e04a9e1a_43 : Clause := .duty "林业主管部门对个人作出二万元以上、对单位作出十万元以上罚款处罚决定前" "" "告知当事人有要求举行听证的权利"
theorem rule_d5a3e04a9e1a_43 (f : Key → Fact) :
    evaluate check_d5a3e04a9e1a_43 f = .opposed ↔ Opposed check_d5a3e04a9e1a_43 f :=
  opposed_iff _ _
example : probes check_d5a3e04a9e1a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十六条（节选）　民用建筑项目立项审批时，应当将绿色建筑等级要求纳入项目节能评估和审查范围。
阶段义务
-/
def check_60dc079f50f2_16 : Clause := .duty "民用建筑项目立项审批时" "" "将绿色建筑等级要求纳入项目节能评估和审查范围"
theorem rule_60dc079f50f2_16 (f : Key → Fact) :
    evaluate check_60dc079f50f2_16 f = .opposed ↔ Opposed check_60dc079f50f2_16 f :=
  opposed_iff _ _
example : probes check_60dc079f50f2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十七条（节选）　建设单位在进行建设项目咨询、设计、施工、监理的招标或者委托时，应当在招标文件和合同中载明建设项目建筑节能和绿色建筑等级要求。
阶段义务
-/
def check_60dc079f50f2_17 : Clause := .duty "建设单位在进行建设项目咨询、设计、施工、监理的招标或者委托时" "" "在招标文件和合同中载明建设项目建筑节能和绿色建筑等级要求"
theorem rule_60dc079f50f2_17 (f : Key → Fact) :
    evaluate check_60dc079f50f2_17 f = .opposed ↔ Opposed check_60dc079f50f2_17 f :=
  opposed_iff _ _
example : probes check_60dc079f50f2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处、村民委员会、居民委员会在收到当地气象台站发布的气象灾害预报预警信息后，应当利用微信短信、有线广播、高音喇叭、鸣锣吹哨、上门告知等多种方式及时传播气象灾害预报预警信息。
阶段义务
-/
def check_12e4d23439a2_34 : Clause := .duty "乡（镇）人民政府、街道办事处、村民委员会、居民委员会在收到当地气象台站发布的气象灾害预报预警信息后" "" "利用微信短信、有线广播、高音喇叭、鸣锣吹哨、上门告知等多种方式及时传播气象灾害预报预警信息"
theorem rule_12e4d23439a2_34 (f : Key → Fact) :
    evaluate check_12e4d23439a2_34 f = .opposed ↔ Opposed check_12e4d23439a2_34 f :=
  opposed_iff _ _
example : probes check_12e4d23439a2_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第三十条（节选）　水行政主管部门、省属国有水工程管理单位和受委托的国有水工程管理单位及其工作人员在进行行政处罚时，必须依照法律、法规的规定执行。
阶段义务
-/
def check_7b5cea3799a4_30 : Clause := .duty "水行政主管部门、省属国有水工程管理单位和受委托的国有水工程管理单位及其工作人员在进行行政处罚时" "" "依照法律、法规的规定执行"
theorem rule_7b5cea3799a4_30 (f : Key → Fact) :
    evaluate check_7b5cea3799a4_30 f = .opposed ↔ Opposed check_7b5cea3799a4_30 f :=
  opposed_iff _ _
example : probes check_7b5cea3799a4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十三条（节选）　未经批准，不得中止水文监测。
批准或同意等前提
-/
def check_8b6c80f213af_13 : Clause := .ban "未经批准" "" "中止水文监测"
theorem rule_8b6c80f213af_13 (f : Key → Fact) :
    evaluate check_8b6c80f213af_13 f = .opposed ↔ Opposed check_8b6c80f213af_13 f :=
  opposed_iff _ _
example : probes check_8b6c80f213af_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十九条（节选）　未经批准，任何单位和个人不得迁移或者改建水文测站。
批准或同意等前提
-/
def check_8b6c80f213af_29 : Clause := .ban "未经批准" "任何单位和个人" "迁移或者改建水文测站"
theorem rule_8b6c80f213af_29 (f : Key → Fact) :
    evaluate check_8b6c80f213af_29 f = .opposed ↔ Opposed check_8b6c80f213af_29 f :=
  opposed_iff _ _
example : probes check_8b6c80f213af_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第四十二条（节选）　交通运输主管部门接到报告后，应当立即组织救助和调查处理。
阶段义务
-/
def check_6a6d80b280cc_42 : Clause := .duty "交通运输主管部门接到报告后" "" "立即组织救助和调查处理"
theorem rule_6a6d80b280cc_42 (f : Key → Fact) :
    evaluate check_6a6d80b280cc_42 f = .opposed ↔ Opposed check_6a6d80b280cc_42 f :=
  opposed_iff _ _
example : probes check_6a6d80b280cc_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第八条（节选）　编制和审查涉及沿河城乡建设的国土空间规划时，应当事先征求水行政主管部门的意见。
阶段义务
-/
def check_5ad3c0fecc48_8 : Clause := .duty "编制和审查涉及沿河城乡建设的国土空间规划时" "" "事先征求水行政主管部门的意见"
theorem rule_5ad3c0fecc48_8 (f : Key → Fact) :
    evaluate check_5ad3c0fecc48_8 f = .opposed ↔ Opposed check_5ad3c0fecc48_8 f :=
  opposed_iff _ _
example : probes check_5ad3c0fecc48_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第二十一条（节选）　司法人员、行政执法人员在被授予司法、执法职权前，应当进行法律考试。
阶段义务
-/
def check_c5a4f7aee71e_21 : Clause := .duty "司法人员、行政执法人员在被授予司法、执法职权前" "" "进行法律考试"
theorem rule_c5a4f7aee71e_21 (f : Key → Fact) :
    evaluate check_c5a4f7aee71e_21 f = .opposed ↔ Opposed check_c5a4f7aee71e_21 f :=
  opposed_iff _ _
example : probes check_c5a4f7aee71e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第十八条（节选）　在刑事诉讼活动中，人民法院、人民检察院、公安机关应当保证有关当事人依法获得刑事法律援助。
阶段义务
-/
def check_2567c2f6331b_18 : Clause := .duty "在刑事诉讼活动中" "人民法院、人民检察院、公安机关" "保证有关当事人依法获得刑事法律援助"
theorem rule_2567c2f6331b_18 (f : Key → Fact) :
    evaluate check_2567c2f6331b_18 f = .opposed ↔ Opposed check_2567c2f6331b_18 f :=
  opposed_iff _ _
example : probes check_2567c2f6331b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十六条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_e5abfe534a05_26 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_e5abfe534a05_26 (f : Key → Fact) :
    evaluate check_e5abfe534a05_26 f = .opposed ↔ Opposed check_e5abfe534a05_26 f :=
  opposed_iff _ _
example : probes check_e5abfe534a05_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十八条（节选）　本省国家机关制定涉及消费者权益的地方性法规、规章、规范性文件或者地方标准时，应当听取消费者和消费者组织的意见。
阶段义务
-/
def check_79513a30ca8f_48 : Clause := .duty "本省国家机关制定涉及消费者权益的地方性法规、规章、规范性文件或者地方标准时" "" "听取消费者和消费者组织的意见"
theorem rule_79513a30ca8f_48 (f : Key → Fact) :
    evaluate check_79513a30ca8f_48 f = .opposed ↔ Opposed check_79513a30ca8f_48 f :=
  opposed_iff _ _
example : probes check_79513a30ca8f_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第十四条（节选）　价格认定机构受理价格认定后，应当指定两名以上具备相应专门知识和工作能力的价格认定人员进行价格认定。
阶段义务
-/
def check_9667a1721f6c_14 : Clause := .duty "价格认定机构受理价格认定后" "" "指定两名以上具备相应专门知识和工作能力的价格认定人员进行价格认定"
theorem rule_9667a1721f6c_14 (f : Key → Fact) :
    evaluate check_9667a1721f6c_14 f = .opposed ↔ Opposed check_9667a1721f6c_14 f :=
  opposed_iff _ _
example : probes check_9667a1721f6c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十三条（节选）　省林业主管部门在批准修复方案前，应当征求省自然资源、水利、住房城乡建设、生态环境、农业农村等有关主管部门的意见。
阶段义务
-/
def check_ec8e9484c4d5_43 : Clause := .duty "省林业主管部门在批准修复方案前" "" "征求省自然资源、水利、住房城乡建设、生态环境、农业农村等有关主管部门的意见"
theorem rule_ec8e9484c4d5_43 (f : Key → Fact) :
    evaluate check_ec8e9484c4d5_43 f = .opposed ↔ Opposed check_ec8e9484c4d5_43 f :=
  opposed_iff _ _
example : probes check_ec8e9484c4d5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十四条（节选）　规划审批机关在审批煤炭、石油、天然气开发规划草案时，应当将生态环境影响报告书结论以及审查意见作为决策的重要依据。
阶段义务
-/
def check_92a292533651_14 : Clause := .duty "规划审批机关在审批煤炭、石油、天然气开发规划草案时" "" "将生态环境影响报告书结论以及审查意见作为决策的重要依据"
theorem rule_92a292533651_14 (f : Key → Fact) :
    evaluate check_92a292533651_14 f = .opposed ↔ Opposed check_92a292533651_14 f :=
  opposed_iff _ _
example : probes check_92a292533651_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七十三条（节选）　专业经营单位对专业设施设备进行维修、养护、更新时，业主、物业服务人应当配合。
阶段义务
-/
def check_8fbd45f5ed53_73 : Clause := .duty "专业经营单位对专业设施设备进行维修、养护、更新时" "业主、物业服务人" "配合"
theorem rule_8fbd45f5ed53_73 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_73 f = .opposed ↔ Opposed check_8fbd45f5ed53_73 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第十三条（节选）　压力容器的设计单位采用新设计原理、新工艺或者选用新材料进行设计时，应当报省特种设备安全监督管理部门备案。
阶段义务
-/
def check_0d63188a0bfd_13 : Clause := .duty "压力容器的设计单位采用新设计原理、新工艺或者选用新材料进行设计时" "" "报省特种设备安全监督管理部门备案"
theorem rule_0d63188a0bfd_13 (f : Key → Fact) :
    evaluate check_0d63188a0bfd_13 f = .opposed ↔ Opposed check_0d63188a0bfd_13 f :=
  opposed_iff _ _
example : probes check_0d63188a0bfd_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十五条（节选）　省、设区的市发展改革部门会同同级有关部门执行本行政区域循环经济发展规划时，应当对符合相关产业发展导向的可回收物回收利用项目予以支持。
阶段义务
-/
def check_8c4495325ef9_35 : Clause := .duty "省、设区的市发展改革部门会同同级有关部门执行本行政区域循环经济发展规划时" "" "对符合相关产业发展导向的可回收物回收利用项目予以支持"
theorem rule_8c4495325ef9_35 (f : Key → Fact) :
    evaluate check_8c4495325ef9_35 f = .opposed ↔ Opposed check_8c4495325ef9_35 f :=
  opposed_iff _ _
example : probes check_8c4495325ef9_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十九条（节选）　电力企业实施紧急措施后，应当及时告知利害关系人。
阶段义务
-/
def check_4fd6db380f87_19 : Clause := .duty "电力企业实施紧急措施后" "" "及时告知利害关系人"
theorem rule_4fd6db380f87_19 (f : Key → Fact) :
    evaluate check_4fd6db380f87_19 f = .opposed ↔ Opposed check_4fd6db380f87_19 f :=
  opposed_iff _ _
example : probes check_4fd6db380f87_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十条（节选）　畜禽定点屠宰厂（场）取得新建同意批复后，应当及时开工建设。
阶段义务
-/
def check_68a00af2e0b4_10 : Clause := .duty "畜禽定点屠宰厂（场）取得新建同意批复后" "" "及时开工建设"
theorem rule_68a00af2e0b4_10 (f : Key → Fact) :
    evaluate check_68a00af2e0b4_10 f = .opposed ↔ Opposed check_68a00af2e0b4_10 f :=
  opposed_iff _ _
example : probes check_68a00af2e0b4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门在开展与知识产权相关的政府投资项目审批、政府采购和招标投标、财政资金扶持、表彰奖励等行政管理活动时，应当将单位和个人的知识产权信用信息作为参考因素。
阶段义务
-/
def check_4c67cd539f8b_49 : Clause := .duty "县级以上人民政府及其有关部门在开展与知识产权相关的政府投资项目审批、政府采购和招标投标、财政资金扶持、表彰奖励等行政管理活动时" "" "将单位和个人的知识产权信用信息作为参考因素"
theorem rule_4c67cd539f8b_49 (f : Key → Fact) :
    evaluate check_4c67cd539f8b_49 f = .opposed ↔ Opposed check_4c67cd539f8b_49 f :=
  opposed_iff _ _
example : probes check_4c67cd539f8b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十五条（节选）　采矿权申请人在提出采矿权申请前，应当向自然资源行政主管部门申请划定矿区范围。
阶段义务
-/
def check_eca64a133a9b_25 : Clause := .duty "采矿权申请人在提出采矿权申请前" "" "向自然资源行政主管部门申请划定矿区范围"
theorem rule_eca64a133a9b_25 (f : Key → Fact) :
    evaluate check_eca64a133a9b_25 f = .opposed ↔ Opposed check_eca64a133a9b_25 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第四十八条（节选）　在建设铁路、工厂、水库、城市水源地、输油气管道、输电线路、高速公路和各种大型建筑物或者建筑群之前，建设单位应当向省人民政府自然资源行政主管部门了解拟建工程所在地的矿产资源分布和开采情况。
阶段义务
-/
def check_eca64a133a9b_48 : Clause := .duty "在建设铁路、工厂、水库、城市水源地、输油气管道、输电线路、高速公路和各种大型建筑物或者建筑群之前" "建设单位" "向省人民政府自然资源行政主管部门了解拟建工程所在地的矿产资源分布和开采情况"
theorem rule_eca64a133a9b_48 (f : Key → Fact) :
    evaluate check_eca64a133a9b_48 f = .opposed ↔ Opposed check_eca64a133a9b_48 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二十九条（节选）　文物行政主管部门接到报告后，应当依法采取保护措施。
阶段义务
-/
def check_b8971c3d0208_29 : Clause := .duty "文物行政主管部门接到报告后" "" "依法采取保护措施"
theorem rule_b8971c3d0208_29 (f : Key → Fact) :
    evaluate check_b8971c3d0208_29 f = .opposed ↔ Opposed check_b8971c3d0208_29 f :=
  opposed_iff _ _
example : probes check_b8971c3d0208_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十九条（节选）　清算期间，企业不得开展新的经营活动。
阶段禁止
-/
def check_10fc39ce3a38_39 : Clause := .ban "清算期间" "企业" "开展新的经营活动"
theorem rule_10fc39ce3a38_39 (f : Key → Fact) :
    evaluate check_10fc39ce3a38_39 f = .opposed ↔ Opposed check_10fc39ce3a38_39 f :=
  opposed_iff _ _
example : probes check_10fc39ce3a38_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十八条（节选）　邮政企业、快递企业的工作人员投递邮件、快件时，应当统一着装并佩戴专用标志。
阶段义务
-/
def check_1dd78c77459d_48 : Clause := .duty "邮政企业、快递企业的工作人员投递邮件、快件时" "" "统一着装并佩戴专用标志"
theorem rule_1dd78c77459d_48 (f : Key → Fact) :
    evaluate check_1dd78c77459d_48 f = .opposed ↔ Opposed check_1dd78c77459d_48 f :=
  opposed_iff _ _
example : probes check_1dd78c77459d_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十八条（节选）　县级以上人民代表大会财政经济委员会和常务委员会预算工作机构在本级人民代表大会会议举行前，应当会同本级人民政府有关部门为会议提供解读预算草案的有关资料。
阶段义务
-/
def check_6fa6cdae210a_18 : Clause := .duty "县级以上人民代表大会财政经济委员会和常务委员会预算工作机构在本级人民代表大会会议举行前" "" "会同本级人民政府有关部门为会议提供解读预算草案的有关资料"
theorem rule_6fa6cdae210a_18 (f : Key → Fact) :
    evaluate check_6fa6cdae210a_18 f = .opposed ↔ Opposed check_6fa6cdae210a_18 f :=
  opposed_iff _ _
example : probes check_6fa6cdae210a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五十八条（节选）　县级以上市场监督管理部门在作出责令停产停业、吊销许可证、五千元以上罚款之前，应当告知当事人有要求举行听证的权利。
阶段义务
-/
def check_24bcf4fbd2f5_58 : Clause := .duty "县级以上市场监督管理部门在作出责令停产停业、吊销许可证、五千元以上罚款之前" "" "告知当事人有要求举行听证的权利"
theorem rule_24bcf4fbd2f5_58 (f : Key → Fact) :
    evaluate check_24bcf4fbd2f5_58 f = .opposed ↔ Opposed check_24bcf4fbd2f5_58 f :=
  opposed_iff _ _
example : probes check_24bcf4fbd2f5_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
