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

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十四条（节选）　县级以上地方人民政府和部门依法向社会公布突发事件相关信息和突发事件应对的决定、命令、措施等信息时，应当及时告知本级热线工作机构。
阶段义务
-/
def check_aa13687ab1fb_24 : Clause := .duty "县级以上地方人民政府和部门依法向社会公布突发事件相关信息和突发事件应对的决定、命令、措施等信息时" "" "及时告知本级热线工作机构"
theorem rule_aa13687ab1fb_24 (f : Key → Fact) :
    evaluate check_aa13687ab1fb_24 f = .opposed ↔ Opposed check_aa13687ab1fb_24 f :=
  opposed_iff _ _
example : probes check_aa13687ab1fb_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十九条（节选）　有关单位进行专业技术职称评审时，应当将专利发明人、设计人的相关专利作为评审的依据之一。
阶段义务
-/
def check_7a93a91a588b_19 : Clause := .duty "有关单位进行专业技术职称评审时" "" "将专利发明人、设计人的相关专利作为评审的依据之一"
theorem rule_7a93a91a588b_19 (f : Key → Fact) :
    evaluate check_7a93a91a588b_19 f = .opposed ↔ Opposed check_7a93a91a588b_19 f :=
  opposed_iff _ _
example : probes check_7a93a91a588b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第二十七条（节选）　企业维权时，有关行政部门应当提供支持和服务。
阶段义务
-/
def check_7a93a91a588b_27 : Clause := .duty "企业维权时" "有关行政部门" "提供支持和服务"
theorem rule_7a93a91a588b_27 (f : Key → Fact) :
    evaluate check_7a93a91a588b_27 f = .opposed ↔ Opposed check_7a93a91a588b_27 f :=
  opposed_iff _ _
example : probes check_7a93a91a588b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第十二条（节选）　乡镇人民政府将村庄规划报上一级人民政府审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_5137605e8517_12 : Clause := .duty "乡镇人民政府将村庄规划报上一级人民政府审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_5137605e8517_12 (f : Key → Fact) :
    evaluate check_5137605e8517_12 f = .opposed ↔ Opposed check_5137605e8517_12 f :=
  opposed_iff _ _
example : probes check_5137605e8517_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十一条（节选）　大会秘书处提出议案处理意见的报告前，应当充分听取提出议案的代表、省人民代表大会有关专门委员会、常务委员会有关工作机构和其他有关单位的意见。
阶段义务
-/
def check_c1245f747905_11 : Clause := .duty "大会秘书处提出议案处理意见的报告前" "" "充分听取提出议案的代表、省人民代表大会有关专门委员会、常务委员会有关工作机构和其他有关单位的意见"
theorem rule_c1245f747905_11 (f : Key → Fact) :
    evaluate check_c1245f747905_11 f = .opposed ↔ Opposed check_c1245f747905_11 f :=
  opposed_iff _ _
example : probes check_c1245f747905_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十八条（节选）　常务委员会会议审议代表议案审议结果或者处理意见的报告时，应当邀请领衔代表列席会议。
阶段义务
-/
def check_c1245f747905_18 : Clause := .duty "常务委员会会议审议代表议案审议结果或者处理意见的报告时" "" "邀请领衔代表列席会议"
theorem rule_c1245f747905_18 (f : Key → Fact) :
    evaluate check_c1245f747905_18 f = .opposed ↔ Opposed check_c1245f747905_18 f :=
  opposed_iff _ _
example : probes check_c1245f747905_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十九条（节选）　常务委员会决定接受辞职后，应当报省人民代表大会下次会议备案。
阶段义务
-/
def check_294b2a91c307_49 : Clause := .duty "常务委员会决定接受辞职后" "" "报省人民代表大会下次会议备案"
theorem rule_294b2a91c307_49 (f : Key → Fact) :
    evaluate check_294b2a91c307_49 f = .opposed ↔ Opposed check_294b2a91c307_49 f :=
  opposed_iff _ _
example : probes check_294b2a91c307_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第三十四条（节选）　人民调解委员会调解纠纷或者督促当事人履行调解协议时，相关公民、法人和其他社会组织应当予以支持和配合。
阶段义务
-/
def check_1ea037ef26d3_34 : Clause := .duty "人民调解委员会调解纠纷或者督促当事人履行调解协议时" "相关公民、法人和其他社会组织" "予以支持和配合"
theorem rule_1ea037ef26d3_34 (f : Key → Fact) :
    evaluate check_1ea037ef26d3_34 f = .opposed ↔ Opposed check_1ea037ef26d3_34 f :=
  opposed_iff _ _
example : probes check_1ea037ef26d3_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第三十七条（节选）　人民法院在审理涉及人民调解协议的民事案件时，有关人民调解委员会应当予以配合。
阶段义务
-/
def check_1ea037ef26d3_37 : Clause := .duty "人民法院在审理涉及人民调解协议的民事案件时" "有关人民调解委员会" "予以配合"
theorem rule_1ea037ef26d3_37 (f : Key → Fact) :
    evaluate check_1ea037ef26d3_37 f = .opposed ↔ Opposed check_1ea037ef26d3_37 f :=
  opposed_iff _ _
example : probes check_1ea037ef26d3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二十五条（节选）　地方总工会和产业工会依法对企业实行民主管理情况进行监督时，企业应当如实提供相关资料和说明。
阶段义务
-/
def check_ae37a3ab3520_25 : Clause := .duty "地方总工会和产业工会依法对企业实行民主管理情况进行监督时" "企业" "如实提供相关资料和说明"
theorem rule_ae37a3ab3520_25 (f : Key → Fact) :
    evaluate check_ae37a3ab3520_25 f = .opposed ↔ Opposed check_ae37a3ab3520_25 f :=
  opposed_iff _ _
example : probes check_ae37a3ab3520_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第三十三条（节选）　安全防范工程竣工后，应当按照规定进行工程检验和工程验收。
阶段义务
-/
def check_fc8eb89f6135_33 : Clause := .duty "安全防范工程竣工后" "" "按照规定进行工程检验和工程验收"
theorem rule_fc8eb89f6135_33 (f : Key → Fact) :
    evaluate check_fc8eb89f6135_33 f = .opposed ↔ Opposed check_fc8eb89f6135_33 f :=
  opposed_iff _ _
example : probes check_fc8eb89f6135_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十六条（节选）　公证机构在签发执行证书前，应当对债务人、担保人不履行或者不适当履行债务的事实予以核实。
阶段义务
-/
def check_0b7b3c3720a4_26 : Clause := .duty "公证机构在签发执行证书前" "" "对债务人、担保人不履行或者不适当履行债务的事实予以核实"
theorem rule_0b7b3c3720a4_26 (f : Key → Fact) :
    evaluate check_0b7b3c3720a4_26 f = .opposed ↔ Opposed check_0b7b3c3720a4_26 f :=
  opposed_iff _ _
example : probes check_0b7b3c3720a4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十二条（节选）　公路建设项目立项时，应当确定公路的命名和编号。
阶段义务
-/
def check_e1ae4f51926f_22 : Clause := .duty "公路建设项目立项时" "" "确定公路的命名和编号"
theorem rule_e1ae4f51926f_22 (f : Key → Fact) :
    evaluate check_e1ae4f51926f_22 f = .opposed ↔ Opposed check_e1ae4f51926f_22 f :=
  opposed_iff _ _
example : probes check_e1ae4f51926f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四十一条（节选）　车辆运输易抛洒、滴漏、飞扬、散落、污染等物品时，应当采取有效的防护或者密封措施。
阶段义务
-/
def check_e1ae4f51926f_41 : Clause := .duty "车辆运输易抛洒、滴漏、飞扬、散落、污染等物品时" "" "采取有效的防护或者密封措施"
theorem rule_e1ae4f51926f_41 (f : Key → Fact) :
    evaluate check_e1ae4f51926f_41 f = .opposed ↔ Opposed check_e1ae4f51926f_41 f :=
  opposed_iff _ _
example : probes check_e1ae4f51926f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第四十条（节选）　养老机构收住老年人后，应当按照规定向民政部门备案。
阶段义务
-/
def check_56e31841522b_40 : Clause := .duty "养老机构收住老年人后" "" "按照规定向民政部门备案"
theorem rule_56e31841522b_40 (f : Key → Fact) :
    evaluate check_56e31841522b_40 f = .opposed ↔ Opposed check_56e31841522b_40 f :=
  opposed_iff _ _
