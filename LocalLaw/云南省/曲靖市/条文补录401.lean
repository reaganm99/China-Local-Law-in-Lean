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

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第十七条（节选）　负有监护职责的个人或者组织不履行监护职责、侵害被监护人合法权益或者因监护不力造成损害的，应当依法承担相应法律责任。
条件义务
-/
def check_4941c8b91a10_17 : Clause := .duty "负有监护职责的个人或者组织不履行监护职责、侵害被监护人合法权益或者因监护不力造成损害的" "" "依法承担相应法律责任"
theorem rule_4941c8b91a10_17 (f : Key → Fact) :
    evaluate check_4941c8b91a10_17 f = .opposed ↔ Opposed check_4941c8b91a10_17 f :=
  opposed_iff _ _
example : probes check_4941c8b91a10_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十九条（节选）　地方性法规草案涉及行政许可、行政处罚、行政强制等社会公共利益内容的或者与人民群众切身利益关系密切的，应当依法进行听证。
条件义务
-/
def check_79d7e9ae22cb_19 : Clause := .duty "地方性法规草案涉及行政许可、行政处罚、行政强制等社会公共利益内容的或者与人民群众切身利益关系密切的" "" "依法进行听证"
theorem rule_79d7e9ae22cb_19 (f : Key → Fact) :
    evaluate check_79d7e9ae22cb_19 f = .opposed ↔ Opposed check_79d7e9ae22cb_19 f :=
  opposed_iff _ _
example : probes check_79d7e9ae22cb_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十四条（节选）　有关国家机关未能在期限内作出配套具体规定的，应当向市人大常委会说明情况。
条件义务
-/
def check_79d7e9ae22cb_74 : Clause := .duty "有关国家机关未能在期限内作出配套具体规定的" "" "向市人大常委会说明情况"
theorem rule_79d7e9ae22cb_74 (f : Key → Fact) :
    evaluate check_79d7e9ae22cb_74 f = .opposed ↔ Opposed check_79d7e9ae22cb_74 f :=
  opposed_iff _ _
example : probes check_79d7e9ae22cb_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十五条（节选）　地方性法规施行满两年的，实施部门应当向市人大常委会书面报告实施情况。
条件义务
-/
def check_79d7e9ae22cb_75 : Clause := .duty "地方性法规施行满两年的" "实施部门" "向市人大常委会书面报告实施情况"
theorem rule_79d7e9ae22cb_75 (f : Key → Fact) :
    evaluate check_79d7e9ae22cb_75 f = .opposed ↔ Opposed check_79d7e9ae22cb_75 f :=
  opposed_iff _ _
example : probes check_79d7e9ae22cb_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第六条（节选）　曲靖市、会泽县人民政府应当将名城保护经费列入财政预算，并积极争取上级专项资金对名城保护的投入。
并列义务
-/
def check_0fee583408cd_6 : Clause := .both "曲靖市、会泽县人民政府" "将名城保护经费列入财政预算" "积极争取上级专项资金对名城保护的投入"
theorem rule_0fee583408cd_6 (f : Key → Fact) :
    evaluate check_0fee583408cd_6 f = .opposed ↔ Opposed check_0fee583408cd_6 f :=
  opposed_iff _ _
example : probes check_0fee583408cd_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十五条（节选）　被询问人、当事人拒绝签名或者盖章的，应当注明情况。
条件义务
-/
def check_41f9608dc501_15 : Clause := .duty "被询问人、当事人拒绝签名或者盖章的" "" "注明情况"
theorem rule_41f9608dc501_15 (f : Key → Fact) :
    evaluate check_41f9608dc501_15 f = .opposed ↔ Opposed check_41f9608dc501_15 f :=
  opposed_iff _ _
example : probes check_41f9608dc501_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十六条（节选）　对违法行为轻微的，应当采用说服教育、劝导示范等方式引导当事人及时纠正。
条件义务
-/
def check_41f9608dc501_16 : Clause := .duty "对违法行为轻微的" "" "采用说服教育、劝导示范等方式引导当事人及时纠正"
theorem rule_41f9608dc501_16 (f : Key → Fact) :
    evaluate check_41f9608dc501_16 f = .opposed ↔ Opposed check_41f9608dc501_16 f :=
  opposed_iff _ _
example : probes check_41f9608dc501_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第二十条（节选）　城市综合管理部门决定实施查封、扣押的，应当制作并当场交付查封、扣押决定书和清单。
条件义务
-/
def check_41f9608dc501_20 : Clause := .duty "城市综合管理部门决定实施查封、扣押的" "" "制作并当场交付查封、扣押决定书和清单"
theorem rule_41f9608dc501_20 (f : Key → Fact) :
    evaluate check_41f9608dc501_20 f = .opposed ↔ Opposed check_41f9608dc501_20 f :=
  opposed_iff _ _
example : probes check_41f9608dc501_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当将城市管理综合行政执法经费列入同级财政预算，并与城市发展速度和规模相适应。
并列义务
-/
def check_41f9608dc501_35 : Clause := .both "市、县（市、区）人民政府" "将城市管理综合行政执法经费列入同级财政预算" "与城市发展速度和规模相适应"
theorem rule_41f9608dc501_35 (f : Key → Fact) :
    evaluate check_41f9608dc501_35 f = .opposed ↔ Opposed check_41f9608dc501_35 f :=
  opposed_iff _ _
