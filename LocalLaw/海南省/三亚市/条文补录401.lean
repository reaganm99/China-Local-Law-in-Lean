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

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十二条（节选）　新建居住区达到国家和省规定的规模需要建设单位配建中小学校、幼儿园的，新建居住区建设单位应当按照国家和省有关规定以及配建协议约定予以配建。
条件义务
-/
def check_b5a4d57e07a4_22 : Clause := .duty "新建居住区达到国家和省规定的规模需要建设单位配建中小学校、幼儿园的" "新建居住区建设单位" "按照国家和省有关规定以及配建协议约定予以配建"
theorem rule_b5a4d57e07a4_22 (f : Key → Fact) :
    evaluate check_b5a4d57e07a4_22 f = .opposed ↔ Opposed check_b5a4d57e07a4_22 f :=
  opposed_iff _ _
example : probes check_b5a4d57e07a4_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十五条（节选）　新建居住区配建中小学校、幼儿园的，建设单位应当在施工现场和房屋销售现场公示配建中小学校、幼儿园的产权归属、办学性质、建设规模和标准、计划开工和计划竣工日期以及法律、法规规定的其他信息。
条件义务
-/
def check_b5a4d57e07a4_25 : Clause := .duty "新建居住区配建中小学校、幼儿园的" "建设单位" "在施工现场和房屋销售现场公示配建中小学校、幼儿园的产权归属、办学性质、建设规模和标准、计划开工和计划竣工日期以及法律、法规规定的其他信息"
theorem rule_b5a4d57e07a4_25 (f : Key → Fact) :
    evaluate check_b5a4d57e07a4_25 f = .opposed ↔ Opposed check_b5a4d57e07a4_25 f :=
  opposed_iff _ _
example : probes check_b5a4d57e07a4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三十三条（节选）　接到投诉、举报的部门应当依法处理，并及时向投诉人、举报人反馈处理结果。
并列义务
-/
def check_c97512fdbe0e_33 : Clause := .both "接到投诉、举报的部门" "依法处理" "及时向投诉人、举报人反馈处理结果"
theorem rule_c97512fdbe0e_33 (f : Key → Fact) :
    evaluate check_c97512fdbe0e_33 f = .opposed ↔ Opposed check_c97512fdbe0e_33 f :=
  opposed_iff _ _
example : probes check_c97512fdbe0e_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十四条（节选）　利用公园场地、设施临时举办宣传、展览、演出等活动的，应当经公园管理服务机构（单位）同意。
条件义务
-/
def check_e0227a6c11db_24 : Clause := .duty "利用公园场地、设施临时举办宣传、展览、演出等活动的" "" "经公园管理服务机构（单位）同意"
theorem rule_e0227a6c11db_24 (f : Key → Fact) :
    evaluate check_e0227a6c11db_24 f = .opposed ↔ Opposed check_e0227a6c11db_24 f :=
  opposed_iff _ _
example : probes check_e0227a6c11db_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十三条（节选）　不列入议程的，应当向提案人说明。
条件义务
-/
def check_f499fe853f4c_23 : Clause := .duty "不列入议程的" "" "向提案人说明"
theorem rule_f499fe853f4c_23 (f : Key → Fact) :
    evaluate check_f499fe853f4c_23 f = .opposed ↔ Opposed check_f499fe853f4c_23 f :=
  opposed_iff _ _
example : probes check_f499fe853f4c_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f499fe853f4c_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f499fe853f4c_27 (f : Key → Fact) :
    evaluate check_f499fe853f4c_27 f = .opposed ↔ Opposed check_f499fe853f4c_27 f :=
  opposed_iff _ _
example : probes check_f499fe853f4c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四十条（节选）　法制委员会对有关专门委员会或者常务委员会有关工作机构的重要审议、审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_f499fe853f4c_40 : Clause := .duty "法制委员会对有关专门委员会或者常务委员会有关工作机构的重要审议、审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_f499fe853f4c_40 (f : Key → Fact) :
    evaluate check_f499fe853f4c_40 f = .opposed ↔ Opposed check_f499fe853f4c_40 f :=
  opposed_iff _ _
example : probes check_f499fe853f4c_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第三十三条（节选）　接到投诉、举报的部门应当依法处理，并将处理结果及时向投诉人、举报人反馈。
并列义务
-/
def check_f3a2a7d50f39_33 : Clause := .both "接到投诉、举报的部门" "依法处理" "将处理结果及时向投诉人、举报人反馈"
theorem rule_f3a2a7d50f39_33 (f : Key → Fact) :
    evaluate check_f3a2a7d50f39_33 f = .opposed ↔ Opposed check_f3a2a7d50f39_33 f :=
  opposed_iff _ _