example : probes check_56e31841522b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第十五条（节选）　拖拉机、联合收割机投入使用前，其所有人应当按照国家有关规定向所在地县（市、区）、设区的市农业机械化主管部门申请登记。
阶段义务
-/
def check_911b9463b56c_15 : Clause := .duty "拖拉机、联合收割机投入使用前" "其所有人" "按照国家有关规定向所在地县（市、区）、设区的市农业机械化主管部门申请登记"
theorem rule_911b9463b56c_15 (f : Key → Fact) :
    evaluate check_911b9463b56c_15 f = .opposed ↔ Opposed check_911b9463b56c_15 f :=
  opposed_iff _ _
example : probes check_911b9463b56c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第十五条（节选）　农业综合开发项目竣工后，农业综合开发主管部门应当组织验收。
阶段义务
-/
def check_10687ce7411d_15 : Clause := .duty "农业综合开发项目竣工后" "农业综合开发主管部门" "组织验收"
theorem rule_10687ce7411d_15 (f : Key → Fact) :
    evaluate check_10687ce7411d_15 f = .opposed ↔ Opposed check_10687ce7411d_15 f :=
  opposed_iff _ _
example : probes check_10687ce7411d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第九条（节选）　编制农村水利专项规划前，应当组织开展农村水利调查。
阶段义务
-/
def check_f9e081984c0b_9 : Clause := .duty "编制农村水利专项规划前" "" "组织开展农村水利调查"
theorem rule_f9e081984c0b_9 (f : Key → Fact) :
    evaluate check_f9e081984c0b_9 f = .opposed ↔ Opposed check_f9e081984c0b_9 f :=
  opposed_iff _ _
example : probes check_f9e081984c0b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十条（节选）　县（市、区）人民政府水行政主管部门以及其他有关部门编制农村水利专项规划时，应当征求乡镇人民政府、村民委员会、农村集体经济组织、农民用水合作组织、新型农业经营主体、农村居民代表的意见。
阶段义务
-/
def check_f9e081984c0b_10 : Clause := .duty "县（市、区）人民政府水行政主管部门以及其他有关部门编制农村水利专项规划时" "" "征求乡镇人民政府、村民委员会、农村集体经济组织、农民用水合作组织、新型农业经营主体、农村居民代表的意见"
theorem rule_f9e081984c0b_10 (f : Key → Fact) :
    evaluate check_f9e081984c0b_10 f = .opposed ↔ Opposed check_f9e081984c0b_10 f :=
  opposed_iff _ _
example : probes check_f9e081984c0b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的省人民代表大会代表列席会议。
阶段义务
-/
def check_b6c8d2f959a6_42 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的省人民代表大会代表列席会议"
theorem rule_b6c8d2f959a6_42 (f : Key → Fact) :
    evaluate check_b6c8d2f959a6_42 f = .opposed ↔ Opposed check_b6c8d2f959a6_42 f :=
  opposed_iff _ _
example : probes check_b6c8d2f959a6_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十一条（节选）　报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、文本及其说明、必要的参阅资料。
阶段义务
-/
def check_b6c8d2f959a6_61 : Clause := .duty "报请批准时" "" "按照格式和数量要求提交报请批准地方性法规的书面报告、文本及其说明、必要的参阅资料"
theorem rule_b6c8d2f959a6_61 (f : Key → Fact) :
    evaluate check_b6c8d2f959a6_61 f = .opposed ↔ Opposed check_b6c8d2f959a6_61 f :=
  opposed_iff _ _
example : probes check_b6c8d2f959a6_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第八十九条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会、常务委员会工作机构、省人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_b6c8d2f959a6_89 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会、常务委员会工作机构、省人民政府法制机构、有关部门等方面的意见"
theorem rule_b6c8d2f959a6_89 (f : Key → Fact) :
    evaluate check_b6c8d2f959a6_89 f = .opposed ↔ Opposed check_b6c8d2f959a6_89 f :=
  opposed_iff _ _
example : probes check_b6c8d2f959a6_89 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第四十条（节选）　用工单位在开展集体协商时，应当听取被派遣劳动者的意见。
阶段义务
-/
def check_8878110c6bcf_40 : Clause := .duty "用工单位在开展集体协商时" "" "听取被派遣劳动者的意见"
theorem rule_8878110c6bcf_40 (f : Key → Fact) :
    evaluate check_8878110c6bcf_40 f = .opposed ↔ Opposed check_8878110c6bcf_40 f :=
  opposed_iff _ _
example : probes check_8878110c6bcf_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第四十二条（节选）　定点医药机构按照医保协议提供医药服务后，医疗保障经办机构应当及时结算并拨付应由医疗保障基金支付的费用。
阶段义务
-/
def check_270edf5e71bd_42 : Clause := .duty "定点医药机构按照医保协议提供医药服务后" "医疗保障经办机构" "及时结算并拨付应由医疗保障基金支付的费用"
theorem rule_270edf5e71bd_42 (f : Key → Fact) :
    evaluate check_270edf5e71bd_42 f = .opposed ↔ Opposed check_270edf5e71bd_42 f :=
  opposed_iff _ _
example : probes check_270edf5e71bd_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第十八条（节选）　复制病历资料时，应当有患方人员在场。
阶段义务
-/
def check_140d761491b5_18 : Clause := .duty "复制病历资料时" "" "有患方人员在场"
theorem rule_140d761491b5_18 (f : Key → Fact) :
    evaluate check_140d761491b5_18 f = .opposed ↔ Opposed check_140d761491b5_18 f :=
  opposed_iff _ _
example : probes check_140d761491b5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十四条（节选）　在历史文化名城、名镇的重点保护区内安排建设项目时，有关部门应当事先征得文物行政主管部门的同意。
阶段义务
-/
def check_2890a8c09f0c_24 : Clause := .duty "在历史文化名城、名镇的重点保护区内安排建设项目时" "有关部门" "事先征得文物行政主管部门的同意"
theorem rule_2890a8c09f0c_24 (f : Key → Fact) :
    evaluate check_2890a8c09f0c_24 f = .opposed ↔ Opposed check_2890a8c09f0c_24 f :=
  opposed_iff _ _
example : probes check_2890a8c09f0c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十一条（节选）　询问未成年受害人时，应当通知其法定代理人到场。
阶段义务
-/
def check_dd8c7fba045f_31 : Clause := .duty "询问未成年受害人时" "" "通知其法定代理人到场"
theorem rule_dd8c7fba045f_31 (f : Key → Fact) :
    evaluate check_dd8c7fba045f_31 f = .opposed ↔ Opposed check_dd8c7fba045f_31 f :=
  opposed_iff _ _
example : probes check_dd8c7fba045f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十九条（节选）　有关机关受理举报后，应当依法进行调查核实。
阶段义务
-/
def check_b3896a6eb331_19 : Clause := .duty "有关机关受理举报后" "" "依法进行调查核实"
theorem rule_b3896a6eb331_19 (f : Key → Fact) :
    evaluate check_b3896a6eb331_19 f = .opposed ↔ Opposed check_b3896a6eb331_19 f :=
  opposed_iff _ _
example : probes check_b3896a6eb331_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第十七条（节选）　居民住宅区、学校、幼儿园、医院、养老院、疗养院等项目选址时，应当重点调查、分析项目所在地以及周边土壤、地下水对项目的环境影响。
阶段义务
-/
def check_0a2b1f5bf235_17 : Clause := .duty "居民住宅区、学校、幼儿园、医院、养老院、疗养院等项目选址时" "" "重点调查、分析项目所在地以及周边土壤、地下水对项目的环境影响"
theorem rule_0a2b1f5bf235_17 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_17 f = .opposed ↔ Opposed check_0a2b1f5bf235_17 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第五十七条（节选）　实施土壤污染风险管控和修复的责任主体或者其委托的单位依法开展土壤污染状况调查、风险评估、风险管控、修复等活动时，任何组织和个人不得进行破坏或者阻挠。
阶段禁止
-/
def check_0a2b1f5bf235_57 : Clause := .ban "实施土壤污染风险管控和修复的责任主体或者其委托的单位依法开展土壤污染状况调查、风险评估、风险管控、修复等活动时" "任何组织和个人" "进行破坏或者阻挠"
theorem rule_0a2b1f5bf235_57 (f : Key → Fact) :
    evaluate check_0a2b1f5bf235_57 f = .opposed ↔ Opposed check_0a2b1f5bf235_57 f :=
  opposed_iff _ _