example : probes check_41f9608dc501_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十八条（节选）　人民调解组织在调解过程中发现社区（村）治理问题或者纠纷隐患的，应当及时向村（居）民委员会、乡（镇）人民政府、街道办事处提出意见和建议。
条件义务
-/
def check_4a84919ae7a7_18 : Clause := .duty "人民调解组织在调解过程中发现社区（村）治理问题或者纠纷隐患的" "" "及时向村（居）民委员会、乡（镇）人民政府、街道办事处提出意见和建议"
theorem rule_4a84919ae7a7_18 (f : Key → Fact) :
    evaluate check_4a84919ae7a7_18 f = .opposed ↔ Opposed check_4a84919ae7a7_18 f :=
  opposed_iff _ _
example : probes check_4a84919ae7a7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十七条（节选）　纠纷涉及人数较多、影响较大、可能影响社会稳定的，行政机关应当依法主动进行调解。
条件义务
-/
def check_4a84919ae7a7_27 : Clause := .duty "纠纷涉及人数较多、影响较大、可能影响社会稳定的" "行政机关" "依法主动进行调解"
theorem rule_4a84919ae7a7_27 (f : Key → Fact) :
    evaluate check_4a84919ae7a7_27 f = .opposed ↔ Opposed check_4a84919ae7a7_27 f :=
  opposed_iff _ _
example : probes check_4a84919ae7a7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十八条（节选）　调解或者和解不成的，应当依法处理或者引导当事人依法选择其他途径解决纠纷。
条件义务
-/
def check_4a84919ae7a7_28 : Clause := .duty "调解或者和解不成的" "" "依法处理或者引导当事人依法选择其他途径解决纠纷"
theorem rule_4a84919ae7a7_28 (f : Key → Fact) :
    evaluate check_4a84919ae7a7_28 f = .opposed ↔ Opposed check_4a84919ae7a7_28 f :=
  opposed_iff _ _
example : probes check_4a84919ae7a7_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十一条（节选）　当事人申请行政裁决的，应当在规定期限内向具有行政裁决职能的行政机关提出行政裁决申请。
条件义务
-/
def check_4a84919ae7a7_31 : Clause := .duty "当事人申请行政裁决的" "" "在规定期限内向具有行政裁决职能的行政机关提出行政裁决申请"
theorem rule_4a84919ae7a7_31 (f : Key → Fact) :
    evaluate check_4a84919ae7a7_31 f = .opposed ↔ Opposed check_4a84919ae7a7_31 f :=
  opposed_iff _ _
example : probes check_4a84919ae7a7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十七条（节选）　当事人自愿调解的，人民法院应当将案件材料移交给调解纠纷的组织、机构。
条件义务
-/
def check_4a84919ae7a7_37 : Clause := .duty "当事人自愿调解的" "人民法院" "将案件材料移交给调解纠纷的组织、机构"
theorem rule_4a84919ae7a7_37 (f : Key → Fact) :
    evaluate check_4a84919ae7a7_37 f = .opposed ↔ Opposed check_4a84919ae7a7_37 f :=
  opposed_iff _ _
example : probes check_4a84919ae7a7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第九条（节选）　施工许可证其他内容发生变更的，应当向住房城乡建设行政主管部门申请办理变更手续。
条件义务
-/
def check_cb872867fa85_9 : Clause := .duty "施工许可证其他内容发生变更的" "" "向住房城乡建设行政主管部门申请办理变更手续"
theorem rule_cb872867fa85_9 (f : Key → Fact) :
    evaluate check_cb872867fa85_9 f = .opposed ↔ Opposed check_cb872867fa85_9 f :=
  opposed_iff _ _
example : probes check_cb872867fa85_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十六条（节选）　建设工程未取得施工许可证的，监理单位不得签发开工令。
条件禁止
-/
def check_cb872867fa85_16 : Clause := .ban "建设工程未取得施工许可证的" "监理单位" "签发开工令"
theorem rule_cb872867fa85_16 (f : Key → Fact) :
    evaluate check_cb872867fa85_16 f = .opposed ↔ Opposed check_cb872867fa85_16 f :=
  opposed_iff _ _
example : probes check_cb872867fa85_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十八条（节选）　建设工程在建设过程中因故中止或者恢复施工的，建设单位应当及时向住房城乡建设行政主管部门报告。
条件义务
-/
def check_cb872867fa85_28 : Clause := .duty "建设工程在建设过程中因故中止或者恢复施工的" "建设单位" "及时向住房城乡建设行政主管部门报告"
theorem rule_cb872867fa85_28 (f : Key → Fact) :
    evaluate check_cb872867fa85_28 f = .opposed ↔ Opposed check_cb872867fa85_28 f :=
  opposed_iff _ _
example : probes check_cb872867fa85_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十一条（节选）　确需调整的，应当按照规定程序报请批准。
条件义务
-/
def check_619024c77c1d_11 : Clause := .duty "确需调整的" "" "按照规定程序报请批准"
theorem rule_619024c77c1d_11 (f : Key → Fact) :
    evaluate check_619024c77c1d_11 f = .opposed ↔ Opposed check_619024c77c1d_11 f :=
  opposed_iff _ _
example : probes check_619024c77c1d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第七条（节选）　市、县（市、区）人民政府应当将集中式饮用水水源地保护和管理经费纳入同级财政预算，并建立保护目标责任制和考核评价体系。
并列义务
-/
def check_d30f74bd1776_7 : Clause := .both "市、县（市、区）人民政府" "将集中式饮用水水源地保护和管理经费纳入同级财政预算" "建立保护目标责任制和考核评价体系"
theorem rule_d30f74bd1776_7 (f : Key → Fact) :
    evaluate check_d30f74bd1776_7 f = .opposed ↔ Opposed check_d30f74bd1776_7 f :=
  opposed_iff _ _
example : probes check_d30f74bd1776_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
