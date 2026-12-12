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

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十一条（节选）　起草的法规草案涉及行政许可、行政收费设定以及关系社会公众切身利益等内容的，应当依法举行论证会、听证会。
条件义务
-/
def check_344d81a25f43_11 : Clause := .duty "起草的法规草案涉及行政许可、行政收费设定以及关系社会公众切身利益等内容的" "" "依法举行论证会、听证会"
theorem rule_344d81a25f43_11 (f : Key → Fact) :
    evaluate check_344d81a25f43_11 f = .opposed ↔ Opposed check_344d81a25f43_11 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第二十九条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_344d81a25f43_29 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_344d81a25f43_29 (f : Key → Fact) :
    evaluate check_344d81a25f43_29 f = .opposed ↔ Opposed check_344d81a25f43_29 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十五条（节选）　对有关专门委员会提出的重要意见没有采纳的，应当向其反馈。
条件义务
-/
def check_344d81a25f43_35 : Clause := .duty "对有关专门委员会提出的重要意见没有采纳的" "" "向其反馈"
theorem rule_344d81a25f43_35 (f : Key → Fact) :
    evaluate check_344d81a25f43_35 f = .opposed ↔ Opposed check_344d81a25f43_35 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十八条（节选）　不提请会议表决的，应当向修正案提案人说明。
条件义务
-/
def check_344d81a25f43_48 : Clause := .duty "不提请会议表决的" "" "向修正案提案人说明"
theorem rule_344d81a25f43_48 (f : Key → Fact) :
    evaluate check_344d81a25f43_48 f = .opposed ↔ Opposed check_344d81a25f43_48 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十一条（节选）　地方性法规部分条文被修改或者废止的，必须全文公布修改后的文本。
条件义务
-/
def check_344d81a25f43_61 : Clause := .duty "地方性法规部分条文被修改或者废止的" "" "全文公布修改后的文本"
theorem rule_344d81a25f43_61 (f : Key → Fact) :
    evaluate check_344d81a25f43_61 f = .opposed ↔ Opposed check_344d81a25f43_61 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十九条（节选）　市人民政府规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_344d81a25f43_69 : Clause := .duty "市人民政府规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_344d81a25f43_69 (f : Key → Fact) :
    evaluate check_344d81a25f43_69 f = .opposed ↔ Opposed check_344d81a25f43_69 f :=
  opposed_iff _ _
example : probes check_344d81a25f43_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第三十二条（节选）　农业农村部门应当将检验结果载入犬只免疫登记档案，并通报城市管理部门。
并列义务
-/
def check_e400bf82e349_32 : Clause := .both "农业农村部门" "将检验结果载入犬只免疫登记档案" "通报城市管理部门"
theorem rule_e400bf82e349_32 (f : Key → Fact) :
    evaluate check_e400bf82e349_32 f = .opposed ↔ Opposed check_e400bf82e349_32 f :=
  opposed_iff _ _
example : probes check_e400bf82e349_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第三十六条（节选）　犬只死亡的，养犬人或者犬只经营机构应当自行或者委托有关机构即时将犬只尸体送往犬只收容留检场所进行无害化处理。
条件义务
-/
def check_e400bf82e349_36 : Clause := .duty "犬只死亡的" "养犬人或者犬只经营机构" "自行或者委托有关机构即时将犬只尸体送往犬只收容留检场所进行无害化处理"
theorem rule_e400bf82e349_36 (f : Key → Fact) :
    evaluate check_e400bf82e349_36 f = .opposed ↔ Opposed check_e400bf82e349_36 f :=
  opposed_iff _ _
example : probes check_e400bf82e349_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第四十条（节选）　经营者获准开设犬只养殖、销售、诊疗、培训、展览、表演等经营场所或者举办活动的，应当自经营或者举办活动之日前十五日内向当地城市管理部门备案。
条件义务
-/
def check_e400bf82e349_40 : Clause := .duty "经营者获准开设犬只养殖、销售、诊疗、培训、展览、表演等经营场所或者举办活动的" "" "自经营或者举办活动之日前十五日内向当地城市管理部门备案"
theorem rule_e400bf82e349_40 (f : Key → Fact) :
    evaluate check_e400bf82e349_40 f = .opposed ↔ Opposed check_e400bf82e349_40 f :=
  opposed_iff _ _
example : probes check_e400bf82e349_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十三条（节选）　外墙以及门窗玻璃破损、污迹影响市容的，建（构）筑物的所有人、管理人或者使用人应当及时整修、清洁。
条件义务
-/
def check_f6fb202c9c35_13 : Clause := .duty "外墙以及门窗玻璃破损、污迹影响市容的" "建（构）筑物的所有人、管理人或者使用人" "及时整修、清洁"
theorem rule_f6fb202c9c35_13 (f : Key → Fact) :
    evaluate check_f6fb202c9c35_13 f = .opposed ↔ Opposed check_f6fb202c9c35_13 f :=
  opposed_iff _ _
example : probes check_f6fb202c9c35_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十条（节选）　市、县（区）人民政府应当明确城市道路两侧允许摆摊设点的区域和其他公共区域，并向社会公布。
并列义务
-/
def check_f6fb202c9c35_20 : Clause := .both "市、县（区）人民政府" "明确城市道路两侧允许摆摊设点的区域和其他公共区域" "向社会公布"
theorem rule_f6fb202c9c35_20 (f : Key → Fact) :
    evaluate check_f6fb202c9c35_20 f = .opposed ↔ Opposed check_f6fb202c9c35_20 f :=
  opposed_iff _ _