example : probes check_0a2b1f5bf235_57 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第四条（节选）　未经批准，任何单位和个人不得擅自对地名进行命名、更名。
批准或同意等前提
-/
def check_fb58d434371f_4 : Clause := .ban "未经批准" "任何单位和个人" "擅自对地名进行命名、更名"
theorem rule_fb58d434371f_4 (f : Key → Fact) :
    evaluate check_fb58d434371f_4 f = .opposed ↔ Opposed check_fb58d434371f_4 f :=
  opposed_iff _ _
example : probes check_fb58d434371f_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第十一条（节选）　未经批准，任何组织和个人不得从事或者变相从事地方金融组织的业务活动。
批准或同意等前提
-/
def check_76758f2bcbd7_11 : Clause := .ban "未经批准" "任何组织和个人" "从事或者变相从事地方金融组织的业务活动"
theorem rule_76758f2bcbd7_11 (f : Key → Fact) :
    evaluate check_76758f2bcbd7_11 f = .opposed ↔ Opposed check_76758f2bcbd7_11 f :=
  opposed_iff _ _
example : probes check_76758f2bcbd7_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第十六条（节选）　地方金融组织提供金融产品和服务时，不得违背金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件。
阶段禁止
-/
def check_76758f2bcbd7_16 : Clause := .ban "地方金融组织提供金融产品和服务时" "" "违背金融消费者意愿捆绑搭售产品、服务或者附加其他不合理条件"
theorem rule_76758f2bcbd7_16 (f : Key → Fact) :
    evaluate check_76758f2bcbd7_16 f = .opposed ↔ Opposed check_76758f2bcbd7_16 f :=
  opposed_iff _ _
example : probes check_76758f2bcbd7_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第四十七条（节选）　非法金融活动依法经认定后，相关组织和个人应当立即停止非法金融活动。
阶段义务
-/
def check_76758f2bcbd7_47 : Clause := .duty "非法金融活动依法经认定后" "相关组织和个人" "立即停止非法金融活动"
theorem rule_76758f2bcbd7_47 (f : Key → Fact) :
    evaluate check_76758f2bcbd7_47 f = .opposed ↔ Opposed check_76758f2bcbd7_47 f :=
  opposed_iff _ _
example : probes check_76758f2bcbd7_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十四条（节选）　涉及地质环境的规划进行环境影响评价时，应当包括地质环境影响评价的内容。
阶段义务
-/
def check_e47db444bd04_14 : Clause := .duty "涉及地质环境的规划进行环境影响评价时" "" "包括地质环境影响评价的内容"
theorem rule_e47db444bd04_14 (f : Key → Fact) :
    evaluate check_e47db444bd04_14 f = .opposed ↔ Opposed check_e47db444bd04_14 f :=
  opposed_iff _ _
example : probes check_e47db444bd04_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十四条（节选）　编制地质灾害易发区内的城市总体规划、镇总体规划、乡规划和村庄规划时，应当对规划区进行地质灾害危险性评估。
阶段义务
-/
def check_e47db444bd04_34 : Clause := .duty "编制地质灾害易发区内的城市总体规划、镇总体规划、乡规划和村庄规划时" "" "对规划区进行地质灾害危险性评估"
theorem rule_e47db444bd04_34 (f : Key → Fact) :
    evaluate check_e47db444bd04_34 f = .opposed ↔ Opposed check_e47db444bd04_34 f :=
  opposed_iff _ _
example : probes check_e47db444bd04_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十一条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_29cc7912d1b1_11 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_29cc7912d1b1_11 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_11 f = .opposed ↔ Opposed check_29cc7912d1b1_11 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十二条（节选）　上述规划在报送审批时，应当将常务委员会的审议意见或者代表的审议意见与根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_29cc7912d1b1_12 : Clause := .duty "上述规划在报送审批时" "" "将常务委员会的审议意见或者代表的审议意见与根据审议意见修改规划的情况一并报送"
theorem rule_29cc7912d1b1_12 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_12 f = .opposed ↔ Opposed check_29cc7912d1b1_12 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十五条（节选）　城市、县人民政府在审批城乡规划主管部门组织编制的专项规划时，应当征求其他有关部门的意见。
阶段义务
-/
def check_29cc7912d1b1_15 : Clause := .duty "城市、县人民政府在审批城乡规划主管部门组织编制的专项规划时" "" "征求其他有关部门的意见"
theorem rule_29cc7912d1b1_15 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_15 f = .opposed ↔ Opposed check_29cc7912d1b1_15 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十九条（节选）　编制地质灾害易发区的城市总体规划、镇总体规划、乡规划和村庄规划时，应当组织进行地质灾害危险性评估。
阶段义务
-/
def check_29cc7912d1b1_19 : Clause := .duty "编制地质灾害易发区的城市总体规划、镇总体规划、乡规划和村庄规划时" "" "组织进行地质灾害危险性评估"
theorem rule_29cc7912d1b1_19 (f : Key → Fact) :
    evaluate check_29cc7912d1b1_19 f = .opposed ↔ Opposed check_29cc7912d1b1_19 f :=
  opposed_iff _ _
example : probes check_29cc7912d1b1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十七条（节选）　地方各级人民政府在规划、建设基础设施和提供公共服务时，应当保障妇女的特殊需要。
阶段义务
-/
def check_d09616cdb5f5_27 : Clause := .duty "地方各级人民政府在规划、建设基础设施和提供公共服务时" "" "保障妇女的特殊需要"
theorem rule_d09616cdb5f5_27 (f : Key → Fact) :
    evaluate check_d09616cdb5f5_27 f = .opposed ↔ Opposed check_d09616cdb5f5_27 f :=
  opposed_iff _ _
example : probes check_d09616cdb5f5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三十四条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议。
阶段义务
-/
def check_d09616cdb5f5_34 : Clause := .duty "用人单位在录（聘）用女职工时" "" "依法与其签订劳动（聘用）合同或者服务协议"
theorem rule_d09616cdb5f5_34 (f : Key → Fact) :
    evaluate check_d09616cdb5f5_34 f = .opposed ↔ Opposed check_d09616cdb5f5_34 f :=
  opposed_iff _ _
example : probes check_d09616cdb5f5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十二条（节选）　自然资源主管部门在编制国土空间规划时，应当征求宗教事务部门的意见。
阶段义务
-/
def check_35d9f85b351c_22 : Clause := .duty "自然资源主管部门在编制国土空间规划时" "" "征求宗教事务部门的意见"
theorem rule_35d9f85b351c_22 (f : Key → Fact) :
    evaluate check_35d9f85b351c_22 f = .opposed ↔ Opposed check_35d9f85b351c_22 f :=
  opposed_iff _ _
example : probes check_35d9f85b351c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十二条（节选）　责任疫情报告人发现重大暴发疫情或者本省未发现的传染病疫情时，应当立即同时报告当地人民政府、省卫生防疫机构和省政府卫生行政部门。
阶段义务
-/
def check_2393661c19f3_22 : Clause := .duty "责任疫情报告人发现重大暴发疫情或者本省未发现的传染病疫情时" "" "立即同时报告当地人民政府、省卫生防疫机构和省政府卫生行政部门"
theorem rule_2393661c19f3_22 (f : Key → Fact) :
    evaluate check_2393661c19f3_22 f = .opposed ↔ Opposed check_2393661c19f3_22 f :=
  opposed_iff _ _
example : probes check_2393661c19f3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第二十六条（节选）　地方国家机关检查涉及职工利益的法律、法规、规章和政策的实施情况时，应当有工会代表参加。
阶段义务
-/
def check_7c677d2a6b44_26 : Clause := .duty "地方国家机关检查涉及职工利益的法律、法规、规章和政策的实施情况时" "" "有工会代表参加"
theorem rule_7c677d2a6b44_26 (f : Key → Fact) :
    evaluate check_7c677d2a6b44_26 f = .opposed ↔ Opposed check_7c677d2a6b44_26 f :=
  opposed_iff _ _
