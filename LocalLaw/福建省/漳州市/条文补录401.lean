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

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十三条（节选）　不能按时完成的，应当向主任会议作出书面报告。
条件义务
-/
def check_a97c2fdcdf8b_13 : Clause := .duty "不能按时完成的" "" "向主任会议作出书面报告"
theorem rule_a97c2fdcdf8b_13 (f : Key → Fact) :
    evaluate check_a97c2fdcdf8b_13 f = .opposed ↔ Opposed check_a97c2fdcdf8b_13 f :=
  opposed_iff _ _
example : probes check_a97c2fdcdf8b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十四条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及其他涉及社会公众切身利益等内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_a97c2fdcdf8b_14 : Clause := .duty "设定行政强制、行政处罚、行政许可、行政收费以及其他涉及社会公众切身利益等内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_a97c2fdcdf8b_14 (f : Key → Fact) :
    evaluate check_a97c2fdcdf8b_14 f = .opposed ↔ Opposed check_a97c2fdcdf8b_14 f :=
  opposed_iff _ _
example : probes check_a97c2fdcdf8b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_a97c2fdcdf8b_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_a97c2fdcdf8b_19 (f : Key → Fact) :
    evaluate check_a97c2fdcdf8b_19 f = .opposed ↔ Opposed check_a97c2fdcdf8b_19 f :=
  opposed_iff _ _
example : probes check_a97c2fdcdf8b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_a97c2fdcdf8b_40 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会、常务委员会有关工作机构反馈"
theorem rule_a97c2fdcdf8b_40 (f : Key → Fact) :
    evaluate check_a97c2fdcdf8b_40 f = .opposed ↔ Opposed check_a97c2fdcdf8b_40 f :=
  opposed_iff _ _
example : probes check_a97c2fdcdf8b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_a97c2fdcdf8b_68 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_a97c2fdcdf8b_68 (f : Key → Fact) :
    evaluate check_a97c2fdcdf8b_68 f = .opposed ↔ Opposed check_a97c2fdcdf8b_68 f :=
  opposed_iff _ _
example : probes check_a97c2fdcdf8b_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十四条（节选）　利用粪肥制成商品有机肥的，应当符合国家有机肥料标准。
条件义务
-/
def check_14f6752e9731_14 : Clause := .duty "利用粪肥制成商品有机肥的" "" "符合国家有机肥料标准"
theorem rule_14f6752e9731_14 (f : Key → Fact) :
    evaluate check_14f6752e9731_14 f = .opposed ↔ Opposed check_14f6752e9731_14 f :=
  opposed_iff _ _
example : probes check_14f6752e9731_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第十三条（节选）　国有建设用地出让地块涉及市区内河管理范围的，市自然资源主管部门应当将市区内河专项规划的相关要求纳入控制性详细规划。
条件义务
-/
def check_f69eb893d04a_13 : Clause := .duty "国有建设用地出让地块涉及市区内河管理范围的" "市自然资源主管部门" "将市区内河专项规划的相关要求纳入控制性详细规划"
theorem rule_f69eb893d04a_13 (f : Key → Fact) :
    evaluate check_f69eb893d04a_13 f = .opposed ↔ Opposed check_f69eb893d04a_13 f :=
  opposed_iff _ _
example : probes check_f69eb893d04a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第十七条（节选）　利用公共场地、公用设施等公共资源设置商业户外广告的，应当通过拍卖、招标等公平竞争方式出让。
条件义务
-/
def check_5385b59c8073_17 : Clause := .duty "利用公共场地、公用设施等公共资源设置商业户外广告的" "" "通过拍卖、招标等公平竞争方式出让"
theorem rule_5385b59c8073_17 (f : Key → Fact) :
    evaluate check_5385b59c8073_17 f = .opposed ↔ Opposed check_5385b59c8073_17 f :=
  opposed_iff _ _
example : probes check_5385b59c8073_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第十八条（节选）　转让户外广告设施和招牌的，转让人与受让人应当共同向原许可或者备案的城市管理部门办理变更登记。
条件义务
-/
def check_5385b59c8073_18 : Clause := .duty "转让户外广告设施和招牌的" "转让人与受让人" "共同向原许可或者备案的城市管理部门办理变更登记"
theorem rule_5385b59c8073_18 (f : Key → Fact) :
    evaluate check_5385b59c8073_18 f = .opposed ↔ Opposed check_5385b59c8073_18 f :=
  opposed_iff _ _
example : probes check_5385b59c8073_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第九条（节选）　通过政务服务平台已经提交电子申请材料的，政务服务机构不得要求申请人另行提交内容相同的纸质申请材料。
条件禁止
-/
def check_04c9c217521d_9 : Clause := .ban "通过政务服务平台已经提交电子申请材料的" "政务服务机构" "要求申请人另行提交内容相同的纸质申请材料"
theorem rule_04c9c217521d_9 (f : Key → Fact) :
    evaluate check_04c9c217521d_9 f = .opposed ↔ Opposed check_04c9c217521d_9 f :=
  opposed_iff _ _
example : probes check_04c9c217521d_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第十四条（节选）　从事海域养殖生产活动的，应当依法取得海域使用权证和养殖证。
条件义务
-/
def check_d9b4be4ef8e4_14 : Clause := .duty "从事海域养殖生产活动的" "" "依法取得海域使用权证和养殖证"
theorem rule_d9b4be4ef8e4_14 (f : Key → Fact) :
    evaluate check_d9b4be4ef8e4_14 f = .opposed ↔ Opposed check_d9b4be4ef8e4_14 f :=
  opposed_iff _ _
example : probes check_d9b4be4ef8e4_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十八条（节选）　市、县级人民政府应当建立和完善本级生活垃圾分类管理工作的综合考核制度，并纳入对各级政府和各相关职能部门绩效管理考核考评内容。
并列义务
-/
def check_cbaa54626751_28 : Clause := .both "市、县级人民政府" "建立和完善本级生活垃圾分类管理工作的综合考核制度" "纳入对各级政府和各相关职能部门绩效管理考核考评内容"
theorem rule_cbaa54626751_28 (f : Key → Fact) :
    evaluate check_cbaa54626751_28 f = .opposed ↔ Opposed check_cbaa54626751_28 f :=
  opposed_iff _ _
example : probes check_cbaa54626751_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
