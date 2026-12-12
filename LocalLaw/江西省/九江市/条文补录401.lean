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

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十四条（节选）　市、县（市）人民政府住房和城乡建设主管部门应当明确历史建筑的保护责任人和保护责任，并签订保护责任书。
并列义务
-/
def check_7f35c026810a_14 : Clause := .both "市、县（市）人民政府住房和城乡建设主管部门" "明确历史建筑的保护责任人和保护责任" "签订保护责任书"
theorem rule_7f35c026810a_14 (f : Key → Fact) :
    evaluate check_7f35c026810a_14 f = .opposed ↔ Opposed check_7f35c026810a_14 f :=
  opposed_iff _ _
example : probes check_7f35c026810a_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十六条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，保护责任人应当依照有关法律、法规的规定报请批准。
条件义务
-/
def check_7f35c026810a_16 : Clause := .duty "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的" "保护责任人" "依照有关法律、法规的规定报请批准"
theorem rule_7f35c026810a_16 (f : Key → Fact) :
    evaluate check_7f35c026810a_16 f = .opposed ↔ Opposed check_7f35c026810a_16 f :=
  opposed_iff _ _
example : probes check_7f35c026810a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十三条（节选）　建筑垃圾处理方案内容有调整的，应当及时向接受备案的部门备案。
条件义务
-/
def check_d6def982a399_13 : Clause := .duty "建筑垃圾处理方案内容有调整的" "" "及时向接受备案的部门备案"
theorem rule_d6def982a399_13 (f : Key → Fact) :
    evaluate check_d6def982a399_13 f = .opposed ↔ Opposed check_d6def982a399_13 f :=
  opposed_iff _ _
example : probes check_d6def982a399_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309
原文节选
第十五条（节选）　危险废物经营单位应当按照危险废物经营许可证规定开展危险废物的收集、贮存等经营活动，并对经营活动全过程采取相应的污染防治措施。
并列义务
-/
def check_d6def982a399_15 : Clause := .both "危险废物经营单位" "按照危险废物经营许可证规定开展危险废物的收集、贮存等经营活动" "对经营活动全过程采取相应的污染防治措施"
theorem rule_d6def982a399_15 (f : Key → Fact) :
    evaluate check_d6def982a399_15 f = .opposed ↔ Opposed check_d6def982a399_15 f :=
  opposed_iff _ _
example : probes check_d6def982a399_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第九条（节选）　确需变更的，建设单位应当依法向市、县（市、区）人民政府自然资源主管部门提出申请。
条件义务
-/
def check_dc5044daa8a9_9 : Clause := .duty "确需变更的" "建设单位" "依法向市、县（市、区）人民政府自然资源主管部门提出申请"
theorem rule_dc5044daa8a9_9 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_9 f = .opposed ↔ Opposed check_dc5044daa8a9_9 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照国家有关强制性标准和规范在新建居住区规划、建设与常住人口规模相适应的婴幼儿照护服务设施及配套安全设施，并与住宅建设项目同步验收、同步交付。
并列义务
-/
def check_dc5044daa8a9_13 : Clause := .both "市、县（市、区）人民政府" "按照国家有关强制性标准和规范在新建居住区规划、建设与常住人口规模相适应的婴幼儿照护服务设施及配套安全设施" "与住宅建设项目同步验收、同步交付"
theorem rule_dc5044daa8a9_13 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_13 f = .opposed ↔ Opposed check_dc5044daa8a9_13 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十八条（节选）　施工图设计文件未经审查批准的，不得使用。
条件禁止
-/
def check_dc5044daa8a9_18 : Clause := .ban "施工图设计文件未经审查批准的" "" "使用"
theorem rule_dc5044daa8a9_18 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_18 f = .opposed ↔ Opposed check_dc5044daa8a9_18 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十五条（节选）　建设工程在保修范围和保修期限内发生质量问题的，施工单位应当履行保修义务。
条件义务
-/
def check_dc5044daa8a9_25 : Clause := .duty "建设工程在保修范围和保修期限内发生质量问题的" "施工单位" "履行保修义务"
theorem rule_dc5044daa8a9_25 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_25 f = .opposed ↔ Opposed check_dc5044daa8a9_25 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十五条（节选）　临街建筑物和构筑物外立面出现破损、污迹等影响市容的，其所有人、使用人或者管理人应当整修、清洁。
条件义务
-/
def check_61f000019b6e_15 : Clause := .duty "临街建筑物和构筑物外立面出现破损、污迹等影响市容的" "其所有人、使用人或者管理人" "整修、清洁"
theorem rule_61f000019b6e_15 (f : Key → Fact) :
    evaluate check_61f000019b6e_15 f = .opposed ↔ Opposed check_61f000019b6e_15 f :=
  opposed_iff _ _
example : probes check_61f000019b6e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第七条（节选）　相关部门应当依法公开城市湖泊水文水资源、水环境质量、重点排污单位水污染物排放数据等信息，并每月报送本级人民代表大会常务委员会。
并列义务
-/
def check_a29c84314523_7 : Clause := .both "相关部门" "依法公开城市湖泊水文水资源、水环境质量、重点排污单位水污染物排放数据等信息" "每月报送本级人民代表大会常务委员会"
theorem rule_a29c84314523_7 (f : Key → Fact) :
    evaluate check_a29c84314523_7 f = .opposed ↔ Opposed check_a29c84314523_7 f :=
  opposed_iff _ _
