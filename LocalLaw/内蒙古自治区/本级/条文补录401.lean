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

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十七条（节选）　管理专利工作的部门应当及时调查处理，并按规定将处理结果反馈投诉人、举报人。
并列义务
-/
def check_732d5ae21aba_27 : Clause := .both "管理专利工作的部门" "及时调查处理" "按规定将处理结果反馈投诉人、举报人"
theorem rule_732d5ae21aba_27 (f : Key → Fact) :
    evaluate check_732d5ae21aba_27 f = .opposed ↔ Opposed check_732d5ae21aba_27 f :=
  opposed_iff _ _
example : probes check_732d5ae21aba_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第五十一条（节选）　对相对集中的意见未予采纳的，应当说明理由。
条件义务
-/
def check_f5d37619ae8b_51 : Clause := .duty "对相对集中的意见未予采纳的" "" "说明理由"
theorem rule_f5d37619ae8b_51 (f : Key → Fact) :
    evaluate check_f5d37619ae8b_51 f = .opposed ↔ Opposed check_f5d37619ae8b_51 f :=
  opposed_iff _ _
example : probes check_f5d37619ae8b_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十九条（节选）　飞行管制部门应当及时作出决定，并通知申请人。
并列义务
-/
def check_7472505594c4_19 : Clause := .both "飞行管制部门" "及时作出决定" "通知申请人"
theorem rule_7472505594c4_19 (f : Key → Fact) :
    evaluate check_7472505594c4_19 f = .opposed ↔ Opposed check_7472505594c4_19 f :=
  opposed_iff _ _
example : probes check_7472505594c4_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第十九条（节选）　代表要求当面答复的，应当当面向代表答复。
条件义务
-/
def check_9fc243516b90_19 : Clause := .duty "代表要求当面答复的" "" "当面向代表答复"
theorem rule_9fc243516b90_19 (f : Key → Fact) :
    evaluate check_9fc243516b90_19 f = .opposed ↔ Opposed check_9fc243516b90_19 f :=
  opposed_iff _ _
example : probes check_9fc243516b90_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十六条（节选）　对有关的专门委员会的重要意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_da16ed88b4cb_36 : Clause := .duty "对有关的专门委员会的重要意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_da16ed88b4cb_36 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_36 f = .opposed ↔ Opposed check_da16ed88b4cb_36 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十五条（节选）　对不违背上述原则和规定的，应当予以批准。
条件义务
-/
def check_da16ed88b4cb_55 : Clause := .duty "对不违背上述原则和规定的" "" "予以批准"
theorem rule_da16ed88b4cb_55 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_55 f = .opposed ↔ Opposed check_da16ed88b4cb_55 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十六条（节选）　常务委员会认为报请批准的地方性法规同自治区人民政府规章之间相互抵触的，应当根据具体情况作出相应的处理决定。
条件义务
-/
def check_da16ed88b4cb_56 : Clause := .duty "常务委员会认为报请批准的地方性法规同自治区人民政府规章之间相互抵触的" "" "根据具体情况作出相应的处理决定"
theorem rule_da16ed88b4cb_56 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_56 f = .opposed ↔ Opposed check_da16ed88b4cb_56 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十四条（节选）　常务委员会批准的地方性法规、自治条例和单行条例需要修改或者废止的，应当依照本节规定的批准程序执行。
条件义务
-/
def check_da16ed88b4cb_64 : Clause := .duty "常务委员会批准的地方性法规、自治条例和单行条例需要修改或者废止的" "" "依照本节规定的批准程序执行"
theorem rule_da16ed88b4cb_64 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_64 f = .opposed ↔ Opposed check_da16ed88b4cb_64 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当书面向常务委员会说明情况。
条件义务
-/
def check_da16ed88b4cb_80 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "书面向常务委员会说明情况"
theorem rule_da16ed88b4cb_80 (f : Key → Fact) :
    evaluate check_da16ed88b4cb_80 f = .opposed ↔ Opposed check_da16ed88b4cb_80 f :=
  opposed_iff _ _
example : probes check_da16ed88b4cb_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第五条（节选）　常务委员会组成人员在询问和质询过程中要求提供相关材料的，受询问、受质询机关应当按时如实提供。
条件义务
-/
def check_84ac6b8d23b8_5 : Clause := .duty "常务委员会组成人员在询问和质询过程中要求提供相关材料的" "受询问、受质询机关" "按时如实提供"
theorem rule_84ac6b8d23b8_5 (f : Key → Fact) :
    evaluate check_84ac6b8d23b8_5 f = .opposed ↔ Opposed check_84ac6b8d23b8_5 f :=
  opposed_iff _ _
example : probes check_84ac6b8d23b8_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十一条（节选）　受询问机关应当对专题询问中提出的建议、批评和意见及时办理，并在规定时间内以书面形式向常务委员会报告办理情况。
并列义务
-/
def check_84ac6b8d23b8_11 : Clause := .both "受询问机关" "对专题询问中提出的建议、批评和意见及时办理" "在规定时间内以书面形式向常务委员会报告办理情况"
theorem rule_84ac6b8d23b8_11 (f : Key → Fact) :
    evaluate check_84ac6b8d23b8_11 f = .opposed ↔ Opposed check_84ac6b8d23b8_11 f :=
  opposed_iff _ _
example : probes check_84ac6b8d23b8_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十六条（节选）　质询案以书面答复的，受质询机关应当在规定的时间内答复。
条件义务
-/
def check_84ac6b8d23b8_16 : Clause := .duty "质询案以书面答复的" "受质询机关" "在规定的时间内答复"
theorem rule_84ac6b8d23b8_16 (f : Key → Fact) :
    evaluate check_84ac6b8d23b8_16 f = .opposed ↔ Opposed check_84ac6b8d23b8_16 f :=
  opposed_iff _ _
example : probes check_84ac6b8d23b8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十九条（节选）　要求保密的，调查委员会应当予以保密。
条件义务
-/
def check_f3c0ede61e6b_69 : Clause := .duty "要求保密的" "调查委员会" "予以保密"
theorem rule_f3c0ede61e6b_69 (f : Key → Fact) :
    evaluate check_f3c0ede61e6b_69 f = .opposed ↔ Opposed check_f3c0ede61e6b_69 f :=
  opposed_iff _ _
example : probes check_f3c0ede61e6b_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十二条（节选）　工资集体合同一方提出变更或者解除工资集体合同要求的，应当及时通知对方并说明理由。
条件义务
-/
def check_4a1dbb6d9782_32 : Clause := .duty "工资集体合同一方提出变更或者解除工资集体合同要求的" "" "及时通知对方并说明理由"
theorem rule_4a1dbb6d9782_32 (f : Key → Fact) :
    evaluate check_4a1dbb6d9782_32 f = .opposed ↔ Opposed check_4a1dbb6d9782_32 f :=
  opposed_iff _ _
example : probes check_4a1dbb6d9782_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十二条（节选）　高危险性体育项目经营者、经营内容和场所等发生变更的，应当向原许可机关办理变更登记。
条件义务
-/
def check_89fee36667d9_12 : Clause := .duty "高危险性体育项目经营者、经营内容和场所等发生变更的" "" "向原许可机关办理变更登记"
theorem rule_89fee36667d9_12 (f : Key → Fact) :
    evaluate check_89fee36667d9_12 f = .opposed ↔ Opposed check_89fee36667d9_12 f :=
  opposed_iff _ _
example : probes check_89fee36667d9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第三十条（节选）　征收、征用供销合作社土地、房屋等资产的，应当依法给予补偿。
条件义务
-/
def check_a4a016223cd9_30 : Clause := .duty "征收、征用供销合作社土地、房屋等资产的" "" "依法给予补偿"
theorem rule_a4a016223cd9_30 (f : Key → Fact) :
    evaluate check_a4a016223cd9_30 f = .opposed ↔ Opposed check_a4a016223cd9_30 f :=
  opposed_iff _ _
example : probes check_a4a016223cd9_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第八条（节选）　旗县级以上人民政府人力资源社会保障行政部门应当统一归集和转办各类投诉、举报欠薪线索，并对办理情况进行监督。
并列义务
-/
def check_fc13c1e6f29c_8 : Clause := .both "旗县级以上人民政府人力资源社会保障行政部门" "统一归集和转办各类投诉、举报欠薪线索" "对办理情况进行监督"
theorem rule_fc13c1e6f29c_8 (f : Key → Fact) :
    evaluate check_fc13c1e6f29c_8 f = .opposed ↔ Opposed check_fc13c1e6f29c_8 f :=
  opposed_iff _ _
example : probes check_fc13c1e6f29c_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十三条（节选）　用人单位拖欠农民工工资的，应当依法清偿。
条件义务
-/
def check_fc13c1e6f29c_13 : Clause := .duty "用人单位拖欠农民工工资的" "" "依法清偿"
theorem rule_fc13c1e6f29c_13 (f : Key → Fact) :
    evaluate check_fc13c1e6f29c_13 f = .opposed ↔ Opposed check_fc13c1e6f29c_13 f :=
  opposed_iff _ _
