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

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十四条（节选）　因城市建设或者其他特殊需要临时占用公园广场用地的，建设单位应当按照有关规定办理临时占用许可。
条件义务
-/
def check_fdcc39418e9d_14 : Clause := .duty "因城市建设或者其他特殊需要临时占用公园广场用地的" "建设单位" "按照有关规定办理临时占用许可"
theorem rule_fdcc39418e9d_14 (f : Key → Fact) :
    evaluate check_fdcc39418e9d_14 f = .opposed ↔ Opposed check_fdcc39418e9d_14 f :=
  opposed_iff _ _
example : probes check_fdcc39418e9d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十条（节选）　因故不能开放或者需要实行人数控制的，应当提前通过新闻媒体或在相关网站及公园主要出入口显著位置公告。
条件义务
-/
def check_fdcc39418e9d_20 : Clause := .duty "因故不能开放或者需要实行人数控制的" "" "提前通过新闻媒体或在相关网站及公园主要出入口显著位置公告"
theorem rule_fdcc39418e9d_20 (f : Key → Fact) :
    evaluate check_fdcc39418e9d_20 f = .opposed ↔ Opposed check_fdcc39418e9d_20 f :=
  opposed_iff _ _
example : probes check_fdcc39418e9d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十二条（节选）　政府管理的公园广场的配套商业设施对外出租的，应当按照国有资产使用和管理的有关规定办理。
条件义务
-/
def check_fdcc39418e9d_22 : Clause := .duty "政府管理的公园广场的配套商业设施对外出租的" "" "按照国有资产使用和管理的有关规定办理"
theorem rule_fdcc39418e9d_22 (f : Key → Fact) :
    evaluate check_fdcc39418e9d_22 f = .opposed ↔ Opposed check_fdcc39418e9d_22 f :=
  opposed_iff _ _
example : probes check_fdcc39418e9d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二十九条（节选）　转让、出租历史建筑的，转让人、出租人应当将保护修缮要求告知受让人、承租人。
条件义务
-/
def check_9134ee6f3886_29 : Clause := .duty "转让、出租历史建筑的" "转让人、出租人" "将保护修缮要求告知受让人、承租人"
theorem rule_9134ee6f3886_29 (f : Key → Fact) :
    evaluate check_9134ee6f3886_29 f = .opposed ↔ Opposed check_9134ee6f3886_29 f :=
  opposed_iff _ _
example : probes check_9134ee6f3886_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十五条（节选）　现有的户外广告、招牌等设施不符合保护规划要求的，应当依法更换或者限期拆除。
条件义务
-/
def check_9134ee6f3886_35 : Clause := .duty "现有的户外广告、招牌等设施不符合保护规划要求的" "" "依法更换或者限期拆除"
theorem rule_9134ee6f3886_35 (f : Key → Fact) :
    evaluate check_9134ee6f3886_35 f = .opposed ↔ Opposed check_9134ee6f3886_35 f :=
  opposed_iff _ _
example : probes check_9134ee6f3886_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十六条（节选）　确因特殊情况需要更名的，应当依照相关法律、法规和国家、自治区的有关规定执行。
条件义务
-/
def check_9134ee6f3886_36 : Clause := .duty "确因特殊情况需要更名的" "" "依照相关法律、法规和国家、自治区的有关规定执行"
theorem rule_9134ee6f3886_36 (f : Key → Fact) :
    evaluate check_9134ee6f3886_36 f = .opposed ↔ Opposed check_9134ee6f3886_36 f :=
  opposed_iff _ _
example : probes check_9134ee6f3886_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第二十五条（节选）　因建设项目施工造成城市绿化及设施损坏的，施工单位应当承担赔偿责任。
条件义务
-/
def check_ee089d6b8452_25 : Clause := .duty "因建设项目施工造成城市绿化及设施损坏的" "施工单位" "承担赔偿责任"
theorem rule_ee089d6b8452_25 (f : Key → Fact) :
    evaluate check_ee089d6b8452_25 f = .opposed ↔ Opposed check_ee089d6b8452_25 f :=
  opposed_iff _ _
example : probes check_ee089d6b8452_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第三十条（节选）　影响安全的，应当设立围栏等安全设施。
条件义务
-/
def check_ee089d6b8452_30 : Clause := .duty "影响安全的" "" "设立围栏等安全设施"
theorem rule_ee089d6b8452_30 (f : Key → Fact) :
    evaluate check_ee089d6b8452_30 f = .opposed ↔ Opposed check_ee089d6b8452_30 f :=
  opposed_iff _ _