example : probes check_7c677d2a6b44_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十九条（节选）　离休、退休、退职的归侨、侨眷职工出境定居后，不得停发、扣发离休金、退休金、退职金、养老金。
阶段禁止
-/
def check_1b8f62231854_19 : Clause := .ban "离休、退休、退职的归侨、侨眷职工出境定居后" "" "停发、扣发离休金、退休金、退职金、养老金"
theorem rule_1b8f62231854_19 (f : Key → Fact) :
    evaluate check_1b8f62231854_19 f = .opposed ↔ Opposed check_1b8f62231854_19 f :=
  opposed_iff _ _
example : probes check_1b8f62231854_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十条（节选）　取得教师资格的人员首次任教时，必须有一年的试用期。
阶段义务
-/
def check_59e9445b233c_10 : Clause := .duty "取得教师资格的人员首次任教时" "" "有一年的试用期"
theorem rule_59e9445b233c_10 (f : Key → Fact) :
    evaluate check_59e9445b233c_10 f = .opposed ↔ Opposed check_59e9445b233c_10 f :=
  opposed_iff _ _
example : probes check_59e9445b233c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十五条（节选）　未经县级以上教育行政部门批准，任何单位不得抽调中小学教师到非教育部门工作。
批准或同意等前提
-/
def check_59e9445b233c_15 : Clause := .ban "未经县级以上教育行政部门批准" "任何单位" "抽调中小学教师到非教育部门工作"
theorem rule_59e9445b233c_15 (f : Key → Fact) :
    evaluate check_59e9445b233c_15 f = .opposed ↔ Opposed check_59e9445b233c_15 f :=
  opposed_iff _ _
example : probes check_59e9445b233c_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十二条（节选）　用地单位需要伐除被占用林地上的林木时，应当依照本办法第三十三条的规定申请办理采伐许可证。
阶段义务
-/
def check_00d744c7fbe9_22 : Clause := .duty "用地单位需要伐除被占用林地上的林木时" "" "依照本办法第三十三条的规定申请办理采伐许可证"
theorem rule_00d744c7fbe9_22 (f : Key → Fact) :
    evaluate check_00d744c7fbe9_22 f = .opposed ↔ Opposed check_00d744c7fbe9_22 f :=
  opposed_iff _ _
example : probes check_00d744c7fbe9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea
原文节选
第三十七条（节选）　政府有关部门和工会、共产主义青年团、妇女联合会等人民团体在实施相关荣誉表彰时，应当按照国家和省有关规定将家庭农场及其经营者纳入评选对象范围。
阶段义务
-/
def check_6974c5038d16_37 : Clause := .duty "政府有关部门和工会、共产主义青年团、妇女联合会等人民团体在实施相关荣誉表彰时" "" "按照国家和省有关规定将家庭农场及其经营者纳入评选对象范围"
theorem rule_6974c5038d16_37 (f : Key → Fact) :
    evaluate check_6974c5038d16_37 f = .opposed ↔ Opposed check_6974c5038d16_37 f :=
  opposed_iff _ _
example : probes check_6974c5038d16_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第二十四条（节选）　人力资源社会保障等有关部门在处理违反劳动法律法规的重大案件时，应当听取同级工会意见。
阶段义务
-/
def check_9ceba6c05c3d_24 : Clause := .duty "人力资源社会保障等有关部门在处理违反劳动法律法规的重大案件时" "" "听取同级工会意见"
theorem rule_9ceba6c05c3d_24 (f : Key → Fact) :
    evaluate check_9ceba6c05c3d_24 f = .opposed ↔ Opposed check_9ceba6c05c3d_24 f :=
  opposed_iff _ _
example : probes check_9ceba6c05c3d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十九条（节选）　劳动者依法享有的法定节假日以及年休假、探亲假、婚丧假、计划生育手术假、女职工孕期产前检查、产假、哺乳期内的哺乳时间、男方护理假、育儿假、独生子女父母护理假、工伤职工停工留薪期等期间，用人单位应当视同劳动者提供正常劳动并支付其工资。
阶段义务
-/
def check_3a48a7636af6_29 : Clause := .duty "劳动者依法享有的法定节假日以及年休假、探亲假、婚丧假、计划生育手术假、女职工孕期产前检查、产假、哺乳期内的哺乳时间、男方护理假、育儿假、独生子女父母护理假、工伤职工停工留薪期等期间" "用人单位" "视同劳动者提供正常劳动并支付其工资"
theorem rule_3a48a7636af6_29 (f : Key → Fact) :
    evaluate check_3a48a7636af6_29 f = .opposed ↔ Opposed check_3a48a7636af6_29 f :=
  opposed_iff _ _
example : probes check_3a48a7636af6_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第四十七条（节选）　市场监督管理部门在查处违法广告时，应当依法查清广告费用。
阶段义务
-/
def check_48cf6f57df5d_47 : Clause := .duty "市场监督管理部门在查处违法广告时" "" "依法查清广告费用"
theorem rule_48cf6f57df5d_47 (f : Key → Fact) :
    evaluate check_48cf6f57df5d_47 f = .opposed ↔ Opposed check_48cf6f57df5d_47 f :=
  opposed_iff _ _
example : probes check_48cf6f57df5d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第十五条（节选）　未经许可，任何单位和个人不得通过广播电视传输覆盖网或者其他信息网络接收和传送境外卫星电视节目。
批准或同意等前提
-/
def check_5d84512d94fc_15 : Clause := .ban "未经许可" "任何单位和个人" "通过广播电视传输覆盖网或者其他信息网络接收和传送境外卫星电视节目"
theorem rule_5d84512d94fc_15 (f : Key → Fact) :
    evaluate check_5d84512d94fc_15 f = .opposed ↔ Opposed check_5d84512d94fc_15 f :=
  opposed_iff _ _
example : probes check_5d84512d94fc_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十七条（节选）　施工承包人在承包工程时，必须组建与工程项目相适应的项目经理部。
阶段义务
-/
def check_1c8035c2d78a_17 : Clause := .duty "施工承包人在承包工程时" "" "组建与工程项目相适应的项目经理部"
theorem rule_1c8035c2d78a_17 (f : Key → Fact) :
    evaluate check_1c8035c2d78a_17 f = .opposed ↔ Opposed check_1c8035c2d78a_17 f :=
  opposed_iff _ _
example : probes check_1c8035c2d78a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十条（节选）　总承包人在收到发包人按进度拨付的工程款后，应当及时向分包人拨付该分包工程相应的工程款。
阶段义务
-/
def check_1c8035c2d78a_20 : Clause := .duty "总承包人在收到发包人按进度拨付的工程款后" "" "及时向分包人拨付该分包工程相应的工程款"
theorem rule_1c8035c2d78a_20 (f : Key → Fact) :
    evaluate check_1c8035c2d78a_20 f = .opposed ↔ Opposed check_1c8035c2d78a_20 f :=
  opposed_iff _ _
example : probes check_1c8035c2d78a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十五条（节选）　工程造价咨询单位接受委托编制标底时，不得向委托人以外的任何单位或者个人泄露标底和与标底有关的情况、资料。
阶段禁止
-/
def check_1c8035c2d78a_25 : Clause := .ban "工程造价咨询单位接受委托编制标底时" "" "向委托人以外的任何单位或者个人泄露标底和与标底有关的情况、资料"
theorem rule_1c8035c2d78a_25 (f : Key → Fact) :
    evaluate check_1c8035c2d78a_25 f = .opposed ↔ Opposed check_1c8035c2d78a_25 f :=
  opposed_iff _ _
example : probes check_1c8035c2d78a_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十一条（节选）　被抽调参加体格检查、政治考核工作的人员从事征兵工作期间，所在单位应当保证其在考核评比、职务晋升等方面享受在岗相同待遇。
阶段义务
-/
def check_53d5586fa099_11 : Clause := .duty "被抽调参加体格检查、政治考核工作的人员从事征兵工作期间" "所在单位" "保证其在考核评比、职务晋升等方面享受在岗相同待遇"
theorem rule_53d5586fa099_11 (f : Key → Fact) :
    evaluate check_53d5586fa099_11 f = .opposed ↔ Opposed check_53d5586fa099_11 f :=
  opposed_iff _ _