example : probes check_f6fb202c9c35_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十四条（节选）　临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的，不得批准。
条件禁止
-/
def check_f6fb202c9c35_24 : Clause := .ban "临时建设影响近期建设规划或者控制性详细规划的实施以及交通、市容、安全等的" "" "批准"
theorem rule_f6fb202c9c35_24 (f : Key → Fact) :
    evaluate check_f6fb202c9c35_24 f = .opposed ↔ Opposed check_f6fb202c9c35_24 f :=
  opposed_iff _ _
example : probes check_f6fb202c9c35_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十二条（节选）　确需调整的，应当报原审批机关审批。
条件义务
-/
def check_0eab1c420efe_12 : Clause := .duty "确需调整的" "" "报原审批机关审批"
theorem rule_0eab1c420efe_12 (f : Key → Fact) :
    evaluate check_0eab1c420efe_12 f = .opposed ↔ Opposed check_0eab1c420efe_12 f :=
  opposed_iff _ _
example : probes check_0eab1c420efe_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第十五条（节选）　已经办理施工手续的，建设单位不得擅自变更停车场的设计方案。
条件禁止
-/
def check_0eab1c420efe_15 : Clause := .ban "已经办理施工手续的" "建设单位" "擅自变更停车场的设计方案"
theorem rule_0eab1c420efe_15 (f : Key → Fact) :
    evaluate check_0eab1c420efe_15 f = .opposed ↔ Opposed check_0eab1c420efe_15 f :=
  opposed_iff _ _
example : probes check_0eab1c420efe_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第二十六条（节选）　获得区域停车认证优惠价格的停车人按照区域停车认证优惠价格付费的，停车场经营管理者不得拒绝。
条件禁止
-/
def check_0eab1c420efe_26 : Clause := .ban "获得区域停车认证优惠价格的停车人按照区域停车认证优惠价格付费的" "停车场经营管理者" "拒绝"
theorem rule_0eab1c420efe_26 (f : Key → Fact) :
    evaluate check_0eab1c420efe_26 f = .opposed ↔ Opposed check_0eab1c420efe_26 f :=
  opposed_iff _ _
example : probes check_0eab1c420efe_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第十条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当建立统一的物业管理投诉举报平台，并且向社会公布受理渠道。
并列义务
-/
def check_7c74d41aef51_10 : Clause := .both "市、县（区）人民政府住房和城乡建设主管部门" "建立统一的物业管理投诉举报平台" "向社会公布受理渠道"
theorem rule_7c74d41aef51_10 (f : Key → Fact) :
    evaluate check_7c74d41aef51_10 f = .opposed ↔ Opposed check_7c74d41aef51_10 f :=
  opposed_iff _ _
example : probes check_7c74d41aef51_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二十一条（节选）　建设单位应当将临时管理规约在销售场所显著位置公示，并向房屋买受人予以说明。
并列义务
-/
def check_7c74d41aef51_21 : Clause := .both "建设单位" "将临时管理规约在销售场所显著位置公示" "向房屋买受人予以说明"
theorem rule_7c74d41aef51_21 (f : Key → Fact) :
    evaluate check_7c74d41aef51_21 f = .opposed ↔ Opposed check_7c74d41aef51_21 f :=
  opposed_iff _ _
example : probes check_7c74d41aef51_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第二十九条（节选）　建设单位、物业服务人利用物业服务区域内共有部分进行经营的，应当经业主共同决定。
条件义务
-/
def check_7c74d41aef51_29 : Clause := .duty "建设单位、物业服务人利用物业服务区域内共有部分进行经营的" "" "经业主共同决定"
theorem rule_7c74d41aef51_29 (f : Key → Fact) :
    evaluate check_7c74d41aef51_29 f = .opposed ↔ Opposed check_7c74d41aef51_29 f :=
  opposed_iff _ _
example : probes check_7c74d41aef51_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十八条（节选）　业主转让、出租物业专有部分、设立居住权或者依法改变共有部分用途的，应当及时将相关情况告知物业服务人。
条件义务
-/
def check_7c74d41aef51_38 : Clause := .duty "业主转让、出租物业专有部分、设立居住权或者依法改变共有部分用途的" "" "及时将相关情况告知物业服务人"
theorem rule_7c74d41aef51_38 (f : Key → Fact) :
    evaluate check_7c74d41aef51_38 f = .opposed ↔ Opposed check_7c74d41aef51_38 f :=
  opposed_iff _ _
example : probes check_7c74d41aef51_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十四条（节选）　市、县（区）人民政府应当在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志，并公布饮用水水源保护区平面图。
并列义务
-/
def check_83f1837a87aa_14 : Clause := .both "市、县（区）人民政府" "在饮用水水源保护区的边界设立明确的地理界标和明显的警示标志" "公布饮用水水源保护区平面图"
theorem rule_83f1837a87aa_14 (f : Key → Fact) :
    evaluate check_83f1837a87aa_14 f = .opposed ↔ Opposed check_83f1837a87aa_14 f :=
  opposed_iff _ _
example : probes check_83f1837a87aa_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十八条（节选）　市、县（区）人民政府及其林业主管部门应当按照本区域林业发展规划和年度实施计划组织开展人工培育的水源涵养林、护岸林和天然林等生态保护措施的建设，并确定管护单位。
并列义务
-/
def check_83f1837a87aa_18 : Clause := .both "市、县（区）人民政府及其林业主管部门" "按照本区域林业发展规划和年度实施计划组织开展人工培育的水源涵养林、护岸林和天然林等生态保护措施的建设" "确定管护单位"
theorem rule_83f1837a87aa_18 (f : Key → Fact) :
    evaluate check_83f1837a87aa_18 f = .opposed ↔ Opposed check_83f1837a87aa_18 f :=
  opposed_iff _ _
example : probes check_83f1837a87aa_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