example : probes check_fc13c1e6f29c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十一条（节选）　建设单位未按照合同约定及时拨付工程款导致农民工工资拖欠的，应当以未结清的工程款为限先行垫付被拖欠的农民工工资。
条件义务
-/
def check_fc13c1e6f29c_21 : Clause := .duty "建设单位未按照合同约定及时拨付工程款导致农民工工资拖欠的" "" "以未结清的工程款为限先行垫付被拖欠的农民工工资"
theorem rule_fc13c1e6f29c_21 (f : Key → Fact) :
    evaluate check_fc13c1e6f29c_21 f = .opposed ↔ Opposed check_fc13c1e6f29c_21 f :=
  opposed_iff _ _
example : probes check_fc13c1e6f29c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十七条（节选）　相关行业工程建设主管部门应当按照职责具体负责本行业内建设工程项目施工发包与承包违法行为的认定、查处工作，并对因违法发包、转包、违法分包、挂靠等导致的拖欠农民工工资的违法行为及时予以制止、纠正。
并列义务
-/
def check_fc13c1e6f29c_27 : Clause := .both "相关行业工程建设主管部门" "按照职责具体负责本行业内建设工程项目施工发包与承包违法行为的认定、查处工作" "对因违法发包、转包、违法分包、挂靠等导致的拖欠农民工工资的违法行为及时予以制止、纠正"
theorem rule_fc13c1e6f29c_27 (f : Key → Fact) :
    evaluate check_fc13c1e6f29c_27 f = .opposed ↔ Opposed check_fc13c1e6f29c_27 f :=
  opposed_iff _ _
example : probes check_fc13c1e6f29c_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第二十九条（节选）　老城区与已经建成居住区无体育健身设施或者现有设施没有达到规划建设指标要求的，应当通过改造等多种方式予以完善。
条件义务
-/
def check_1ed447b22618_29 : Clause := .duty "老城区与已经建成居住区无体育健身设施或者现有设施没有达到规划建设指标要求的" "" "通过改造等多种方式予以完善"
theorem rule_1ed447b22618_29 (f : Key → Fact) :
    evaluate check_1ed447b22618_29 f = .opposed ↔ Opposed check_1ed447b22618_29 f :=
  opposed_iff _ _
example : probes check_1ed447b22618_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十八条（节选）　认定信息主体严重失信的，应当制作决定书。
条件义务
-/
def check_d3c87271b1e8_28 : Clause := .duty "认定信息主体严重失信的" "" "制作决定书"
theorem rule_d3c87271b1e8_28 (f : Key → Fact) :
    evaluate check_d3c87271b1e8_28 f = .opposed ↔ Opposed check_d3c87271b1e8_28 f :=
  opposed_iff _ _
example : probes check_d3c87271b1e8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第二十九条（节选）　对严重失信的法人或者非法人组织采取惩戒措施的，应当依照法律法规的规定对负有责任的法定代表人或者主要负责人、实际控制人作出相应的惩戒。
条件义务
-/
def check_d3c87271b1e8_29 : Clause := .duty "对严重失信的法人或者非法人组织采取惩戒措施的" "" "依照法律法规的规定对负有责任的法定代表人或者主要负责人、实际控制人作出相应的惩戒"
theorem rule_d3c87271b1e8_29 (f : Key → Fact) :
    evaluate check_d3c87271b1e8_29 f = .opposed ↔ Opposed check_d3c87271b1e8_29 f :=
  opposed_iff _ _
example : probes check_d3c87271b1e8_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第三十二条（节选）　经信息主体授权并按照约定用途查询、应用公共信用信息的，不得擅自提供给他人。
条件禁止
-/
def check_d3c87271b1e8_32 : Clause := .ban "经信息主体授权并按照约定用途查询、应用公共信用信息的" "" "擅自提供给他人"
theorem rule_d3c87271b1e8_32 (f : Key → Fact) :
    evaluate check_d3c87271b1e8_32 f = .opposed ↔ Opposed check_d3c87271b1e8_32 f :=
  opposed_iff _ _
example : probes check_d3c87271b1e8_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十三条（节选）　技防系统未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_6747831494dc_13 : Clause := .ban "技防系统未经验收或者验收不合格的" "" "投入使用"
theorem rule_6747831494dc_13 (f : Key → Fact) :
    evaluate check_6747831494dc_13 f = .opposed ↔ Opposed check_6747831494dc_13 f :=
  opposed_iff _ _
example : probes check_6747831494dc_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第二十二条（节选）　需要复制、调取相关信息的，应当经技防系统所在地公安机关批准。
条件义务
-/
def check_6747831494dc_22 : Clause := .duty "需要复制、调取相关信息的" "" "经技防系统所在地公安机关批准"
theorem rule_6747831494dc_22 (f : Key → Fact) :
    evaluate check_6747831494dc_22 f = .opposed ↔ Opposed check_6747831494dc_22 f :=
  opposed_iff _ _
example : probes check_6747831494dc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第三十八条（节选）　受理举报、投诉的机关应当及时查处，并按照有关规定将查处结果告知举报人、投诉人。
并列义务
-/
def check_44d81e1be872_38 : Clause := .both "受理举报、投诉的机关" "及时查处" "按照有关规定将查处结果告知举报人、投诉人"
theorem rule_44d81e1be872_38 (f : Key → Fact) :
    evaluate check_44d81e1be872_38 f = .opposed ↔ Opposed check_44d81e1be872_38 f :=
  opposed_iff _ _
example : probes check_44d81e1be872_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第三十九条（节选）　辅警遇有可能影响其公正开展工作的情形的，应当回避。
条件义务
-/
def check_44d81e1be872_39 : Clause := .duty "辅警遇有可能影响其公正开展工作的情形的" "" "回避"
theorem rule_44d81e1be872_39 (f : Key → Fact) :
    evaluate check_44d81e1be872_39 f = .opposed ↔ Opposed check_44d81e1be872_39 f :=
  opposed_iff _ _
example : probes check_44d81e1be872_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第二十七条（节选）　施工单位在施工过程中发现设计文件和图纸有差错的，应当及时提出意见和建议。
条件义务
-/
def check_a1c634755d37_27 : Clause := .duty "施工单位在施工过程中发现设计文件和图纸有差错的" "" "及时提出意见和建议"
theorem rule_a1c634755d37_27 (f : Key → Fact) :
    evaluate check_a1c634755d37_27 f = .opposed ↔ Opposed check_a1c634755d37_27 f :=
  opposed_iff _ _
example : probes check_a1c634755d37_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第四十三条（节选）　被监督单位现场负责人拒绝签字的，执法人员应当将情况记录在案。
条件义务
-/
def check_a1c634755d37_43 : Clause := .duty "被监督单位现场负责人拒绝签字的" "执法人员" "将情况记录在案"
theorem rule_a1c634755d37_43 (f : Key → Fact) :
    evaluate check_a1c634755d37_43 f = .opposed ↔ Opposed check_a1c634755d37_43 f :=
  opposed_iff _ _
example : probes check_a1c634755d37_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第二十三条（节选）　需要临时占地开辟便道、挖砂采石、取土的，各级人民政府应当给予必要的支持和协助。
条件义务
-/
def check_4efbf2d4673e_23 : Clause := .duty "需要临时占地开辟便道、挖砂采石、取土的" "各级人民政府" "给予必要的支持和协助"
theorem rule_4efbf2d4673e_23 (f : Key → Fact) :
    evaluate check_4efbf2d4673e_23 f = .opposed ↔ Opposed check_4efbf2d4673e_23 f :=
  opposed_iff _ _
example : probes check_4efbf2d4673e_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第三十五条（节选）　政府还贷公路在批准的收费期限届满前已经还清贷款、还清集资款的，必须终止收费。
条件义务
-/
def check_4efbf2d4673e_35 : Clause := .duty "政府还贷公路在批准的收费期限届满前已经还清贷款、还清集资款的" "" "终止收费"
theorem rule_4efbf2d4673e_35 (f : Key → Fact) :
    evaluate check_4efbf2d4673e_35 f = .opposed ↔ Opposed check_4efbf2d4673e_35 f :=
  opposed_iff _ _
example : probes check_4efbf2d4673e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十条（节选）　老年人需要安置的，养老机构应当与老年人或者其代理人协商妥善安置。
条件义务
-/
def check_91f81fe3da07_30 : Clause := .duty "老年人需要安置的" "养老机构" "与老年人或者其代理人协商妥善安置"
theorem rule_91f81fe3da07_30 (f : Key → Fact) :
    evaluate check_91f81fe3da07_30 f = .opposed ↔ Opposed check_91f81fe3da07_30 f :=
  opposed_iff _ _
example : probes check_91f81fe3da07_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第十四条（节选）　建设项目节水设施未按设计要求完成的，不得验收启用。
条件禁止
-/
def check_39abc3102604_14 : Clause := .ban "建设项目节水设施未按设计要求完成的" "" "验收启用"
theorem rule_39abc3102604_14 (f : Key → Fact) :
    evaluate check_39abc3102604_14 f = .opposed ↔ Opposed check_39abc3102604_14 f :=
  opposed_iff _ _
example : probes check_39abc3102604_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十七条（节选）　通过农业生产订单形式向农民或者专业合作组织等供种的，应当符合有关法律法规的规定。
条件义务
-/
def check_f5708e579131_27 : Clause := .duty "通过农业生产订单形式向农民或者专业合作组织等供种的" "" "符合有关法律法规的规定"
theorem rule_f5708e579131_27 (f : Key → Fact) :
    evaluate check_f5708e579131_27 f = .opposed ↔ Opposed check_f5708e579131_27 f :=
  opposed_iff _ _