example : probes check_53d5586fa099_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十五条（节选）　新兵起运时，有关地方人民政府应当组织欢送。
阶段义务
-/
def check_53d5586fa099_15 : Clause := .duty "新兵起运时" "有关地方人民政府" "组织欢送"
theorem rule_53d5586fa099_15 (f : Key → Fact) :
    evaluate check_53d5586fa099_15 f = .opposed ↔ Opposed check_53d5586fa099_15 f :=
  opposed_iff _ _
example : probes check_53d5586fa099_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十七条（节选）　志愿服务组织在安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买人身意外伤害保险。
阶段义务
-/
def check_1baaeea07f40_37 : Clause := .duty "志愿服务组织在安排志愿者参与可能发生人身危险的志愿服务活动前" "" "为志愿者购买人身意外伤害保险"
theorem rule_1baaeea07f40_37 (f : Key → Fact) :
    evaluate check_1baaeea07f40_37 f = .opposed ↔ Opposed check_1baaeea07f40_37 f :=
  opposed_iff _ _
example : probes check_1baaeea07f40_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第三十三条（节选）　交通运输主管部门或者公路管理机构向收费公路派驻路政管理机构后，建设单位或者收费公路经营管理者应当在三个月内向路政管理机构提交路政管理需要的有关路产资料。
阶段义务
-/
def check_1fe930c4113d_33 : Clause := .duty "交通运输主管部门或者公路管理机构向收费公路派驻路政管理机构后" "建设单位或者收费公路经营管理者" "在三个月内向路政管理机构提交路政管理需要的有关路产资料"
theorem rule_1fe930c4113d_33 (f : Key → Fact) :
    evaluate check_1fe930c4113d_33 f = .opposed ↔ Opposed check_1fe930c4113d_33 f :=
  opposed_iff _ _
example : probes check_1fe930c4113d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第十三条（节选）　个人、组织对数据财产性权益进行约定和分配时，应当遵循合法、自愿、公平、诚信的原则。
阶段义务
-/
def check_6b8312be9606_13 : Clause := .duty "个人、组织对数据财产性权益进行约定和分配时" "" "遵循合法、自愿、公平、诚信的原则"
theorem rule_6b8312be9606_13 (f : Key → Fact) :
    evaluate check_6b8312be9606_13 f = .opposed ↔ Opposed check_6b8312be9606_13 f :=
  opposed_iff _ _
example : probes check_6b8312be9606_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第四十五条（节选）　随团导游在旅游景区提供讲解服务时，应当遵守旅游景区相关的讲解员管理制度。
阶段义务
-/
def check_744ed1c0d3b9_45 : Clause := .duty "随团导游在旅游景区提供讲解服务时" "" "遵守旅游景区相关的讲解员管理制度"
theorem rule_744ed1c0d3b9_45 (f : Key → Fact) :
    evaluate check_744ed1c0d3b9_45 f = .opposed ↔ Opposed check_744ed1c0d3b9_45 f :=
  opposed_iff _ _
example : probes check_744ed1c0d3b9_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十二条（节选）　有关单位或者媒体出版、播映不适宜未成年人阅读、观看的图书、报刊、影视节目、音像制品、电子出版物以及网络信息等时，应当作出警示说明。
阶段义务
-/
def check_46d6ebc11c89_42 : Clause := .duty "有关单位或者媒体出版、播映不适宜未成年人阅读、观看的图书、报刊、影视节目、音像制品、电子出版物以及网络信息等时" "" "作出警示说明"
theorem rule_46d6ebc11c89_42 (f : Key → Fact) :
    evaluate check_46d6ebc11c89_42 f = .opposed ↔ Opposed check_46d6ebc11c89_42 f :=
  opposed_iff _ _
example : probes check_46d6ebc11c89_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第二十条（节选）　机动车维修竣工出厂时，机动车维修经营者应当向托修人出具机动车维修结算清单、维修记录和维修发票。
阶段义务
-/
def check_dfc0bd9a91ff_20 : Clause := .duty "机动车维修竣工出厂时" "机动车维修经营者" "向托修人出具机动车维修结算清单、维修记录和维修发票"
theorem rule_dfc0bd9a91ff_20 (f : Key → Fact) :
    evaluate check_dfc0bd9a91ff_20 f = .opposed ↔ Opposed check_dfc0bd9a91ff_20 f :=
  opposed_iff _ _
example : probes check_dfc0bd9a91ff_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十五条（节选）　核事故应急状态终止后，核电厂营运单位应当按照规定向国务院指定的部门、省核应急委员会以及其他有关部门提交详细的事故报告。
阶段义务
-/
def check_933d4736365f_35 : Clause := .duty "核事故应急状态终止后" "核电厂营运单位" "按照规定向国务院指定的部门、省核应急委员会以及其他有关部门提交详细的事故报告"
theorem rule_933d4736365f_35 (f : Key → Fact) :
    evaluate check_933d4736365f_35 f = .opposed ↔ Opposed check_933d4736365f_35 f :=
  opposed_iff _ _
example : probes check_933d4736365f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第四十六条（节选）　相关部门接到投诉、举报后，应当及时依法处理。
阶段义务
-/
def check_13b1277af2ef_46 : Clause := .duty "相关部门接到投诉、举报后" "" "及时依法处理"
theorem rule_13b1277af2ef_46 (f : Key → Fact) :
    evaluate check_13b1277af2ef_46 f = .opposed ↔ Opposed check_13b1277af2ef_46 f :=
  opposed_iff _ _
example : probes check_13b1277af2ef_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十条（节选）　省、设区的市人民政府国有资产管理部门在对运输机场国有资产进行绩效考核时，应当综合考核其社会效益和经济效益。
阶段义务
-/
def check_7995fee0d640_50 : Clause := .duty "省、设区的市人民政府国有资产管理部门在对运输机场国有资产进行绩效考核时" "" "综合考核其社会效益和经济效益"
theorem rule_7995fee0d640_50 (f : Key → Fact) :
    evaluate check_7995fee0d640_50 f = .opposed ↔ Opposed check_7995fee0d640_50 f :=
  opposed_iff _ _
example : probes check_7995fee0d640_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第六十一条（节选）　有关行政管理部门在运输机场地区进行行政执法时，机场管理机构应当予以配合。
阶段义务
-/
def check_7995fee0d640_61 : Clause := .duty "有关行政管理部门在运输机场地区进行行政执法时" "机场管理机构" "予以配合"
theorem rule_7995fee0d640_61 (f : Key → Fact) :
    evaluate check_7995fee0d640_61 f = .opposed ↔ Opposed check_7995fee0d640_61 f :=
  opposed_iff _ _
example : probes check_7995fee0d640_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二十六条（节选）　具备实时传播能力的新闻媒体和信息服务单位在接到重大或者突发灾害性天气气候警报信息后，应当即时插播或者增播。
阶段义务
-/
def check_4eaed6f18972_26 : Clause := .duty "具备实时传播能力的新闻媒体和信息服务单位在接到重大或者突发灾害性天气气候警报信息后" "" "即时插播或者增播"
theorem rule_4eaed6f18972_26 (f : Key → Fact) :
    evaluate check_4eaed6f18972_26 f = .opposed ↔ Opposed check_4eaed6f18972_26 f :=
  opposed_iff _ _
example : probes check_4eaed6f18972_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十条（节选）　水库报废后，当地人民政府应当做好相关善后工作。
阶段义务
-/
def check_d62f180aa3a4_20 : Clause := .duty "水库报废后" "当地人民政府" "做好相关善后工作"
theorem rule_d62f180aa3a4_20 (f : Key → Fact) :
    evaluate check_d62f180aa3a4_20 f = .opposed ↔ Opposed check_d62f180aa3a4_20 f :=
  opposed_iff _ _
example : probes check_d62f180aa3a4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第十一条（节选）　建设单位提出申请时，应当提交迁移水文测站论证报告。
阶段义务
-/
def check_ea3356327426_11 : Clause := .duty "建设单位提出申请时" "" "提交迁移水文测站论证报告"
theorem rule_ea3356327426_11 (f : Key → Fact) :
    evaluate check_ea3356327426_11 f = .opposed ↔ Opposed check_ea3356327426_11 f :=
  opposed_iff _ _