example : probes check_ee089d6b8452_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第十九条（节选）　村寨所在地的村民委员会应当第一时间组织人员疏散和火灾扑救，并及时向乡镇人民政府上报火灾情况。
并列义务
-/
def check_adef084d0f67_19 : Clause := .both "村寨所在地的村民委员会" "第一时间组织人员疏散和火灾扑救" "及时向乡镇人民政府上报火灾情况"
theorem rule_adef084d0f67_19 (f : Key → Fact) :
    evaluate check_adef084d0f67_19 f = .opposed ↔ Opposed check_adef084d0f67_19 f :=
  opposed_iff _ _
example : probes check_adef084d0f67_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第十三条（节选）　停车场因客观条件限制无法补建的，应当根据实际条件采取有效措施提高停车服务水平。
条件义务
-/
def check_892e1d1ea7c3_13 : Clause := .duty "停车场因客观条件限制无法补建的" "" "根据实际条件采取有效措施提高停车服务水平"
theorem rule_892e1d1ea7c3_13 (f : Key → Fact) :
    evaluate check_892e1d1ea7c3_13 f = .opposed ↔ Opposed check_892e1d1ea7c3_13 f :=
  opposed_iff _ _
example : probes check_892e1d1ea7c3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十八条（节选）　市、县（区）人民政府应当组织开展与柳州螺蛳粉生产活动密切相关、具有传承保护价值的传统工艺、节庆、民俗、文献、手稿等相关资源调查，并纳入保护利用范畴。
并列义务
-/
def check_5515cb2c5de3_48 : Clause := .both "市、县（区）人民政府" "组织开展与柳州螺蛳粉生产活动密切相关、具有传承保护价值的传统工艺、节庆、民俗、文献、手稿等相关资源调查" "纳入保护利用范畴"
theorem rule_5515cb2c5de3_48 (f : Key → Fact) :
    evaluate check_5515cb2c5de3_48 f = .opposed ↔ Opposed check_5515cb2c5de3_48 f :=
  opposed_iff _ _
example : probes check_5515cb2c5de3_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第六条（节选）　市、县（区）人民政府应当将柳江流域生态环境保护纳入国民经济和社会发展规划，并将柳江流域生态环境保护工作经费列入本级预算。
并列义务
-/
def check_ced97e37df00_6 : Clause := .both "市、县（区）人民政府" "将柳江流域生态环境保护纳入国民经济和社会发展规划" "将柳江流域生态环境保护工作经费列入本级预算"
theorem rule_ced97e37df00_6 (f : Key → Fact) :
    evaluate check_ced97e37df00_6 f = .opposed ↔ Opposed check_ced97e37df00_6 f :=
  opposed_iff _ _
example : probes check_ced97e37df00_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第十六条（节选）　相关权利人的合法权益因保护柳江流域生态环境需要遭受损失的，市、县（区）人民政府应当按照有关规定给予公平合理补偿。
条件义务
-/
def check_ced97e37df00_16 : Clause := .duty "相关权利人的合法权益因保护柳江流域生态环境需要遭受损失的" "市、县（区）人民政府" "按照有关规定给予公平合理补偿"
theorem rule_ced97e37df00_16 (f : Key → Fact) :
    evaluate check_ced97e37df00_16 f = .opposed ↔ Opposed check_ced97e37df00_16 f :=
  opposed_iff _ _
example : probes check_ced97e37df00_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十一条（节选）　市、县（区）人民政府应当协调属地海事管理机构依法划定本行政区域内的船舶锚地、停泊区、作业区，并在上述区域建设相应的锚泊和助航设施。
并列义务
-/
def check_ced97e37df00_31 : Clause := .both "市、县（区）人民政府" "协调属地海事管理机构依法划定本行政区域内的船舶锚地、停泊区、作业区" "在上述区域建设相应的锚泊和助航设施"
theorem rule_ced97e37df00_31 (f : Key → Fact) :
    evaluate check_ced97e37df00_31 f = .opposed ↔ Opposed check_ced97e37df00_31 f :=
  opposed_iff _ _
example : probes check_ced97e37df00_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第三十八条（节选）　市、县人民政府应当确定柳江流域生态环境保护范围内受保护石山的范围，并向社会公布。
并列义务
-/
def check_ced97e37df00_38 : Clause := .both "市、县人民政府" "确定柳江流域生态环境保护范围内受保护石山的范围" "向社会公布"
theorem rule_ced97e37df00_38 (f : Key → Fact) :
    evaluate check_ced97e37df00_38 f = .opposed ↔ Opposed check_ced97e37df00_38 f :=
  opposed_iff _ _
example : probes check_ced97e37df00_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第三条（节选）　市、县（区）人民政府自然资源和规划、住房和城乡建设等部门应当优化电动车停放、充电场所建设项目的相关审批程序，并做好相关衔接工作。
并列义务
-/
def check_75b5ee52b50e_3 : Clause := .both "市、县（区）人民政府自然资源和规划、住房和城乡建设等部门" "优化电动车停放、充电场所建设项目的相关审批程序" "做好相关衔接工作"
theorem rule_75b5ee52b50e_3 (f : Key → Fact) :
    evaluate check_75b5ee52b50e_3 f = .opposed ↔ Opposed check_75b5ee52b50e_3 f :=
  opposed_iff _ _