example : probes check_f5708e579131_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十条（节选）　勘察、设计、施工、监理以及与工程建设有关的重要设备、材料的采购等符合法定招标标准的，应当依法进行招标。
条件义务
-/
def check_96b796410faf_20 : Clause := .duty "勘察、设计、施工、监理以及与工程建设有关的重要设备、材料的采购等符合法定招标标准的" "" "依法进行招标"
theorem rule_96b796410faf_20 (f : Key → Fact) :
    evaluate check_96b796410faf_20 f = .opposed ↔ Opposed check_96b796410faf_20 f :=
  opposed_iff _ _
example : probes check_96b796410faf_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第二十五条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_96b796410faf_25 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_96b796410faf_25 (f : Key → Fact) :
    evaluate check_96b796410faf_25 f = .opposed ↔ Opposed check_96b796410faf_25 f :=
  opposed_iff _ _
example : probes check_96b796410faf_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第四十四条（节选）　农村牧区公路养护需要挖砂、采石、取土、取水的，旗县级人民政府、苏木乡镇人民政府应当给予支持和协助。
条件义务
-/
def check_96b796410faf_44 : Clause := .duty "农村牧区公路养护需要挖砂、采石、取土、取水的" "旗县级人民政府、苏木乡镇人民政府" "给予支持和协助"
theorem rule_96b796410faf_44 (f : Key → Fact) :
    evaluate check_96b796410faf_44 f = .opposed ↔ Opposed check_96b796410faf_44 f :=
  opposed_iff _ _
example : probes check_96b796410faf_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第十七条（节选）　产前诊断确诊为出生缺陷病例的，医疗机构应当及时给予医学指导和医疗干预建议。
条件义务
-/
def check_196bc935b676_17 : Clause := .duty "产前诊断确诊为出生缺陷病例的" "医疗机构" "及时给予医学指导和医疗干预建议"
theorem rule_196bc935b676_17 (f : Key → Fact) :
    evaluate check_196bc935b676_17 f = .opposed ↔ Opposed check_196bc935b676_17 f :=
  opposed_iff _ _
example : probes check_196bc935b676_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第十一条（节选）　旗县级以上人民政府农牧主管部门应当定期对本行政区域的强制免疫计划实施情况和效果进行评估，并向社会公布评估结果。
并列义务
-/
def check_5ece0de69ede_11 : Clause := .both "旗县级以上人民政府农牧主管部门" "定期对本行政区域的强制免疫计划实施情况和效果进行评估" "向社会公布评估结果"
theorem rule_5ece0de69ede_11 (f : Key → Fact) :
    evaluate check_5ece0de69ede_11 f = .opposed ↔ Opposed check_5ece0de69ede_11 f :=
  opposed_iff _ _
example : probes check_5ece0de69ede_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第十四条（节选）　农村牧区饲养动物的个人应当配合嘎查村级动物防疫员做好动物的免疫、采样、疫情巡查、报告等工作，并做好动物保定工作。
并列义务
-/
def check_5ece0de69ede_14 : Clause := .both "农村牧区饲养动物的个人" "配合嘎查村级动物防疫员做好动物的免疫、采样、疫情巡查、报告等工作" "做好动物保定工作"
theorem rule_5ece0de69ede_14 (f : Key → Fact) :
    evaluate check_5ece0de69ede_14 f = .opposed ↔ Opposed check_5ece0de69ede_14 f :=
  opposed_iff _ _
example : probes check_5ece0de69ede_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十五条（节选）　疑似重大动物疫情的，应当及时采集病料送自治区动物疫病预防控制机构进行诊断。
条件义务
-/
def check_5ece0de69ede_25 : Clause := .duty "疑似重大动物疫情的" "" "及时采集病料送自治区动物疫病预防控制机构进行诊断"
theorem rule_5ece0de69ede_25 (f : Key → Fact) :
    evaluate check_5ece0de69ede_25 f = .opposed ↔ Opposed check_5ece0de69ede_25 f :=
  opposed_iff _ _
example : probes check_5ece0de69ede_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第三十四条（节选）　执业兽医从事动物诊疗等经营活动或者乡村兽医在苏木乡镇、嘎查村从事动物诊疗活动的，应当向所在地旗县级人民政府农牧主管部门备案。
条件义务
-/
def check_5ece0de69ede_34 : Clause := .duty "执业兽医从事动物诊疗等经营活动或者乡村兽医在苏木乡镇、嘎查村从事动物诊疗活动的" "" "向所在地旗县级人民政府农牧主管部门备案"
theorem rule_5ece0de69ede_34 (f : Key → Fact) :
    evaluate check_5ece0de69ede_34 f = .opposed ↔ Opposed check_5ece0de69ede_34 f :=
  opposed_iff _ _
example : probes check_5ece0de69ede_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第四十条（节选）　未经检查和消毒的，不得进入。
条件禁止
-/
def check_5ece0de69ede_40 : Clause := .ban "未经检查和消毒的" "" "进入"
theorem rule_5ece0de69ede_40 (f : Key → Fact) :
    evaluate check_5ece0de69ede_40 f = .opposed ↔ Opposed check_5ece0de69ede_40 f :=
  opposed_iff _ _
example : probes check_5ece0de69ede_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第五条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_ac0b4c0a419e_5 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_ac0b4c0a419e_5 (f : Key → Fact) :
    evaluate check_ac0b4c0a419e_5 f = .opposed ↔ Opposed check_ac0b4c0a419e_5 f :=
  opposed_iff _ _
example : probes check_ac0b4c0a419e_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第十九条（节选）　家庭暴力受害人请求紧急救助的，负有救助职责的有关部门和单位应当及时提供救助。
条件义务
-/
def check_ac0b4c0a419e_19 : Clause := .duty "家庭暴力受害人请求紧急救助的" "负有救助职责的有关部门和单位" "及时提供救助"
theorem rule_ac0b4c0a419e_19 (f : Key → Fact) :
    evaluate check_ac0b4c0a419e_19 f = .opposed ↔ Opposed check_ac0b4c0a419e_19 f :=
  opposed_iff _ _
example : probes check_ac0b4c0a419e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十三条（节选）　居民委员会、嘎查村民委员会、申请人和被申请人所在单位发现被申请人违反人身安全保护令的，应当及时向作出人身安全保护令的人民法院报告。
条件义务
-/
def check_ac0b4c0a419e_33 : Clause := .duty "居民委员会、嘎查村民委员会、申请人和被申请人所在单位发现被申请人违反人身安全保护令的" "" "及时向作出人身安全保护令的人民法院报告"
theorem rule_ac0b4c0a419e_33 (f : Key → Fact) :
    evaluate check_ac0b4c0a419e_33 f = .opposed ↔ Opposed check_ac0b4c0a419e_33 f :=
  opposed_iff _ _
example : probes check_ac0b4c0a419e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第二十五条（节选）　多方共同委托的，应当经各方委托人共同确认。
条件义务
-/
def check_0db48b5bed72_25 : Clause := .duty "多方共同委托的" "" "经各方委托人共同确认"
theorem rule_0db48b5bed72_25 (f : Key → Fact) :
    evaluate check_0db48b5bed72_25 f = .opposed ↔ Opposed check_0db48b5bed72_25 f :=
  opposed_iff _ _
example : probes check_0db48b5bed72_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三十条（节选）　委托人不同意的，应当终止鉴定。
条件义务
-/
def check_0db48b5bed72_30 : Clause := .duty "委托人不同意的" "" "终止鉴定"
theorem rule_0db48b5bed72_30 (f : Key → Fact) :
    evaluate check_0db48b5bed72_30 f = .opposed ↔ Opposed check_0db48b5bed72_30 f :=
  opposed_iff _ _
example : probes check_0db48b5bed72_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第三十七条（节选）　多人参加鉴定有不同意见的，应当注明。
条件义务
-/
def check_0db48b5bed72_37 : Clause := .duty "多人参加鉴定有不同意见的" "" "注明"
theorem rule_0db48b5bed72_37 (f : Key → Fact) :
    evaluate check_0db48b5bed72_37 f = .opposed ↔ Opposed check_0db48b5bed72_37 f :=
  opposed_iff _ _
example : probes check_0db48b5bed72_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第四十一条（节选）　委托人认为需要重新鉴定的，应当委托原司法鉴定机构以外的司法鉴定机构进行。
条件义务
-/
def check_0db48b5bed72_41 : Clause := .duty "委托人认为需要重新鉴定的" "" "委托原司法鉴定机构以外的司法鉴定机构进行"
theorem rule_0db48b5bed72_41 (f : Key → Fact) :
    evaluate check_0db48b5bed72_41 f = .opposed ↔ Opposed check_0db48b5bed72_41 f :=
  opposed_iff _ _
example : probes check_0db48b5bed72_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十条（节选）　司法行政部门应当将司法鉴定机构、司法鉴定人的信用信息归集到信用信息共享平台，并依法采取信用激励和惩戒措施。
并列义务
-/
def check_0db48b5bed72_50 : Clause := .both "司法行政部门" "将司法鉴定机构、司法鉴定人的信用信息归集到信用信息共享平台" "依法采取信用激励和惩戒措施"
theorem rule_0db48b5bed72_50 (f : Key → Fact) :
    evaluate check_0db48b5bed72_50 f = .opposed ↔ Opposed check_0db48b5bed72_50 f :=
  opposed_iff _ _