example : probes check_f3a2a7d50f39_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第二十四条（节选）　举报、投诉事项经查证属实的，应当依照有关规定给予奖励。
条件义务
-/
def check_b054d8ec9ad5_24 : Clause := .duty "举报、投诉事项经查证属实的" "" "依照有关规定给予奖励"
theorem rule_b054d8ec9ad5_24 (f : Key → Fact) :
    evaluate check_b054d8ec9ad5_24 f = .opposed ↔ Opposed check_b054d8ec9ad5_24 f :=
  opposed_iff _ _
example : probes check_b054d8ec9ad5_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十四条（节选）　市、区人民政府应当对列入重点治理清单的不文明行为开展重点监管、联合执法，并定期向社会公开治理工作进展情况。
并列义务
-/
def check_0dba877a5a9f_14 : Clause := .both "市、区人民政府" "对列入重点治理清单的不文明行为开展重点监管、联合执法" "定期向社会公开治理工作进展情况"
theorem rule_0dba877a5a9f_14 (f : Key → Fact) :
    evaluate check_0dba877a5a9f_14 f = .opposed ↔ Opposed check_0dba877a5a9f_14 f :=
  opposed_iff _ _
example : probes check_0dba877a5a9f_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第十七条（节选）　行为人实施不文明行为依法不予行政处罚的，有关部门应当对其进行教育。
条件义务
-/
def check_0dba877a5a9f_17 : Clause := .duty "行为人实施不文明行为依法不予行政处罚的" "有关部门" "对其进行教育"
theorem rule_0dba877a5a9f_17 (f : Key → Fact) :
    evaluate check_0dba877a5a9f_17 f = .opposed ↔ Opposed check_0dba877a5a9f_17 f :=
  opposed_iff _ _
example : probes check_0dba877a5a9f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第六条（节选）　旅游市场有关主管部门将旅游经营者列入旅游市场严重失信主体名单的，应当在名单信息中标明对相关失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人。
条件义务
-/
def check_d585718991e0_6 : Clause := .duty "旅游市场有关主管部门将旅游经营者列入旅游市场严重失信主体名单的" "" "在名单信息中标明对相关失信行为负有责任的法定代表人、主要负责人、实际控制人和其他直接责任人"
theorem rule_d585718991e0_6 (f : Key → Fact) :
    evaluate check_d585718991e0_6 f = .opposed ↔ Opposed check_d585718991e0_6 f :=
  opposed_iff _ _
example : probes check_d585718991e0_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第九条（节选）　接到投诉、举报的部门应当依法处理，并及时向投诉人、举报人反馈处理结果。
并列义务
-/
def check_1c2267857186_9 : Clause := .both "接到投诉、举报的部门" "依法处理" "及时向投诉人、举报人反馈处理结果"
theorem rule_1c2267857186_9 (f : Key → Fact) :
    evaluate check_1c2267857186_9 f = .opposed ↔ Opposed check_1c2267857186_9 f :=
  opposed_iff _ _
example : probes check_1c2267857186_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十一条（节选）　市自然资源和规划主管部门应当至少每五年对建设项目停车泊位配建指标进行评估，并将评估结果作为调整停车泊位配建指标的依据。
并列义务
-/
def check_1c2267857186_11 : Clause := .both "市自然资源和规划主管部门" "至少每五年对建设项目停车泊位配建指标进行评估" "将评估结果作为调整停车泊位配建指标的依据"
theorem rule_1c2267857186_11 (f : Key → Fact) :
    evaluate check_1c2267857186_11 f = .opposed ↔ Opposed check_1c2267857186_11 f :=
  opposed_iff _ _
example : probes check_1c2267857186_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十一条（节选）　市、区水务主管部门应当根据公布的河道管理范围埋设界桩，并设置标识牌。
并列义务
-/
def check_6dc159cc91c3_11 : Clause := .both "市、区水务主管部门" "根据公布的河道管理范围埋设界桩" "设置标识牌"
theorem rule_6dc159cc91c3_11 (f : Key → Fact) :
    evaluate check_6dc159cc91c3_11 f = .opposed ↔ Opposed check_6dc159cc91c3_11 f :=
  opposed_iff _ _
example : probes check_6dc159cc91c3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十二条（节选）　有关主管部门组织编制、修改相关规划涉及河道的，应当书面征求水务主管部门的意见。
条件义务
-/
def check_6dc159cc91c3_12 : Clause := .duty "有关主管部门组织编制、修改相关规划涉及河道的" "" "书面征求水务主管部门的意见"
theorem rule_6dc159cc91c3_12 (f : Key → Fact) :
    evaluate check_6dc159cc91c3_12 f = .opposed ↔ Opposed check_6dc159cc91c3_12 f :=
  opposed_iff _ _