example : probes check_75b5ee52b50e_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十五条（节选）　法规涉及新设行政许可、行政强制措施以及关系社会公众切身利益等内容的，起草单位应当通过举行听证会、论证会等形式听取意见。
条件义务
-/
def check_625dff11d637_15 : Clause := .duty "法规涉及新设行政许可、行政强制措施以及关系社会公众切身利益等内容的" "起草单位" "通过举行听证会、论证会等形式听取意见"
theorem rule_625dff11d637_15 (f : Key → Fact) :
    evaluate check_625dff11d637_15 f = .opposed ↔ Opposed check_625dff11d637_15 f :=
  opposed_iff _ _
example : probes check_625dff11d637_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十六条（节选）　市人民政府不能按时完成立法规划和立法计划确定的起草、提请工作的，应当向市人民代表大会常务委员会书面说明原因。
条件义务
-/
def check_625dff11d637_16 : Clause := .duty "市人民政府不能按时完成立法规划和立法计划确定的起草、提请工作的" "" "向市人民代表大会常务委员会书面说明原因"
theorem rule_625dff11d637_16 (f : Key → Fact) :
    evaluate check_625dff11d637_16 f = .opposed ↔ Opposed check_625dff11d637_16 f :=
  opposed_iff _ _
example : probes check_625dff11d637_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_625dff11d637_31 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_625dff11d637_31 (f : Key → Fact) :
    evaluate check_625dff11d637_31 f = .opposed ↔ Opposed check_625dff11d637_31 f :=
  opposed_iff _ _
example : probes check_625dff11d637_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十八条（节选）　对有关的专门委员会的审议意见没有采纳的，法制委员会应当向有关的专门委员会反馈。
条件义务
-/
def check_625dff11d637_38 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "法制委员会" "向有关的专门委员会反馈"
theorem rule_625dff11d637_38 (f : Key → Fact) :
    evaluate check_625dff11d637_38 f = .opposed ↔ Opposed check_625dff11d637_38 f :=
  opposed_iff _ _
example : probes check_625dff11d637_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第六十三条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_625dff11d637_63 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_625dff11d637_63 (f : Key → Fact) :
    evaluate check_625dff11d637_63 f = .opposed ↔ Opposed check_625dff11d637_63 f :=
  opposed_iff _ _
example : probes check_625dff11d637_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第六十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_625dff11d637_66 : Clause := .duty "地方性法规被修改的" "" "公布新的地方性法规文本"
theorem rule_625dff11d637_66 (f : Key → Fact) :
    evaluate check_625dff11d637_66 f = .opposed ↔ Opposed check_625dff11d637_66 f :=
  opposed_iff _ _
example : probes check_625dff11d637_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十条（节选）　企业应当按照规定足额提取和使用职工教育培训经费，并按照规定的比例用于一线职工培训和继续教育。
并列义务
-/
def check_e7f245f3fbe7_20 : Clause := .both "企业" "按照规定足额提取和使用职工教育培训经费" "按照规定的比例用于一线职工培训和继续教育"
theorem rule_e7f245f3fbe7_20 (f : Key → Fact) :
    evaluate check_e7f245f3fbe7_20 f = .opposed ↔ Opposed check_e7f245f3fbe7_20 f :=
  opposed_iff _ _
example : probes check_e7f245f3fbe7_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十三条（节选）　确因生态环境保护和旅游基础设施配套需要进行建设的，应当符合控制性详细规划并报市人民政府批准。
条件义务
-/
def check_eea38aadb2d2_13 : Clause := .duty "确因生态环境保护和旅游基础设施配套需要进行建设的" "" "符合控制性详细规划并报市人民政府批准"
theorem rule_eea38aadb2d2_13 (f : Key → Fact) :
    evaluate check_eea38aadb2d2_13 f = .opposed ↔ Opposed check_eea38aadb2d2_13 f :=
  opposed_iff _ _
example : probes check_eea38aadb2d2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913997aab568f
原文节选
第九条（节选）　未依法取得服务许可证的，不得从事餐厨垃圾经营性收集、运输、处置活动。
条件禁止
-/
def check_fc52fb5af7e9_9 : Clause := .ban "未依法取得服务许可证的" "" "从事餐厨垃圾经营性收集、运输、处置活动"
theorem rule_fc52fb5af7e9_9 (f : Key → Fact) :
    evaluate check_fc52fb5af7e9_9 f = .opposed ↔ Opposed check_fc52fb5af7e9_9 f :=
  opposed_iff _ _
example : probes check_fc52fb5af7e9_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