example : probes check_ea3356327426_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第三十三条（节选）　人民法院、人民检察院、公安机关通知法律援助机构指派律师担任辩护人时，不得限制或者损害犯罪嫌疑人、被告人委托辩护人的权利。
阶段禁止
-/
def check_32614bfcebe5_33 : Clause := .ban "人民法院、人民检察院、公安机关通知法律援助机构指派律师担任辩护人时" "" "限制或者损害犯罪嫌疑人、被告人委托辩护人的权利"
theorem rule_32614bfcebe5_33 (f : Key → Fact) :
    evaluate check_32614bfcebe5_33 f = .opposed ↔ Opposed check_32614bfcebe5_33 f :=
  opposed_iff _ _
example : probes check_32614bfcebe5_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三十三条（节选）　审批机关在海域围垦项目立项或者核准前，应当书面征求同级自然资源、林业、水利、生态环境、农业农村、交通运输、工业和信息化等部门的意见。
阶段义务
-/
def check_4a1e892b9c1c_33 : Clause := .duty "审批机关在海域围垦项目立项或者核准前" "" "书面征求同级自然资源、林业、水利、生态环境、农业农村、交通运输、工业和信息化等部门的意见"
theorem rule_4a1e892b9c1c_33 (f : Key → Fact) :
    evaluate check_4a1e892b9c1c_33 f = .opposed ↔ Opposed check_4a1e892b9c1c_33 f :=
  opposed_iff _ _
example : probes check_4a1e892b9c1c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十三条（节选）　价格变动时，应当及时调整。
阶段义务
-/
def check_5105daa0642a_13 : Clause := .duty "价格变动时" "" "及时调整"
theorem rule_5105daa0642a_13 (f : Key → Fact) :
    evaluate check_5105daa0642a_13 f = .opposed ↔ Opposed check_5105daa0642a_13 f :=
  opposed_iff _ _
example : probes check_5105daa0642a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第三十四条（节选）　电信业务经营者在为消费者开通、变更包月付费或者需要用户支付功能费的服务项目时，应当征得消费者同意。
阶段义务
-/
def check_5105daa0642a_34 : Clause := .duty "电信业务经营者在为消费者开通、变更包月付费或者需要用户支付功能费的服务项目时" "" "征得消费者同意"
theorem rule_5105daa0642a_34 (f : Key → Fact) :
    evaluate check_5105daa0642a_34 f = .opposed ↔ Opposed check_5105daa0642a_34 f :=
  opposed_iff _ _
example : probes check_5105daa0642a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十五条（节选）　对既有建筑的外墙外保温系统实施改造时，应当符合现行国家工程建设消防技术标准。
阶段义务
-/
def check_01a9c73ee46d_45 : Clause := .duty "对既有建筑的外墙外保温系统实施改造时" "" "符合现行国家工程建设消防技术标准"
theorem rule_01a9c73ee46d_45 (f : Key → Fact) :
    evaluate check_01a9c73ee46d_45 f = .opposed ↔ Opposed check_01a9c73ee46d_45 f :=
  opposed_iff _ _
example : probes check_01a9c73ee46d_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六十六条（节选）　社会应急救援队伍参与灭火和应急救援行动时，应当服从统一调度指挥。
阶段义务
-/
def check_01a9c73ee46d_66 : Clause := .duty "社会应急救援队伍参与灭火和应急救援行动时" "" "服从统一调度指挥"
theorem rule_01a9c73ee46d_66 (f : Key → Fact) :
    evaluate check_01a9c73ee46d_66 f = .opposed ↔ Opposed check_01a9c73ee46d_66 f :=
  opposed_iff _ _
example : probes check_01a9c73ee46d_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十二条（节选）　县级以上地方人民政府在核发养殖证时，应当优先安排具有法律、法规规定情形的当地渔业生产者。
阶段义务
-/
def check_9467bd115ba2_12 : Clause := .duty "县级以上地方人民政府在核发养殖证时" "" "优先安排具有法律、法规规定情形的当地渔业生产者"
theorem rule_9467bd115ba2_12 (f : Key → Fact) :
    evaluate check_9467bd115ba2_12 f = .opposed ↔ Opposed check_9467bd115ba2_12 f :=
  opposed_iff _ _
example : probes check_9467bd115ba2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第三十条（节选）　养殖产品在起捕前，应当按照休药期的规定停止使用药物。
阶段义务
-/
def check_9467bd115ba2_30 : Clause := .duty "养殖产品在起捕前" "" "按照休药期的规定停止使用药物"
theorem rule_9467bd115ba2_30 (f : Key → Fact) :
    evaluate check_9467bd115ba2_30 f = .opposed ↔ Opposed check_9467bd115ba2_30 f :=
  opposed_iff _ _
example : probes check_9467bd115ba2_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第十九条（节选）　燃气主管部门根据设区的市、县（市）人民政府的授权与企业签订特许经营协议后，应当将经营主体、区域、范围、期限等协议主要内容向社会公开。
阶段义务
-/
def check_bd58f25bb91e_19 : Clause := .duty "燃气主管部门根据设区的市、县（市）人民政府的授权与企业签订特许经营协议后" "" "将经营主体、区域、范围、期限等协议主要内容向社会公开"
theorem rule_bd58f25bb91e_19 (f : Key → Fact) :
    evaluate check_bd58f25bb91e_19 f = .opposed ↔ Opposed check_bd58f25bb91e_19 f :=
  opposed_iff _ _
example : probes check_bd58f25bb91e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第四十三条（节选）　安全检查人员进行检查时，应当主动出示有效证件。
阶段义务
-/
def check_bd58f25bb91e_43 : Clause := .duty "安全检查人员进行检查时" "" "主动出示有效证件"
theorem rule_bd58f25bb91e_43 (f : Key → Fact) :
    evaluate check_bd58f25bb91e_43 f = .opposed ↔ Opposed check_bd58f25bb91e_43 f :=
  opposed_iff _ _
example : probes check_bd58f25bb91e_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第五十二条（节选）　爱国卫生督查员在履行职责时，应当出示相关证件。
阶段义务
-/
def check_2229c3ad0e74_52 : Clause := .duty "爱国卫生督查员在履行职责时" "" "出示相关证件"
theorem rule_2229c3ad0e74_52 (f : Key → Fact) :
    evaluate check_2229c3ad0e74_52 f = .opposed ↔ Opposed check_2229c3ad0e74_52 f :=
  opposed_iff _ _
example : probes check_2229c3ad0e74_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七条（节选）　规划行政主管部门在审查住宅建设工程设计方案时，应当听取物业所在地的县（市、区）物业管理行政主管部门对物业管理区域划分的意见。
阶段义务
-/
def check_4ba1afce5484_7 : Clause := .duty "规划行政主管部门在审查住宅建设工程设计方案时" "" "听取物业所在地的县（市、区）物业管理行政主管部门对物业管理区域划分的意见"
theorem rule_4ba1afce5484_7 (f : Key → Fact) :
    evaluate check_4ba1afce5484_7 f = .opposed ↔ Opposed check_4ba1afce5484_7 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第四十条（节选）　物业服务企业承接物业时，应当对物业共用部分、共用设施设备进行查验。
阶段义务
-/
def check_4ba1afce5484_40 : Clause := .duty "物业服务企业承接物业时" "" "对物业共用部分、共用设施设备进行查验"
theorem rule_4ba1afce5484_40 (f : Key → Fact) :
    evaluate check_4ba1afce5484_40 f = .opposed ↔ Opposed check_4ba1afce5484_40 f :=
  opposed_iff _ _
example : probes check_4ba1afce5484_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第三十一条（节选）　有关机关受理举报后，应当依法进行调查核实。
阶段义务
-/
def check_494db03361b4_31 : Clause := .duty "有关机关受理举报后" "" "依法进行调查核实"
theorem rule_494db03361b4_31 (f : Key → Fact) :
    evaluate check_494db03361b4_31 f = .opposed ↔ Opposed check_494db03361b4_31 f :=
  opposed_iff _ _
example : probes check_494db03361b4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第四十一条（节选）　展会主办方、承办方接到投诉后，应当及时受理并告知被投诉人。
阶段义务
-/
def check_62f02681b3e1_41 : Clause := .duty "展会主办方、承办方接到投诉后" "" "及时受理并告知被投诉人"
theorem rule_62f02681b3e1_41 (f : Key → Fact) :
    evaluate check_62f02681b3e1_41 f = .opposed ↔ Opposed check_62f02681b3e1_41 f :=
  opposed_iff _ _