example : probes check_a29c84314523_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第九条（节选）　城市湖泊保护规划需要修改的，应当按照原审批程序报批。
条件义务
-/
def check_a29c84314523_9 : Clause := .duty "城市湖泊保护规划需要修改的" "" "按照原审批程序报批"
theorem rule_a29c84314523_9 (f : Key → Fact) :
    evaluate check_a29c84314523_9 f = .opposed ↔ Opposed check_a29c84314523_9 f :=
  opposed_iff _ _
example : probes check_a29c84314523_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十四条（节选）　城市湖泊水位低于最低水位线的，应当采取补水、限制取水等措施。
条件义务
-/
def check_a29c84314523_14 : Clause := .duty "城市湖泊水位低于最低水位线的" "" "采取补水、限制取水等措施"
theorem rule_a29c84314523_14 (f : Key → Fact) :
    evaluate check_a29c84314523_14 f = .opposed ↔ Opposed check_a29c84314523_14 f :=
  opposed_iff _ _
example : probes check_a29c84314523_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十七条（节选）　市人民政府应当制定临时通行标志管理的具体办法，并向社会公布。
并列义务
-/
def check_b8255bb92e67_27 : Clause := .both "市人民政府" "制定临时通行标志管理的具体办法" "向社会公布"
theorem rule_b8255bb92e67_27 (f : Key → Fact) :
    evaluate check_b8255bb92e67_27 f = .opposed ↔ Opposed check_b8255bb92e67_27 f :=
  opposed_iff _ _
example : probes check_b8255bb92e67_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第三条（节选）　村（居）民委员会应当动员和组织村（居）民开展有关水利工程的管理工作，并协助乡镇人民政府、街道办事处做好所在地其他水利工程的管理工作。
并列义务
-/
def check_100dfc0d8cc8_3 : Clause := .both "村（居）民委员会" "动员和组织村（居）民开展有关水利工程的管理工作" "协助乡镇人民政府、街道办事处做好所在地其他水利工程的管理工作"
theorem rule_100dfc0d8cc8_3 (f : Key → Fact) :
    evaluate check_100dfc0d8cc8_3 f = .opposed ↔ Opposed check_100dfc0d8cc8_3 f :=
  opposed_iff _ _
example : probes check_100dfc0d8cc8_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十四条（节选）　相关信息发生变更的，应当及时予以更新。
条件义务
-/
def check_100dfc0d8cc8_14 : Clause := .duty "相关信息发生变更的" "" "及时予以更新"
theorem rule_100dfc0d8cc8_14 (f : Key → Fact) :
    evaluate check_100dfc0d8cc8_14 f = .opposed ↔ Opposed check_100dfc0d8cc8_14 f :=
  opposed_iff _ _
example : probes check_100dfc0d8cc8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十九条（节选）　任何单位和个人损毁、破坏水利工程的，应当负责修复或者承担维修费用。
条件义务
-/
def check_100dfc0d8cc8_19 : Clause := .duty "任何单位和个人损毁、破坏水利工程的" "" "负责修复或者承担维修费用"
theorem rule_100dfc0d8cc8_19 (f : Key → Fact) :
    evaluate check_100dfc0d8cc8_19 f = .opposed ↔ Opposed check_100dfc0d8cc8_19 f :=
  opposed_iff _ _
example : probes check_100dfc0d8cc8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第八条（节选）　专业经营设施设备未移交相关经营单位的，不得将物业交付使用。
条件禁止
-/
def check_5bcb7bb5ae93_8 : Clause := .ban "专业经营设施设备未移交相关经营单位的" "" "将物业交付使用"
theorem rule_5bcb7bb5ae93_8 (f : Key → Fact) :
    evaluate check_5bcb7bb5ae93_8 f = .opposed ↔ Opposed check_5bcb7bb5ae93_8 f :=
  opposed_iff _ _
example : probes check_5bcb7bb5ae93_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第十九条（节选）　已经召开首次业主大会并成立业主委员会的，业主委员会应当按照规定组织召开业主大会会议。
条件义务
-/
def check_5bcb7bb5ae93_19 : Clause := .duty "已经召开首次业主大会并成立业主委员会的" "业主委员会" "按照规定组织召开业主大会会议"
theorem rule_5bcb7bb5ae93_19 (f : Key → Fact) :
    evaluate check_5bcb7bb5ae93_19 f = .opposed ↔ Opposed check_5bcb7bb5ae93_19 f :=
  opposed_iff _ _
example : probes check_5bcb7bb5ae93_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第十七条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_ea03e2b1a720_17 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_ea03e2b1a720_17 (f : Key → Fact) :
    evaluate check_ea03e2b1a720_17 f = .opposed ↔ Opposed check_ea03e2b1a720_17 f :=
  opposed_iff _ _
example : probes check_ea03e2b1a720_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十七条（节选）　对有关专门委员会或者市人民代表大会常务委员会工作机构的审议意见或者审查意见没有采纳的，应当向有关专门委员会或者市人民代表大会常务委员会工作机构反馈。
条件义务
-/
def check_ea03e2b1a720_37 : Clause := .duty "对有关专门委员会或者市人民代表大会常务委员会工作机构的审议意见或者审查意见没有采纳的" "" "向有关专门委员会或者市人民代表大会常务委员会工作机构反馈"
theorem rule_ea03e2b1a720_37 (f : Key → Fact) :
    evaluate check_ea03e2b1a720_37 f = .opposed ↔ Opposed check_ea03e2b1a720_37 f :=
  opposed_iff _ _
example : probes check_ea03e2b1a720_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第五十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_ea03e2b1a720_55 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_ea03e2b1a720_55 (f : Key → Fact) :
    evaluate check_ea03e2b1a720_55 f = .opposed ↔ Opposed check_ea03e2b1a720_55 f :=
  opposed_iff _ _
example : probes check_ea03e2b1a720_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