example : probes check_0db48b5bed72_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第二十七条（节选）　执法检查组的工作人员在执法检查过程中有违法违纪行为的，人民代表大会常务委员会应当责成有关部门及时纠正并对相关人员作出处理。
条件义务
-/
def check_1c0ce60d7837_27 : Clause := .duty "执法检查组的工作人员在执法检查过程中有违法违纪行为的" "人民代表大会常务委员会" "责成有关部门及时纠正并对相关人员作出处理"
theorem rule_1c0ce60d7837_27 (f : Key → Fact) :
    evaluate check_1c0ce60d7837_27 f = .opposed ↔ Opposed check_1c0ce60d7837_27 f :=
  opposed_iff _ _
example : probes check_1c0ce60d7837_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十四条（节选）　制定机关同意对规范性文件予以修改或者废止的，应当提出书面处理计划。
条件义务
-/
def check_db7642a8880c_34 : Clause := .duty "制定机关同意对规范性文件予以修改或者废止的" "" "提出书面处理计划"
theorem rule_db7642a8880c_34 (f : Key → Fact) :
    evaluate check_db7642a8880c_34 f = .opposed ↔ Opposed check_db7642a8880c_34 f :=
  opposed_iff _ _
example : probes check_db7642a8880c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第四十四条（节选）　备案审查工作机构、相关机构应当做好相关资料的整理工作，并移交人民代表大会常务委员会办公厅（室）存档。
并列义务
-/
def check_db7642a8880c_44 : Clause := .both "备案审查工作机构、相关机构" "做好相关资料的整理工作" "移交人民代表大会常务委员会办公厅（室）存档"
theorem rule_db7642a8880c_44 (f : Key → Fact) :
    evaluate check_db7642a8880c_44 f = .opposed ↔ Opposed check_db7642a8880c_44 f :=
  opposed_iff _ _
example : probes check_db7642a8880c_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第十条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_7af522fa468a_10 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_7af522fa468a_10 (f : Key → Fact) :
    evaluate check_7af522fa468a_10 f = .opposed ↔ Opposed check_7af522fa468a_10 f :=
  opposed_iff _ _
example : probes check_7af522fa468a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第五十三条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_7af522fa468a_53 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_7af522fa468a_53 (f : Key → Fact) :
    evaluate check_7af522fa468a_53 f = .opposed ↔ Opposed check_7af522fa468a_53 f :=
  opposed_iff _ _
example : probes check_7af522fa468a_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二十七条（节选）　造成生态破坏的，相关责任人应当依法承担生态恢复治理责任。
条件义务
-/
def check_67ce7b90eb86_27 : Clause := .duty "造成生态破坏的" "相关责任人" "依法承担生态恢复治理责任"
theorem rule_67ce7b90eb86_27 (f : Key → Fact) :
    evaluate check_67ce7b90eb86_27 f = .opposed ↔ Opposed check_67ce7b90eb86_27 f :=
  opposed_iff _ _
example : probes check_67ce7b90eb86_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第十六条（节选）　在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的，应当优先使用低噪声施工工艺和设备。
条件义务
-/
def check_66d365ca3cf3_16 : Clause := .duty "在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的" "" "优先使用低噪声施工工艺和设备"
theorem rule_66d365ca3cf3_16 (f : Key → Fact) :
    evaluate check_66d365ca3cf3_16 f = .opposed ↔ Opposed check_66d365ca3cf3_16 f :=
  opposed_iff _ _
example : probes check_66d365ca3cf3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十条（节选）　污泥属于危险废物的，应当按照危险废物管理。
条件义务
-/
def check_36263f3e8730_40 : Clause := .duty "污泥属于危险废物的" "" "按照危险废物管理"
theorem rule_36263f3e8730_40 (f : Key → Fact) :
    evaluate check_36263f3e8730_40 f = .opposed ↔ Opposed check_36263f3e8730_40 f :=
  opposed_iff _ _
example : probes check_36263f3e8730_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第十条（节选）　被征收房屋设有合法抵押权的，房屋征收部门应当告知抵押权人。
条件义务
-/
def check_ffa789dfe62e_10 : Clause := .duty "被征收房屋设有合法抵押权的" "房屋征收部门" "告知抵押权人"
theorem rule_ffa789dfe62e_10 (f : Key → Fact) :
    evaluate check_ffa789dfe62e_10 f = .opposed ↔ Opposed check_ffa789dfe62e_10 f :=
  opposed_iff _ _
example : probes check_ffa789dfe62e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十四条（节选）　征收非住宅房屋造成停产停业损失的，应当根据房屋被征收前的效益、停产停业期限等因素给予补偿。
条件义务
-/
def check_ffa789dfe62e_34 : Clause := .duty "征收非住宅房屋造成停产停业损失的" "" "根据房屋被征收前的效益、停产停业期限等因素给予补偿"
theorem rule_ffa789dfe62e_34 (f : Key → Fact) :
    evaluate check_ffa789dfe62e_34 f = .opposed ↔ Opposed check_ffa789dfe62e_34 f :=
  opposed_iff _ _
example : probes check_ffa789dfe62e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第十二条（节选）　国防动员计划和国防动员实施预案确需修改的，应当按照原审批程序报批。
条件义务
-/
def check_12c85ed2d521_12 : Clause := .duty "国防动员计划和国防动员实施预案确需修改的" "" "按照原审批程序报批"
theorem rule_12c85ed2d521_12 (f : Key → Fact) :
    evaluate check_12c85ed2d521_12 f = .opposed ↔ Opposed check_12c85ed2d521_12 f :=
  opposed_iff _ _
example : probes check_12c85ed2d521_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第二十二条（节选）　联系方式发生变化的，应当及时报告。
条件义务
-/
def check_12c85ed2d521_22 : Clause := .duty "联系方式发生变化的" "" "及时报告"
theorem rule_12c85ed2d521_22 (f : Key → Fact) :
    evaluate check_12c85ed2d521_22 f = .opposed ↔ Opposed check_12c85ed2d521_22 f :=
  opposed_iff _ _
example : probes check_12c85ed2d521_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第十五条（节选）　企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
条件义务
-/
def check_9e57b1f6a8cd_15 : Clause := .duty "企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的" "" "采取相应的土壤污染防治措施"
theorem rule_9e57b1f6a8cd_15 (f : Key → Fact) :
    evaluate check_9e57b1f6a8cd_15 f = .opposed ↔ Opposed check_9e57b1f6a8cd_15 f :=
  opposed_iff _ _
example : probes check_9e57b1f6a8cd_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十八条（节选）　经调查表明污染物含量超过土壤污染风险管控标准的，应当组织开展土壤污染风险评估。
条件义务
-/
def check_9e57b1f6a8cd_28 : Clause := .duty "经调查表明污染物含量超过土壤污染风险管控标准的" "" "组织开展土壤污染风险评估"
theorem rule_9e57b1f6a8cd_28 (f : Key → Fact) :
    evaluate check_9e57b1f6a8cd_28 f = .opposed ↔ Opposed check_9e57b1f6a8cd_28 f :=
  opposed_iff _ _
example : probes check_9e57b1f6a8cd_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第三十二条（节选）　各级人民政府及其有关部门应当鼓励对严格管控类农用地采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕、轮牧休牧等风险管控措施，并给予相应的政策支持。
并列义务
-/
def check_9e57b1f6a8cd_32 : Clause := .both "各级人民政府及其有关部门" "鼓励对严格管控类农用地采取调整种植结构、退耕还林还草、退耕还湿、轮作休耕、轮牧休牧等风险管控措施" "给予相应的政策支持"
theorem rule_9e57b1f6a8cd_32 (f : Key → Fact) :
    evaluate check_9e57b1f6a8cd_32 f = .opposed ↔ Opposed check_9e57b1f6a8cd_32 f :=
  opposed_iff _ _
example : probes check_9e57b1f6a8cd_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第十二条（节选）　已建农牧业地下水灌溉工程尚未采用高效节水技术的，应当逐步开展高效节水改造。
条件义务
-/
def check_68fb8c479f28_12 : Clause := .duty "已建农牧业地下水灌溉工程尚未采用高效节水技术的" "" "逐步开展高效节水改造"
theorem rule_68fb8c479f28_12 (f : Key → Fact) :
    evaluate check_68fb8c479f28_12 f = .opposed ↔ Opposed check_68fb8c479f28_12 f :=
  opposed_iff _ _
example : probes check_68fb8c479f28_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第十五条（节选）　有条件的，应当将地下水水源替换为非常规水源或者地表水水源。
条件义务
-/
def check_68fb8c479f28_15 : Clause := .duty "有条件的" "" "将地下水水源替换为非常规水源或者地表水水源"
theorem rule_68fb8c479f28_15 (f : Key → Fact) :
    evaluate check_68fb8c479f28_15 f = .opposed ↔ Opposed check_68fb8c479f28_15 f :=
  opposed_iff _ _
example : probes check_68fb8c479f28_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第十八条（节选）　已有地下水取水工程未安装计量设施的，应当按照旗县级以上人民政府水行政主管部门规定的期限安装。
条件义务
-/
def check_68fb8c479f28_18 : Clause := .duty "已有地下水取水工程未安装计量设施的" "" "按照旗县级以上人民政府水行政主管部门规定的期限安装"
theorem rule_68fb8c479f28_18 (f : Key → Fact) :
    evaluate check_68fb8c479f28_18 f = .opposed ↔ Opposed check_68fb8c479f28_18 f :=
  opposed_iff _ _