example : probes check_6dc159cc91c3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第十六条（节选）　排水设施未实行雨水、污水分流的，应当按照有关规定实施雨水、污水分流改造。
条件义务
-/
def check_6dc159cc91c3_16 : Clause := .duty "排水设施未实行雨水、污水分流的" "" "按照有关规定实施雨水、污水分流改造"
theorem rule_6dc159cc91c3_16 (f : Key → Fact) :
    evaluate check_6dc159cc91c3_16 f = .opposed ↔ Opposed check_6dc159cc91c3_16 f :=
  opposed_iff _ _
example : probes check_6dc159cc91c3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十六条（节选）　市、区人民政府应当制定河道安全、水污染事故等突发事件应急预案，并组织水务、生态环境、应急管理等主管部门完善河道突发事件预防和处置机制。
并列义务
-/
def check_6dc159cc91c3_26 : Clause := .both "市、区人民政府" "制定河道安全、水污染事故等突发事件应急预案" "组织水务、生态环境、应急管理等主管部门完善河道突发事件预防和处置机制"
theorem rule_6dc159cc91c3_26 (f : Key → Fact) :
    evaluate check_6dc159cc91c3_26 f = .opposed ↔ Opposed check_6dc159cc91c3_26 f :=
  opposed_iff _ _
example : probes check_6dc159cc91c3_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第二十六条（节选）　市、区人民政府应当将电梯应急救援纳入本行政区域应急救援体系，并建立全市统一的电梯应急救援公共服务平台。
并列义务
-/
def check_c81e1785719e_26 : Clause := .both "市、区人民政府" "将电梯应急救援纳入本行政区域应急救援体系" "建立全市统一的电梯应急救援公共服务平台"
theorem rule_c81e1785719e_26 (f : Key → Fact) :
    evaluate check_c81e1785719e_26 f = .opposed ↔ Opposed check_c81e1785719e_26 f :=
  opposed_iff _ _
example : probes check_c81e1785719e_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第二十三条（节选）　投诉、举报事项经查证属实的，应当按照有关规定给予奖励。
条件义务
-/
def check_fcd175a53953_23 : Clause := .duty "投诉、举报事项经查证属实的" "" "按照有关规定给予奖励"
theorem rule_fcd175a53953_23 (f : Key → Fact) :
    evaluate check_fcd175a53953_23 f = .opposed ↔ Opposed check_fcd175a53953_23 f :=
  opposed_iff _ _
example : probes check_fcd175a53953_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十一条（节选）　餐饮服务项目改变经营方式、经营范围、烟道位置、灶头数量或者油烟净化设施等内容的，餐饮业经营者应当按照有关规定重新办理备案手续。
条件义务
-/
def check_314e030b4cd6_11 : Clause := .duty "餐饮服务项目改变经营方式、经营范围、烟道位置、灶头数量或者油烟净化设施等内容的" "餐饮业经营者" "按照有关规定重新办理备案手续"
theorem rule_314e030b4cd6_11 (f : Key → Fact) :
    evaluate check_314e030b4cd6_11 f = .opposed ↔ Opposed check_314e030b4cd6_11 f :=
  opposed_iff _ _
example : probes check_314e030b4cd6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第二十条（节选）　举报、投诉事项经查证属实的，应当依照有关规定给予奖励。
条件义务
-/
def check_314e030b4cd6_20 : Clause := .duty "举报、投诉事项经查证属实的" "" "依照有关规定给予奖励"
theorem rule_314e030b4cd6_20 (f : Key → Fact) :
    evaluate check_314e030b4cd6_20 f = .opposed ↔ Opposed check_314e030b4cd6_20 f :=
  opposed_iff _ _
example : probes check_314e030b4cd6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十六条（节选）　主任会议决定不列入常务委员会会议议程的，应当向常务委员会全体会议报告或者向提案人说明。
条件义务
-/
def check_5c7e6830570b_16 : Clause := .duty "主任会议决定不列入常务委员会会议议程的" "" "向常务委员会全体会议报告或者向提案人说明"
theorem rule_5c7e6830570b_16 (f : Key → Fact) :
    evaluate check_5c7e6830570b_16 f = .opposed ↔ Opposed check_5c7e6830570b_16 f :=
  opposed_iff _ _
example : probes check_5c7e6830570b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十一条（节选）　在限定时间内未能提出修改稿的，应当向主任会议说明理由。
条件义务
-/
def check_5c7e6830570b_21 : Clause := .duty "在限定时间内未能提出修改稿的" "" "向主任会议说明理由"
theorem rule_5c7e6830570b_21 (f : Key → Fact) :
    evaluate check_5c7e6830570b_21 f = .opposed ↔ Opposed check_5c7e6830570b_21 f :=
  opposed_iff _ _
example : probes check_5c7e6830570b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十三条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_5c7e6830570b_33 : Clause := .duty "质询案以口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_5c7e6830570b_33 (f : Key → Fact) :
    evaluate check_5c7e6830570b_33 f = .opposed ↔ Opposed check_5c7e6830570b_33 f :=
  opposed_iff _ _
example : probes check_5c7e6830570b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
