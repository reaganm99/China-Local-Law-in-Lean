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

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第十四条（节选）　市人民代表大会各专门委员会、常务委员会各工作机构、市人民政府各部门提出地方立法项目建议的，应当报送立法项目建议书。
条件义务
-/
def check_d463517bf8b4_14 : Clause := .duty "市人民代表大会各专门委员会、常务委员会各工作机构、市人民政府各部门提出地方立法项目建议的" "" "报送立法项目建议书"
theorem rule_d463517bf8b4_14 (f : Key → Fact) :
    evaluate check_d463517bf8b4_14 f = .opposed ↔ Opposed check_d463517bf8b4_14 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十一条（节选）　由市人民代表大会有关的专门委员会或者常务委员会工作机构组织起草地方性法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_d463517bf8b4_21 : Clause := .duty "由市人民代表大会有关的专门委员会或者常务委员会工作机构组织起草地方性法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_d463517bf8b4_21 (f : Key → Fact) :
    evaluate check_d463517bf8b4_21 f = .opposed ↔ Opposed check_d463517bf8b4_21 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十九条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_d463517bf8b4_29 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_d463517bf8b4_29 (f : Key → Fact) :
    evaluate check_d463517bf8b4_29 f = .opposed ↔ Opposed check_d463517bf8b4_29 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_d463517bf8b4_40 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_d463517bf8b4_40 (f : Key → Fact) :
    evaluate check_d463517bf8b4_40 f = .opposed ↔ Opposed check_d463517bf8b4_40 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十九条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_d463517bf8b4_49 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_d463517bf8b4_49 (f : Key → Fact) :
    evaluate check_d463517bf8b4_49 f = .opposed ↔ Opposed check_d463517bf8b4_49 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十二条（节选）　地方政府规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_d463517bf8b4_72 : Clause := .duty "地方政府规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_d463517bf8b4_72 (f : Key → Fact) :
    evaluate check_d463517bf8b4_72 f = .opposed ↔ Opposed check_d463517bf8b4_72 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十三条（节选）　本市有关国家机关未能按时作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_d463517bf8b4_73 : Clause := .duty "本市有关国家机关未能按时作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_d463517bf8b4_73 (f : Key → Fact) :
    evaluate check_d463517bf8b4_73 f = .opposed ↔ Opposed check_d463517bf8b4_73 f :=
  opposed_iff _ _
example : probes check_d463517bf8b4_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十一条（节选）　已有架空管线不符合城市景观风貌管控要求的，应当予以改造或者采取遮蔽措施。
条件义务
-/
def check_cff42ec3936d_21 : Clause := .duty "已有架空管线不符合城市景观风貌管控要求的" "" "予以改造或者采取遮蔽措施"
theorem rule_cff42ec3936d_21 (f : Key → Fact) :
    evaluate check_cff42ec3936d_21 f = .opposed ↔ Opposed check_cff42ec3936d_21 f :=
  opposed_iff _ _
example : probes check_cff42ec3936d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，并将属于财政支出范围的文明行为促进工作经费纳入本级预算。
并列义务
-/
def check_8d200477b451_5 : Clause := .both "市、县（市、区）人民政府" "将文明行为促进工作纳入国民经济和社会发展规划" "将属于财政支出范围的文明行为促进工作经费纳入本级预算"
theorem rule_8d200477b451_5 (f : Key → Fact) :
    evaluate check_8d200477b451_5 f = .opposed ↔ Opposed check_8d200477b451_5 f :=
  opposed_iff _ _
example : probes check_8d200477b451_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十四条（节选）　因污染、堵塞、设备故障、运行维护不当等原因造成海绵设施无法正常运行的，运行维护责任人应当按照相关标准及时予以恢复。
条件义务
-/
def check_5e3af66f11c0_24 : Clause := .duty "因污染、堵塞、设备故障、运行维护不当等原因造成海绵设施无法正常运行的" "运行维护责任人" "按照相关标准及时予以恢复"
theorem rule_5e3af66f11c0_24 (f : Key → Fact) :
    evaluate check_5e3af66f11c0_24 f = .opposed ↔ Opposed check_5e3af66f11c0_24 f :=
  opposed_iff _ _
example : probes check_5e3af66f11c0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第五条（节选）　县（市、区）人民政府应当明确街道办事处（乡、镇人民政府）承担指导和监督物业管理活动的工作机构和人员，并保障工作经费。
并列义务
-/
def check_9f4dbcbcf9e2_5 : Clause := .both "县（市、区）人民政府" "明确街道办事处（乡、镇人民政府）承担指导和监督物业管理活动的工作机构和人员" "保障工作经费"
theorem rule_9f4dbcbcf9e2_5 (f : Key → Fact) :
    evaluate check_9f4dbcbcf9e2_5 f = .opposed ↔ Opposed check_9f4dbcbcf9e2_5 f :=
  opposed_iff _ _
example : probes check_9f4dbcbcf9e2_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第二十六条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务人。
条件义务
-/
def check_9f4dbcbcf9e2_26 : Clause := .duty "业主、物业使用人装饰装修房屋的" "" "事先告知物业服务人"
theorem rule_9f4dbcbcf9e2_26 (f : Key → Fact) :
    evaluate check_9f4dbcbcf9e2_26 f = .opposed ↔ Opposed check_9f4dbcbcf9e2_26 f :=
  opposed_iff _ _
example : probes check_9f4dbcbcf9e2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