example : probes check_68fb8c479f28_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第十九条（节选）　单位或者个人申请新装用电设施或者增容用电用于取用地下水进行农牧业灌溉的，应当申请取水。
条件义务
-/
def check_68fb8c479f28_19 : Clause := .duty "单位或者个人申请新装用电设施或者增容用电用于取用地下水进行农牧业灌溉的" "" "申请取水"
theorem rule_68fb8c479f28_19 (f : Key → Fact) :
    evaluate check_68fb8c479f28_19 f = .opposed ↔ Opposed check_68fb8c479f28_19 f :=
  opposed_iff _ _
example : probes check_68fb8c479f28_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十条（节选）　农村牧区建设生活垃圾集中堆存地的，应当同时建设符合要求的防渗工程。
条件义务
-/
def check_68fb8c479f28_30 : Clause := .duty "农村牧区建设生活垃圾集中堆存地的" "" "同时建设符合要求的防渗工程"
theorem rule_68fb8c479f28_30 (f : Key → Fact) :
    evaluate check_68fb8c479f28_30 f = .opposed ↔ Opposed check_68fb8c479f28_30 f :=
  opposed_iff _ _
example : probes check_68fb8c479f28_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第十五条（节选）　已有的生活垃圾分类收集设施和场所不符合生活垃圾分类标准的，应当升级改造。
条件义务
-/
def check_e14b1fca1121_15 : Clause := .duty "已有的生活垃圾分类收集设施和场所不符合生活垃圾分类标准的" "" "升级改造"
theorem rule_e14b1fca1121_15 (f : Key → Fact) :
    evaluate check_e14b1fca1121_15 f = .opposed ↔ Opposed check_e14b1fca1121_15 f :=
  opposed_iff _ _
example : probes check_e14b1fca1121_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四十条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向城市、旗县人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府申请办理建设工程规划许可证。
条件义务
-/
def check_cb61adabdd67_40 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的" "建设单位或者个人" "向城市、旗县人民政府城乡规划主管部门或者自治区人民政府确定的镇人民政府申请办理建设工程规划许可证"
theorem rule_cb61adabdd67_40 (f : Key → Fact) :
    evaluate check_cb61adabdd67_40 f = .opposed ↔ Opposed check_cb61adabdd67_40 f :=
  opposed_iff _ _
example : probes check_cb61adabdd67_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四十五条（节选）　建设单位应当在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料，并报送同级城镇建设档案机构存档。
并列义务
-/
def check_cb61adabdd67_45 : Clause := .both "建设单位" "在竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料" "报送同级城镇建设档案机构存档"
theorem rule_cb61adabdd67_45 (f : Key → Fact) :
    evaluate check_cb61adabdd67_45 f = .opposed ↔ Opposed check_cb61adabdd67_45 f :=
  opposed_iff _ _
example : probes check_cb61adabdd67_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第四十六条（节选）　临时建设影响近期建设或者控制性详细规划的实施以及交通、市容、安全等的，不得批准。
条件禁止
-/
def check_cb61adabdd67_46 : Clause := .ban "临时建设影响近期建设或者控制性详细规划的实施以及交通、市容、安全等的" "" "批准"
theorem rule_cb61adabdd67_46 (f : Key → Fact) :
    evaluate check_cb61adabdd67_46 f = .opposed ↔ Opposed check_cb61adabdd67_46 f :=
  opposed_iff _ _
example : probes check_cb61adabdd67_46 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二十七条（节选）　住房和城乡建设主管部门应当会同有关部门建立商品房预售所得款项的监管制度，并对房地产开发企业预售监管资金收支情况进行核实。
并列义务
-/
def check_d7887108c40f_27 : Clause := .both "住房和城乡建设主管部门" "会同有关部门建立商品房预售所得款项的监管制度" "对房地产开发企业预售监管资金收支情况进行核实"
theorem rule_d7887108c40f_27 (f : Key → Fact) :
    evaluate check_d7887108c40f_27 f = .opposed ↔ Opposed check_d7887108c40f_27 f :=
  opposed_iff _ _
example : probes check_d7887108c40f_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_bf8296c44935_11 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_bf8296c44935_11 (f : Key → Fact) :
    evaluate check_bf8296c44935_11 f = .opposed ↔ Opposed check_bf8296c44935_11 f :=
  opposed_iff _ _
example : probes check_bf8296c44935_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二十二条（节选）　由于热源单位或者供热单位原因造成连续停热超过二十四小时的，供热单位应当自停热之日起按日退还热用户热费。
条件义务
-/
def check_bf8296c44935_22 : Clause := .duty "由于热源单位或者供热单位原因造成连续停热超过二十四小时的" "供热单位" "自停热之日起按日退还热用户热费"
theorem rule_bf8296c44935_22 (f : Key → Fact) :
    evaluate check_bf8296c44935_22 f = .opposed ↔ Opposed check_bf8296c44935_22 f :=
  opposed_iff _ _
example : probes check_bf8296c44935_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二十五条（节选）　由于供热单位原因造成温度不达标的，供热单位应当退还温度不达标期的热费。
条件义务
-/
def check_bf8296c44935_25 : Clause := .duty "由于供热单位原因造成温度不达标的" "供热单位" "退还温度不达标期的热费"
theorem rule_bf8296c44935_25 (f : Key → Fact) :
    evaluate check_bf8296c44935_25 f = .opposed ↔ Opposed check_bf8296c44935_25 f :=
  opposed_iff _ _
example : probes check_bf8296c44935_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第三十三条（节选）　热用户逾期未交纳热费的，应当按照供用热合同约定支付违约金。
条件义务
-/
def check_bf8296c44935_33 : Clause := .duty "热用户逾期未交纳热费的" "" "按照供用热合同约定支付违约金"
theorem rule_bf8296c44935_33 (f : Key → Fact) :
    evaluate check_bf8296c44935_33 f = .opposed ↔ Opposed check_bf8296c44935_33 f :=
  opposed_iff _ _
example : probes check_bf8296c44935_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第四十六条（节选）　建设工程施工可能影响供热设施安全的，施工单位应当采取安全保护措施。
条件义务
-/
def check_bf8296c44935_46 : Clause := .duty "建设工程施工可能影响供热设施安全的" "施工单位" "采取安全保护措施"
theorem rule_bf8296c44935_46 (f : Key → Fact) :
    evaluate check_bf8296c44935_46 f = .opposed ↔ Opposed check_bf8296c44935_46 f :=
  opposed_iff _ _
example : probes check_bf8296c44935_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十六条（节选）　用人单位解散、破产、关闭的，应当依法优先安排清偿欠缴的职工基本医疗保险费。
条件义务
-/
def check_0900a18a86fb_26 : Clause := .duty "用人单位解散、破产、关闭的" "" "依法优先安排清偿欠缴的职工基本医疗保险费"
theorem rule_0900a18a86fb_26 (f : Key → Fact) :
    evaluate check_0900a18a86fb_26 f = .opposed ↔ Opposed check_0900a18a86fb_26 f :=
  opposed_iff _ _
example : probes check_0900a18a86fb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第九条（节选）　城镇绿化主管部门应当向社会公开投诉、举报的受理渠道，并依法及时处理。
并列义务
-/
def check_06852a159302_9 : Clause := .both "城镇绿化主管部门" "向社会公开投诉、举报的受理渠道" "依法及时处理"
theorem rule_06852a159302_9 (f : Key → Fact) :
    evaluate check_06852a159302_9 f = .opposed ↔ Opposed check_06852a159302_9 f :=
  opposed_iff _ _
example : probes check_06852a159302_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十五条（节选）　因调整绿线减少规划绿地的，应当落实新的规划绿地。
条件义务
-/
def check_06852a159302_15 : Clause := .duty "因调整绿线减少规划绿地的" "" "落实新的规划绿地"
theorem rule_06852a159302_15 (f : Key → Fact) :
    evaluate check_06852a159302_15 f = .opposed ↔ Opposed check_06852a159302_15 f :=
  opposed_iff _ _
example : probes check_06852a159302_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十七条（节选）　设计方案确需改变的，应当经原批准机关批准。
条件义务
-/
def check_06852a159302_17 : Clause := .duty "设计方案确需改变的" "" "经原批准机关批准"
theorem rule_06852a159302_17 (f : Key → Fact) :
    evaluate check_06852a159302_17 f = .opposed ↔ Opposed check_06852a159302_17 f :=
  opposed_iff _ _
example : probes check_06852a159302_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十五条（节选）　盟行政公署、设区的市人民政府城镇绿化主管部门应当科学制定、定期公布本行政区域城镇绿化适用植物名录，并动态调整。
并列义务
-/
def check_06852a159302_25 : Clause := .both "盟行政公署、设区的市人民政府城镇绿化主管部门" "科学制定、定期公布本行政区域城镇绿化适用植物名录" "动态调整"
theorem rule_06852a159302_25 (f : Key → Fact) :
    evaluate check_06852a159302_25 f = .opposed ↔ Opposed check_06852a159302_25 f :=
  opposed_iff _ _