example : probes check_62f02681b3e1_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十二条（节选）　实施现场监督检查时，应当由两名以上监督人员共同进行。
阶段义务
-/
def check_c4ffbea6240c_32 : Clause := .duty "实施现场监督检查时" "" "由两名以上监督人员共同进行"
theorem rule_c4ffbea6240c_32 (f : Key → Fact) :
    evaluate check_c4ffbea6240c_32 f = .opposed ↔ Opposed check_c4ffbea6240c_32 f :=
  opposed_iff _ _
example : probes check_c4ffbea6240c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十八条（节选）　管理流程、岗位职责及关键岗位人员等重要情况发生变动时，相关机构应当及时修改完善内部控制措施。
阶段义务
-/
def check_c4ffbea6240c_38 : Clause := .duty "管理流程、岗位职责及关键岗位人员等重要情况发生变动时" "相关机构" "及时修改完善内部控制措施"
theorem rule_c4ffbea6240c_38 (f : Key → Fact) :
    evaluate check_c4ffbea6240c_38 f = .opposed ↔ Opposed check_c4ffbea6240c_38 f :=
  opposed_iff _ _
example : probes check_c4ffbea6240c_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十七条（节选）　缴费单位因解散、破产、撤销进行资产变现、土地处置和净资产分配时，应当优先安排偿还所欠的职工工资、职工安置费用和社会保险费。
阶段义务
-/
def check_5503d16dbad6_17 : Clause := .duty "缴费单位因解散、破产、撤销进行资产变现、土地处置和净资产分配时" "" "优先安排偿还所欠的职工工资、职工安置费用和社会保险费"
theorem rule_5503d16dbad6_17 (f : Key → Fact) :
    evaluate check_5503d16dbad6_17 f = .opposed ↔ Opposed check_5503d16dbad6_17 f :=
  opposed_iff _ _
example : probes check_5503d16dbad6_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十四条（节选）　村民委员会、居民委员会开展社会科学普及活动时，其所在地有关单位应当提供便利和支持。
阶段义务
-/
def check_7c737ddaa256_14 : Clause := .duty "村民委员会、居民委员会开展社会科学普及活动时" "其所在地有关单位" "提供便利和支持"
theorem rule_7c737ddaa256_14 (f : Key → Fact) :
    evaluate check_7c737ddaa256_14 f = .opposed ↔ Opposed check_7c737ddaa256_14 f :=
  opposed_iff _ _
example : probes check_7c737ddaa256_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第二十一条（节选）　在社会科学普及宣传周期间，地方各级人民政府、有关部门和单位应当集中组织开展多种形式的社会科学普及宣传活动。
阶段义务
-/
def check_7c737ddaa256_21 : Clause := .duty "在社会科学普及宣传周期间" "地方各级人民政府、有关部门和单位" "集中组织开展多种形式的社会科学普及宣传活动"
theorem rule_7c737ddaa256_21 (f : Key → Fact) :
    evaluate check_7c737ddaa256_21 f = .opposed ↔ Opposed check_7c737ddaa256_21 f :=
  opposed_iff _ _
example : probes check_7c737ddaa256_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第十七条（节选）　社区矫正决定机关判处管制、宣告缓刑、裁定假释、决定或者批准暂予监外执行时，应当确定社区矫正执行地。
阶段义务
-/
def check_a6691669b07e_17 : Clause := .duty "社区矫正决定机关判处管制、宣告缓刑、裁定假释、决定或者批准暂予监外执行时" "" "确定社区矫正执行地"
theorem rule_a6691669b07e_17 (f : Key → Fact) :
    evaluate check_a6691669b07e_17 f = .opposed ↔ Opposed check_a6691669b07e_17 f :=
  opposed_iff _ _
example : probes check_a6691669b07e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第二十条（节选）　社区矫正对象报到后，社区矫正机构应当组织入矫宣告。
阶段义务
-/
def check_a6691669b07e_20 : Clause := .duty "社区矫正对象报到后" "社区矫正机构" "组织入矫宣告"
theorem rule_a6691669b07e_20 (f : Key → Fact) :
    evaluate check_a6691669b07e_20 f = .opposed ↔ Opposed check_a6691669b07e_20 f :=
  opposed_iff _ _
example : probes check_a6691669b07e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第十四条（节选）　发生突发事件时，应当按照应急预案的规定做好心理援助工作。
阶段义务
-/
def check_ac36e71ba5c1_14 : Clause := .duty "发生突发事件时" "" "按照应急预案的规定做好心理援助工作"
theorem rule_ac36e71ba5c1_14 (f : Key → Fact) :
    evaluate check_ac36e71ba5c1_14 f = .opposed ↔ Opposed check_ac36e71ba5c1_14 f :=
  opposed_iff _ _
example : probes check_ac36e71ba5c1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第五十条（节选）　有关部门和单位接到举报后，应当依法及时处理。
阶段义务
-/
def check_0b778cd6cc46_50 : Clause := .duty "有关部门和单位接到举报后" "" "依法及时处理"
theorem rule_0b778cd6cc46_50 (f : Key → Fact) :
    evaluate check_0b778cd6cc46_50 f = .opposed ↔ Opposed check_0b778cd6cc46_50 f :=
  opposed_iff _ _
example : probes check_0b778cd6cc46_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十四条（节选）　县级以上地方人民政府自然资源主管部门在土地出让、租赁或者划拨时，应当将建设用地规划条件确定的绿色建筑等级等指标纳入国有土地有偿使用合同或者国有土地划拨决定书。
阶段义务
-/
def check_8714c60de370_14 : Clause := .duty "县级以上地方人民政府自然资源主管部门在土地出让、租赁或者划拨时" "" "将建设用地规划条件确定的绿色建筑等级等指标纳入国有土地有偿使用合同或者国有土地划拨决定书"
theorem rule_8714c60de370_14 (f : Key → Fact) :
    evaluate check_8714c60de370_14 f = .opposed ↔ Opposed check_8714c60de370_14 f :=
  opposed_iff _ _
example : probes check_8714c60de370_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十七条（节选）　建设单位在进行项目咨询、设计招标或者委托设计时，应当明确建设工程的绿色建筑等级等指标要求。
阶段义务
-/
def check_8714c60de370_17 : Clause := .duty "建设单位在进行项目咨询、设计招标或者委托设计时" "" "明确建设工程的绿色建筑等级等指标要求"
theorem rule_8714c60de370_17 (f : Key → Fact) :
    evaluate check_8714c60de370_17 f = .opposed ↔ Opposed check_8714c60de370_17 f :=
  opposed_iff _ _
example : probes check_8714c60de370_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第二十三条（节选）　从事接触职业病危害作业的劳动者离岗时，应当配合用人单位进行离岗职业健康检查。
阶段义务
-/
def check_c8722aaca1a0_23 : Clause := .duty "从事接触职业病危害作业的劳动者离岗时" "" "配合用人单位进行离岗职业健康检查"
theorem rule_c8722aaca1a0_23 (f : Key → Fact) :
    evaluate check_c8722aaca1a0_23 f = .opposed ↔ Opposed check_c8722aaca1a0_23 f :=
  opposed_iff _ _
example : probes check_c8722aaca1a0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第三十三条（节选）　县级以上地方人民政府在进行新区建设、旧城改造和市政基础设施建设时，应当配套建设渗水地面以及雨水集蓄利用设施。
阶段义务
-/
def check_9398348b5efe_33 : Clause := .duty "县级以上地方人民政府在进行新区建设、旧城改造和市政基础设施建设时" "" "配套建设渗水地面以及雨水集蓄利用设施"
theorem rule_9398348b5efe_33 (f : Key → Fact) :
    evaluate check_9398348b5efe_33 f = .opposed ↔ Opposed check_9398348b5efe_33 f :=
  opposed_iff _ _
example : probes check_9398348b5efe_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十五条（节选）　行政规划按照规定通过后，应当在政府公报、官方网站和相关媒体上公布。
阶段义务
-/
def check_9058c6e11002_75 : Clause := .duty "行政规划按照规定通过后" "" "在政府公报、官方网站和相关媒体上公布"
theorem rule_9058c6e11002_75 (f : Key → Fact) :
    evaluate check_9058c6e11002_75 f = .opposed ↔ Opposed check_9058c6e11002_75 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十七条（节选）　征用目的实现后，行政机关应当及时归还所征用的财物或者恢复原状。