example : probes check_06852a159302_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十二条（节选）　绿化管护单位应当按照技术规范定期对绿地、树木进行管护，并做好防火工作。
并列义务
-/
def check_06852a159302_32 : Clause := .both "绿化管护单位" "按照技术规范定期对绿地、树木进行管护" "做好防火工作"
theorem rule_06852a159302_32 (f : Key → Fact) :
    evaluate check_06852a159302_32 f = .opposed ↔ Opposed check_06852a159302_32 f :=
  opposed_iff _ _
example : probes check_06852a159302_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十六条（节选）　因城镇建设、影响居住安全和设施安全等原因确需移植城镇树木的，应当经城镇绿化主管部门批准。
条件义务
-/
def check_06852a159302_36 : Clause := .duty "因城镇建设、影响居住安全和设施安全等原因确需移植城镇树木的" "" "经城镇绿化主管部门批准"
theorem rule_06852a159302_36 (f : Key → Fact) :
    evaluate check_06852a159302_36 f = .opposed ↔ Opposed check_06852a159302_36 f :=
  opposed_iff _ _
example : probes check_06852a159302_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第五十七条（节选）　临时占用城镇绿地造成相关绿地设施损坏的，占用单位和个人应当承担赔偿责任。
条件义务
-/
def check_06852a159302_57 : Clause := .duty "临时占用城镇绿地造成相关绿地设施损坏的" "占用单位和个人" "承担赔偿责任"
theorem rule_06852a159302_57 (f : Key → Fact) :
    evaluate check_06852a159302_57 f = .opposed ↔ Opposed check_06852a159302_57 f :=
  opposed_iff _ _
example : probes check_06852a159302_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十九条（节选）　有关国家机关依法在保护区履行法定职责的，保护区管理机构应当提供必要便利。
条件义务
-/
def check_f312c8f03281_29 : Clause := .duty "有关国家机关依法在保护区履行法定职责的" "保护区管理机构" "提供必要便利"
theorem rule_f312c8f03281_29 (f : Key → Fact) :
    evaluate check_f312c8f03281_29 f = .opposed ↔ Opposed check_f312c8f03281_29 f :=
  opposed_iff _ _
example : probes check_f312c8f03281_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第二十七条（节选）　生产经营单位应当依法参加工伤保险，并为从业人员缴纳保险费。
并列义务
-/
def check_fafc701849f9_27 : Clause := .both "生产经营单位" "依法参加工伤保险" "为从业人员缴纳保险费"
theorem rule_fafc701849f9_27 (f : Key → Fact) :
    evaluate check_fafc701849f9_27 f = .opposed ↔ Opposed check_fafc701849f9_27 f :=
  opposed_iff _ _
example : probes check_fafc701849f9_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第五十九条（节选）　单位和个人应当支持、配合、协助生产安全事故的应急救援工作，并提供必要的便利条件。
并列义务
-/
def check_fafc701849f9_59 : Clause := .both "单位和个人" "支持、配合、协助生产安全事故的应急救援工作" "提供必要的便利条件"
theorem rule_fafc701849f9_59 (f : Key → Fact) :
    evaluate check_fafc701849f9_59 f = .opposed ↔ Opposed check_fafc701849f9_59 f :=
  opposed_iff _ _
example : probes check_fafc701849f9_59 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。
条件义务
-/
def check_2e018201071f_30 : Clause := .duty "宗教活动场所终止或者变更登记内容的" "" "到原登记管理机关办理相应的注销或者变更登记手续"
theorem rule_2e018201071f_30 (f : Key → Fact) :
    evaluate check_2e018201071f_30 f = .opposed ↔ Opposed check_2e018201071f_30 f :=
  opposed_iff _ _
example : probes check_2e018201071f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十六条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_2e018201071f_36 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_2e018201071f_36 (f : Key → Fact) :
    evaluate check_2e018201071f_36 f = .opposed ↔ Opposed check_2e018201071f_36 f :=
  opposed_iff _ _
example : probes check_2e018201071f_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十二条（节选）　宗教团体、宗教院校、宗教活动场所接受境外捐赠金额超过10万元的，应当报旗县级以上人民政府宗教事务部门审批。
条件义务
-/
def check_2e018201071f_52 : Clause := .duty "宗教团体、宗教院校、宗教活动场所接受境外捐赠金额超过10万元的" "" "报旗县级以上人民政府宗教事务部门审批"
theorem rule_2e018201071f_52 (f : Key → Fact) :
    evaluate check_2e018201071f_52 f = .opposed ↔ Opposed check_2e018201071f_52 f :=
  opposed_iff _ _
example : probes check_2e018201071f_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第二十一条（节选）　平时开发利用人民防空工程或者人民防空工程使用权变更的，应当向人民防空主管部门备案。
条件义务
-/
def check_1ea174deb3c7_21 : Clause := .duty "平时开发利用人民防空工程或者人民防空工程使用权变更的" "" "向人民防空主管部门备案"
theorem rule_1ea174deb3c7_21 (f : Key → Fact) :
    evaluate check_1ea174deb3c7_21 f = .opposed ↔ Opposed check_1ea174deb3c7_21 f :=
  opposed_iff _ _
example : probes check_1ea174deb3c7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第四十五条（节选）　经批准拆除公共体育场地设施或者改变其功能、用途的，应当依照国家有关法律、法规的规定先行择地就近重建。
条件义务
-/
def check_35eaa63dfc74_45 : Clause := .duty "经批准拆除公共体育场地设施或者改变其功能、用途的" "" "依照国家有关法律、法规的规定先行择地就近重建"
theorem rule_35eaa63dfc74_45 (f : Key → Fact) :
    evaluate check_35eaa63dfc74_45 f = .opposed ↔ Opposed check_35eaa63dfc74_45 f :=
  opposed_iff _ _
example : probes check_35eaa63dfc74_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第十八条（节选）　承包方暂不能耕种的，应当委托他人代耕。
条件义务
-/
def check_b4e427d19eb2_18 : Clause := .duty "承包方暂不能耕种的" "" "委托他人代耕"
theorem rule_b4e427d19eb2_18 (f : Key → Fact) :
    evaluate check_b4e427d19eb2_18 f = .opposed ↔ Opposed check_b4e427d19eb2_18 f :=
  opposed_iff _ _
example : probes check_b4e427d19eb2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第二十三条（节选）　转让土地承包经营权的，承包方应当向发包方提交书面申请。
条件义务
-/
def check_b4e427d19eb2_23 : Clause := .duty "转让土地承包经营权的" "承包方" "向发包方提交书面申请"
theorem rule_b4e427d19eb2_23 (f : Key → Fact) :
    evaluate check_b4e427d19eb2_23 f = .opposed ↔ Opposed check_b4e427d19eb2_23 f :=
  opposed_iff _ _
example : probes check_b4e427d19eb2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_54f2369f4c56_20 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_54f2369f4c56_20 (f : Key → Fact) :
    evaluate check_54f2369f4c56_20 f = .opposed ↔ Opposed check_54f2369f4c56_20 f :=
  opposed_iff _ _
example : probes check_54f2369f4c56_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十二条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_54f2369f4c56_22 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_54f2369f4c56_22 (f : Key → Fact) :
    evaluate check_54f2369f4c56_22 f = .opposed ↔ Opposed check_54f2369f4c56_22 f :=
  opposed_iff _ _
example : probes check_54f2369f4c56_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二十三条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_54f2369f4c56_23 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_54f2369f4c56_23 (f : Key → Fact) :
    evaluate check_54f2369f4c56_23 f = .opposed ↔ Opposed check_54f2369f4c56_23 f :=
  opposed_iff _ _
example : probes check_54f2369f4c56_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十八条（节选）　苏木乡镇人民政府应当将永久基本农田的位置、范围向社会公告，并设立保护标志。
并列义务
-/
def check_6e04ed47fe64_18 : Clause := .both "苏木乡镇人民政府" "将永久基本农田的位置、范围向社会公告" "设立保护标志"
theorem rule_6e04ed47fe64_18 (f : Key → Fact) :
    evaluate check_6e04ed47fe64_18 f = .opposed ↔ Opposed check_6e04ed47fe64_18 f :=
  opposed_iff _ _
example : probes check_6e04ed47fe64_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第二十三条（节选）　因挖损、塌陷、压占等造成土地破坏的，用地单位和个人应当按照国家和自治区有关规定负责复垦。
条件义务
-/
def check_6e04ed47fe64_23 : Clause := .duty "因挖损、塌陷、压占等造成土地破坏的" "用地单位和个人" "按照国家和自治区有关规定负责复垦"
theorem rule_6e04ed47fe64_23 (f : Key → Fact) :
    evaluate check_6e04ed47fe64_23 f = .opposed ↔ Opposed check_6e04ed47fe64_23 f :=
  opposed_iff _ _
example : probes check_6e04ed47fe64_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第三十四条（节选）　有关费用未足额到位的，不得批准征收土地。
条件禁止
-/
def check_6e04ed47fe64_34 : Clause := .ban "有关费用未足额到位的" "" "批准征收土地"
theorem rule_6e04ed47fe64_34 (f : Key → Fact) :
    evaluate check_6e04ed47fe64_34 f = .opposed ↔ Opposed check_6e04ed47fe64_34 f :=
  opposed_iff _ _