阶段义务
-/
def check_9058c6e11002_97 : Clause := .duty "征用目的实现后" "行政机关" "及时归还所征用的财物或者恢复原状"
theorem rule_9058c6e11002_97 (f : Key → Fact) :
    evaluate check_9058c6e11002_97 f = .opposed ↔ Opposed check_9058c6e11002_97 f :=
  opposed_iff _ _
example : probes check_9058c6e11002_97 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十二条（节选）　建设过程中建设规模和总体布局等发生重大变化时，建设单位应当重新报批生态环境影响报告书、生态环境影响报告表。
阶段义务
-/
def check_b2882868ba6d_32 : Clause := .duty "建设过程中建设规模和总体布局等发生重大变化时" "建设单位" "重新报批生态环境影响报告书、生态环境影响报告表"
theorem rule_b2882868ba6d_32 (f : Key → Fact) :
    evaluate check_b2882868ba6d_32 f = .opposed ↔ Opposed check_b2882868ba6d_32 f :=
  opposed_iff _ _
example : probes check_b2882868ba6d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十八条（节选）　非机动车在道路上行驶超越前方非机动车、行人时，应当在确认有充足的安全距离后超越。
阶段义务
-/
def check_ea992f929534_48 : Clause := .duty "非机动车在道路上行驶超越前方非机动车、行人时" "" "在确认有充足的安全距离后超越"
theorem rule_ea992f929534_48 (f : Key → Fact) :
    evaluate check_ea992f929534_48 f = .opposed ↔ Opposed check_ea992f929534_48 f :=
  opposed_iff _ _
example : probes check_ea992f929534_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十一条（节选）　遇有交通警察现场指挥时，应当按照交通警察的指挥通行。
阶段义务
-/
def check_ea992f929534_51 : Clause := .duty "遇有交通警察现场指挥时" "" "按照交通警察的指挥通行"
theorem rule_ea992f929534_51 (f : Key → Fact) :
    evaluate check_ea992f929534_51 f = .opposed ↔ Opposed check_ea992f929534_51 f :=
  opposed_iff _ _
example : probes check_ea992f929534_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三十一条（节选）　网络预约出租汽车经营者（以下称网约车平台公司）确定、调整计价规则、收入分配规则时，应当公开征求网络预约出租汽车驾驶人员以及工会组织、行业协会等有关方面的意见。
阶段义务
-/
def check_11c787d5efb1_31 : Clause := .duty "网络预约出租汽车经营者（以下称网约车平台公司）确定、调整计价规则、收入分配规则时" "" "公开征求网络预约出租汽车驾驶人员以及工会组织、行业协会等有关方面的意见"
theorem rule_11c787d5efb1_31 (f : Key → Fact) :
    evaluate check_11c787d5efb1_31 f = .opposed ↔ Opposed check_11c787d5efb1_31 f :=
  opposed_iff _ _
example : probes check_11c787d5efb1_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十七条（节选）　遇到重大服务阻断时，应当及时告知用户。
阶段义务
-/
def check_9bfbcb0f3f29_47 : Clause := .duty "遇到重大服务阻断时" "" "及时告知用户"
theorem rule_9bfbcb0f3f29_47 (f : Key → Fact) :
    evaluate check_9bfbcb0f3f29_47 f = .opposed ↔ Opposed check_9bfbcb0f3f29_47 f :=
  opposed_iff _ _
example : probes check_9bfbcb0f3f29_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十五条（节选）　船舶洗舱水、含油类污染物接收后，不得在水上以过驳方式储存。
阶段禁止
-/
def check_f7c43b52ef60_25 : Clause := .ban "船舶洗舱水、含油类污染物接收后" "" "在水上以过驳方式储存"
theorem rule_f7c43b52ef60_25 (f : Key → Fact) :
    evaluate check_f7c43b52ef60_25 f = .opposed ↔ Opposed check_f7c43b52ef60_25 f :=
  opposed_iff _ _
example : probes check_f7c43b52ef60_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十一条（节选）　在进行房地产开发时，必须同时对开发区域采取相应的防洪排涝措施。
阶段义务
-/
def check_3744af96fb70_21 : Clause := .duty "在进行房地产开发时" "" "同时对开发区域采取相应的防洪排涝措施"
theorem rule_3744af96fb70_21 (f : Key → Fact) :
    evaluate check_3744af96fb70_21 f = .opposed ↔ Opposed check_3744af96fb70_21 f :=
  opposed_iff _ _
example : probes check_3744af96fb70_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十八条（节选）　防御洪水方案经批准后，有关地区、部门和单位必须执行。
阶段义务
-/
def check_3744af96fb70_28 : Clause := .duty "防御洪水方案经批准后" "有关地区、部门和单位" "执行"
theorem rule_3744af96fb70_28 (f : Key → Fact) :
    evaluate check_3744af96fb70_28 f = .opposed ↔ Opposed check_3744af96fb70_28 f :=
  opposed_iff _ _
example : probes check_3744af96fb70_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第二十九条（节选）　预报水库水位超过汛期限制水位并将泄洪时，水库管理机构应当根据防汛指挥机构的调度指令及时向库区及下游地方人民政府通报。
阶段义务
-/
def check_3744af96fb70_29 : Clause := .duty "预报水库水位超过汛期限制水位并将泄洪时" "水库管理机构" "根据防汛指挥机构的调度指令及时向库区及下游地方人民政府通报"
theorem rule_3744af96fb70_29 (f : Key → Fact) :
    evaluate check_3744af96fb70_29 f = .opposed ↔ Opposed check_3744af96fb70_29 f :=
  opposed_iff _ _
example : probes check_3744af96fb70_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第十八条（节选）　未经省人民政府或者其财政部门批准，不得对非税收入实行分成或者调整分成比例。
批准或同意等前提
-/
def check_77baf3d05e85_18 : Clause := .ban "未经省人民政府或者其财政部门批准" "" "对非税收入实行分成或者调整分成比例"
theorem rule_77baf3d05e85_18 (f : Key → Fact) :
    evaluate check_77baf3d05e85_18 f = .opposed ↔ Opposed check_77baf3d05e85_18 f :=
  opposed_iff _ _
example : probes check_77baf3d05e85_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十二条（节选）　机动车进入高速公路起点后，应当尽快将车速提高到每小时六十公里以上。
阶段义务
-/
def check_c88e4faede7c_32 : Clause := .duty "机动车进入高速公路起点后" "" "尽快将车速提高到每小时六十公里以上"
theorem rule_c88e4faede7c_32 (f : Key → Fact) :
    evaluate check_c88e4faede7c_32 f = .opposed ↔ Opposed check_c88e4faede7c_32 f :=
  opposed_iff _ _
example : probes check_c88e4faede7c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十四条（节选）　高速公路上发生重、特大交通事故以及其他重大突发事件时，高速公路经营管理单位应当为执行现场抢险、救护任务的车辆开辟免费紧急通道。
阶段义务
-/
def check_c88e4faede7c_44 : Clause := .duty "高速公路上发生重、特大交通事故以及其他重大突发事件时" "高速公路经营管理单位" "为执行现场抢险、救护任务的车辆开辟免费紧急通道"
theorem rule_c88e4faede7c_44 (f : Key → Fact) :
    evaluate check_c88e4faede7c_44 f = .opposed ↔ Opposed check_c88e4faede7c_44 f :=
  opposed_iff _ _
example : probes check_c88e4faede7c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第六条（节选）　高速公路消防救援队以及社会应急救援队伍参与高速公路灭火与应急救援工作时，应当服从统一调度指挥。
阶段义务
-/
def check_aef4f1b806b2_6 : Clause := .duty "高速公路消防救援队以及社会应急救援队伍参与高速公路灭火与应急救援工作时" "" "服从统一调度指挥"
theorem rule_aef4f1b806b2_6 (f : Key → Fact) :
    evaluate check_aef4f1b806b2_6 f = .opposed ↔ Opposed check_aef4f1b806b2_6 f :=
  opposed_iff _ _
example : probes check_aef4f1b806b2_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