example : probes check_6e04ed47fe64_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十九条（节选）　临时使用国有土地的，应当与有关人民政府自然资源主管部门签订临时使用土地合同。
条件义务
-/
def check_6e04ed47fe64_49 : Clause := .duty "临时使用国有土地的" "" "与有关人民政府自然资源主管部门签订临时使用土地合同"
theorem rule_6e04ed47fe64_49 (f : Key → Fact) :
    evaluate check_6e04ed47fe64_49 f = .opposed ↔ Opposed check_6e04ed47fe64_49 f :=
  opposed_iff _ _
example : probes check_6e04ed47fe64_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十八条（节选）　符合法定条件的，人民法院应当作出人身安全保护令并依法执行。
条件义务
-/
def check_f4b089e6a679_58 : Clause := .duty "符合法定条件的" "人民法院" "作出人身安全保护令并依法执行"
theorem rule_f4b089e6a679_58 (f : Key → Fact) :
    evaluate check_f4b089e6a679_58 f = .opposed ↔ Opposed check_f4b089e6a679_58 f :=
  opposed_iff _ _
example : probes check_f4b089e6a679_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十条（节选）　被救助妇女养育未成年子女的，应当一并开展司法救助工作。
条件义务
-/
def check_f4b089e6a679_60 : Clause := .duty "被救助妇女养育未成年子女的" "" "一并开展司法救助工作"
theorem rule_f4b089e6a679_60 (f : Key → Fact) :
    evaluate check_f4b089e6a679_60 f = .opposed ↔ Opposed check_f4b089e6a679_60 f :=
  opposed_iff _ _
example : probes check_f4b089e6a679_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十七条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_f4b089e6a679_67 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_f4b089e6a679_67 (f : Key → Fact) :
    evaluate check_f4b089e6a679_67 f = .opposed ↔ Opposed check_f4b089e6a679_67 f :=
  opposed_iff _ _
example : probes check_f4b089e6a679_67 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十条（节选）　企业、事业单位、社会组织应当研究工会的意见，并将处理结果及时书面通知工会。
并列义务
-/
def check_f543a1a9dfc6_20 : Clause := .both "企业、事业单位、社会组织" "研究工会的意见" "将处理结果及时书面通知工会"
theorem rule_f543a1a9dfc6_20 (f : Key → Fact) :
    evaluate check_f543a1a9dfc6_20 f = .opposed ↔ Opposed check_f543a1a9dfc6_20 f :=
  opposed_iff _ _
example : probes check_f543a1a9dfc6_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十六条（节选）　在国外定居的归侨、侨眷职工没有委托国内亲友代领离休金、退休金、养老金的，发放单位应当汇给本人。
条件义务
-/
def check_a6b2de6fe3bb_16 : Clause := .duty "在国外定居的归侨、侨眷职工没有委托国内亲友代领离休金、退休金、养老金的" "发放单位" "汇给本人"
theorem rule_a6b2de6fe3bb_16 (f : Key → Fact) :
    evaluate check_a6b2de6fe3bb_16 f = .opposed ↔ Opposed check_a6b2de6fe3bb_16 f :=
  opposed_iff _ _
example : probes check_a6b2de6fe3bb_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第十八条（节选）　归侨、侨眷职工出境探亲、定居的，其所在的工作单位和有关部门应当按照国家和自治区的有关规定办理。
条件义务
-/
def check_a6b2de6fe3bb_18 : Clause := .duty "归侨、侨眷职工出境探亲、定居的" "其所在的工作单位和有关部门" "按照国家和自治区的有关规定办理"
theorem rule_a6b2de6fe3bb_18 (f : Key → Fact) :
    evaluate check_a6b2de6fe3bb_18 f = .opposed ↔ Opposed check_a6b2de6fe3bb_18 f :=
  opposed_iff _ _
example : probes check_a6b2de6fe3bb_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十六条（节选）　嘎查村民选举委员会成员被确定为嘎查村民委员会成员候选人的，应当退出嘎查村民选举委员会。
条件义务
-/
def check_701d4899eb57_16 : Clause := .duty "嘎查村民选举委员会成员被确定为嘎查村民委员会成员候选人的" "" "退出嘎查村民选举委员会"
theorem rule_701d4899eb57_16 (f : Key → Fact) :
    evaluate check_701d4899eb57_16 f = .opposed ↔ Opposed check_701d4899eb57_16 f :=
  opposed_iff _ _
example : probes check_701d4899eb57_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第五十六条（节选）　嘎查村民委员会应当保证所公布事项的真实性，并接受嘎查村民的查询。
并列义务
-/
def check_701d4899eb57_56 : Clause := .both "嘎查村民委员会" "保证所公布事项的真实性" "接受嘎查村民的查询"
theorem rule_701d4899eb57_56 (f : Key → Fact) :
    evaluate check_701d4899eb57_56 f = .opposed ↔ Opposed check_701d4899eb57_56 f :=
  opposed_iff _ _
example : probes check_701d4899eb57_56 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第二十二条（节选）　患有传染病以及其他不宜从事儿童保教工作疾病的，不得从事儿童保教工作。
条件禁止
-/
def check_1465f11e94df_22 : Clause := .ban "患有传染病以及其他不宜从事儿童保教工作疾病的" "" "从事儿童保教工作"
theorem rule_1465f11e94df_22 (f : Key → Fact) :
    evaluate check_1465f11e94df_22 f = .opposed ↔ Opposed check_1465f11e94df_22 f :=
  opposed_iff _ _
example : probes check_1465f11e94df_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第二十四条（节选）　鉴定委员会成员与当事人有利害关系的，应当回避。
条件义务
-/
def check_1465f11e94df_24 : Clause := .duty "鉴定委员会成员与当事人有利害关系的" "" "回避"
theorem rule_1465f11e94df_24 (f : Key → Fact) :
    evaluate check_1465f11e94df_24 f = .opposed ↔ Opposed check_1465f11e94df_24 f :=
  opposed_iff _ _
example : probes check_1465f11e94df_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十七条（节选）　造成地下水超采、地面沉降、水体污染的，应当承担治理责任。
条件义务
-/
def check_f3810f119ebd_17 : Clause := .duty "造成地下水超采、地面沉降、水体污染的" "" "承担治理责任"
theorem rule_f3810f119ebd_17 (f : Key → Fact) :
    evaluate check_f3810f119ebd_17 f = .opposed ↔ Opposed check_f3810f119ebd_17 f :=
  opposed_iff _ _
example : probes check_f3810f119ebd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十七条（节选）　旗县级以上人民政府或者上级水行政主管部门发现本级或者下级水行政主管部门在监督检查工作中有违法或者失职行为的，应当责令其限期改正。
条件义务
-/
def check_f3810f119ebd_37 : Clause := .duty "旗县级以上人民政府或者上级水行政主管部门发现本级或者下级水行政主管部门在监督检查工作中有违法或者失职行为的" "" "责令其限期改正"
theorem rule_f3810f119ebd_37 (f : Key → Fact) :
    evaluate check_f3810f119ebd_37 f = .opposed ↔ Opposed check_f3810f119ebd_37 f :=
  opposed_iff _ _
example : probes check_f3810f119ebd_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第十二条（节选）　经营者以预收款方式提供商品或者服务的，应当与消费者明确约定商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、联系方式、民事责任等内容。
条件义务
-/
def check_ea70e8b522a3_12 : Clause := .duty "经营者以预收款方式提供商品或者服务的" "" "与消费者明确约定商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、联系方式、民事责任等内容"
theorem rule_ea70e8b522a3_12 (f : Key → Fact) :
    evaluate check_ea70e8b522a3_12 f = .opposed ↔ Opposed check_ea70e8b522a3_12 f :=
  opposed_iff _ _
example : probes check_ea70e8b522a3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十条（节选）　未事先通知消费者给消费者造成经济损失的，应当承担相应的民事责任。
条件义务
-/
def check_ea70e8b522a3_20 : Clause := .duty "未事先通知消费者给消费者造成经济损失的" "" "承担相应的民事责任"
theorem rule_ea70e8b522a3_20 (f : Key → Fact) :
    evaluate check_ea70e8b522a3_20 f = .opposed ↔ Opposed check_ea70e8b522a3_20 f :=
  opposed_iff _ _
example : probes check_ea70e8b522a3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十二条（节选）　安排旅游购物的，应当在合同中明确规定购物的时间、地点、次数。
条件义务
-/
def check_ea70e8b522a3_22 : Clause := .duty "安排旅游购物的" "" "在合同中明确规定购物的时间、地点、次数"
theorem rule_ea70e8b522a3_22 (f : Key → Fact) :
    evaluate check_ea70e8b522a3_22 f = .opposed ↔ Opposed check_ea70e8b522a3_22 f :=
  opposed_iff _ _
example : probes check_ea70e8b522a3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十六条（节选）　未取得《医疗机构执业许可证》并经登记机关核准的，不得从事医疗美容活动。
条件禁止
-/
def check_ea70e8b522a3_26 : Clause := .ban "未取得《医疗机构执业许可证》并经登记机关核准的" "" "从事医疗美容活动"
theorem rule_ea70e8b522a3_26 (f : Key → Fact) :
    evaluate check_ea70e8b522a3_26 f = .opposed ↔ Opposed check_ea70e8b522a3_26 f :=
  opposed_iff _ _
example : probes check_ea70e8b522a3_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第三十九条（节选）　金融机构对非本机构工作人员在其营业场所内从事宣传推介、销售等活动侵害消费者合法权益的，应当承担法律责任。
条件义务
-/
def check_ea70e8b522a3_39 : Clause := .duty "金融机构对非本机构工作人员在其营业场所内从事宣传推介、销售等活动侵害消费者合法权益的" "" "承担法律责任"
theorem rule_ea70e8b522a3_39 (f : Key → Fact) :
    evaluate check_ea70e8b522a3_39 f = .opposed ↔ Opposed check_ea70e8b522a3_39 f :=
  opposed_iff _ _
example : probes check_ea70e8b522a3_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第四十三条（节选）　具备可再生能源利用条件的，应当安装和使用可再生能源利用系统。
条件义务
-/
def check_bba3928a378a_43 : Clause := .duty "具备可再生能源利用条件的" "" "安装和使用可再生能源利用系统"
theorem rule_bba3928a378a_43 (f : Key → Fact) :
    evaluate check_bba3928a378a_43 f = .opposed ↔ Opposed check_bba3928a378a_43 f :=
  opposed_iff _ _
example : probes check_bba3928a378a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十条（节选）　检验结果为假药、劣药的，应当及时向药品购销活动所在地人民政府药品监督管理部门报告。
条件义务
-/
def check_a3bd5ca8520a_10 : Clause := .duty "检验结果为假药、劣药的" "" "及时向药品购销活动所在地人民政府药品监督管理部门报告"
theorem rule_a3bd5ca8520a_10 (f : Key → Fact) :
    evaluate check_a3bd5ca8520a_10 f = .opposed ↔ Opposed check_a3bd5ca8520a_10 f :=
  opposed_iff _ _
example : probes check_a3bd5ca8520a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二十二条（节选）　不能参加的，应当说明理由并委托相应的工作人员参加听证。
条件义务
-/
def check_87f5d04844de_22 : Clause := .duty "不能参加的" "" "说明理由并委托相应的工作人员参加听证"
theorem rule_87f5d04844de_22 (f : Key → Fact) :
    evaluate check_87f5d04844de_22 f = .opposed ↔ Opposed check_87f5d04844de_22 f :=
  opposed_iff _ _
example : probes check_87f5d04844de_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十一条（节选）　使用移动测速设备测速的，应当由交通警察操作。
条件义务
-/
def check_01492ff1935c_21 : Clause := .duty "使用移动测速设备测速的" "" "由交通警察操作"
theorem rule_01492ff1935c_21 (f : Key → Fact) :
    evaluate check_01492ff1935c_21 f = .opposed ↔ Opposed check_01492ff1935c_21 f :=
  opposed_iff _ _
example : probes check_01492ff1935c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十九条（节选）　设置道路交通安全减速设施、交通技术监控设备的，应当在道路的前方提前警示。
条件义务
-/
def check_01492ff1935c_29 : Clause := .duty "设置道路交通安全减速设施、交通技术监控设备的" "" "在道路的前方提前警示"
theorem rule_01492ff1935c_29 (f : Key → Fact) :
    evaluate check_01492ff1935c_29 f = .opposed ↔ Opposed check_01492ff1935c_29 f :=
  opposed_iff _ _
example : probes check_01492ff1935c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十五条（节选）　与防洪有关的水利工程采取承包、租赁、股份制或股份合作制等方式经营的，应当明确防汛责任。
条件义务
-/
def check_0f110ce352aa_35 : Clause := .duty "与防洪有关的水利工程采取承包、租赁、股份制或股份合作制等方式经营的" "" "明确防汛责任"
theorem rule_0f110ce352aa_35 (f : Key → Fact) :
    evaluate check_0f110ce352aa_35 f = .opposed ↔ Opposed check_0f110ce352aa_35 f :=
  opposed_iff _ _
example : probes check_0f110ce352aa_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_c1c170cfee18_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_c1c170cfee18_9 (f : Key → Fact) :
    evaluate check_c1c170cfee18_9 f = .opposed ↔ Opposed check_c1c170cfee18_9 f :=
  opposed_iff _ _
example : probes check_c1c170cfee18_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十七条（节选）　遇有暴力或者其他威胁手段扰乱集会、游行、示威的，应当采取有效措施予以制止。
条件义务
-/
def check_c1c170cfee18_17 : Clause := .duty "遇有暴力或者其他威胁手段扰乱集会、游行、示威的" "" "采取有效措施予以制止"
theorem rule_c1c170cfee18_17 (f : Key → Fact) :
    evaluate check_c1c170cfee18_17 f = .opposed ↔ Opposed check_c1c170cfee18_17 f :=
  opposed_iff _ _
example : probes check_c1c170cfee18_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十九条（节选）　未经过培训或者培训考核不合格的，不得上岗。
条件禁止
-/
def check_d6f02c8458f9_19 : Clause := .ban "未经过培训或者培训考核不合格的" "" "上岗"
theorem rule_d6f02c8458f9_19 (f : Key → Fact) :
    evaluate check_d6f02c8458f9_19 f = .opposed ↔ Opposed check_d6f02c8458f9_19 f :=
  opposed_iff _ _
example : probes check_d6f02c8458f9_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十八条（节选）　旗县级以上人民政府民政部门应当对已登记的志愿服务组织进行身份标识，并向社会公布其名称、住所、服务范围以及设立、变更、注销等信息。
并列义务
-/
def check_14c79919037a_18 : Clause := .both "旗县级以上人民政府民政部门" "对已登记的志愿服务组织进行身份标识" "向社会公布其名称、住所、服务范围以及设立、变更、注销等信息"
theorem rule_14c79919037a_18 (f : Key → Fact) :
    evaluate check_14c79919037a_18 f = .opposed ↔ Opposed check_14c79919037a_18 f :=
  opposed_iff _ _
example : probes check_14c79919037a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第二十六条（节选）　志愿服务组织应当对有关信息进行核实，并及时予以答复。
并列义务
-/
def check_14c79919037a_26 : Clause := .both "志愿服务组织" "对有关信息进行核实" "及时予以答复"
theorem rule_14c79919037a_26 (f : Key → Fact) :
    evaluate check_14c79919037a_26 f = .opposed ↔ Opposed check_14c79919037a_26 f :=
  opposed_iff _ _
example : probes check_14c79919037a_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二十一条（节选）　确因公共利益或者其他法定事由需要迁移、拆除数字基础设施的，应当依法给予补偿。
条件义务
-/
def check_dcd531c30732_21 : Clause := .duty "确因公共利益或者其他法定事由需要迁移、拆除数字基础设施的" "" "依法给予补偿"
theorem rule_dcd531c30732_21 (f : Key → Fact) :
    evaluate check_dcd531c30732_21 f = .opposed ↔ Opposed check_dcd531c30732_21 f :=
  opposed_iff _ _
example : probes check_dcd531c30732_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十四条（节选）　文物因被盗、火灾或者其他原因造成损坏的，其所有人或者使用人应当立即向文物所在地人民政府文物行政部门、公安机关、消防救援机构报告。
条件义务
-/
def check_7a8372014cb8_24 : Clause := .duty "文物因被盗、火灾或者其他原因造成损坏的" "其所有人或者使用人" "立即向文物所在地人民政府文物行政部门、公安机关、消防救援机构报告"
theorem rule_7a8372014cb8_24 (f : Key → Fact) :
    evaluate check_7a8372014cb8_24 f = .opposed ↔ Opposed check_7a8372014cb8_24 f :=
  opposed_iff _ _
example : probes check_7a8372014cb8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十七条（节选）　文物保护单位由住房城乡建设、退役军人事务、宗教事务等部门管理的，所在地人民政府文物行政部门应当对其文物保护工作进行监督指导。
条件义务
-/
def check_7a8372014cb8_27 : Clause := .duty "文物保护单位由住房城乡建设、退役军人事务、宗教事务等部门管理的" "所在地人民政府文物行政部门" "对其文物保护工作进行监督指导"
theorem rule_7a8372014cb8_27 (f : Key → Fact) :
    evaluate check_7a8372014cb8_27 f = .opposed ↔ Opposed check_7a8372014cb8_27 f :=
  opposed_iff _ _
example : probes check_7a8372014cb8_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四十一条（节选）　修复、复制、拓印、拍摄馆藏文物的，应当遵守文物保护相关法律、法规和技术规范。
条件义务
-/
def check_7a8372014cb8_41 : Clause := .duty "修复、复制、拓印、拍摄馆藏文物的" "" "遵守文物保护相关法律、法规和技术规范"
theorem rule_7a8372014cb8_41 (f : Key → Fact) :
    evaluate check_7a8372014cb8_41 f = .opposed ↔ Opposed check_7a8372014cb8_41 f :=
  opposed_iff _ _
example : probes check_7a8372014cb8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第二十九条（节选）　国有旅游资源经营权依法出让的，应当通过拍卖、招标等方式进行。
条件义务
-/
def check_0a3696357db0_29 : Clause := .duty "国有旅游资源经营权依法出让的" "" "通过拍卖、招标等方式进行"
theorem rule_0a3696357db0_29 (f : Key → Fact) :
    evaluate check_0a3696357db0_29 f = .opposed ↔ Opposed check_0a3696357db0_29 f :=
  opposed_iff _ _
example : probes check_0a3696357db0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
