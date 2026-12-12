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

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_66e50e816a9c_35 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_66e50e816a9c_35 (f : Key → Fact) :
    evaluate check_66e50e816a9c_35 f = .opposed ↔ Opposed check_66e50e816a9c_35 f :=
  opposed_iff _ _
example : probes check_66e50e816a9c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第六十八条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_66e50e816a9c_68 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_66e50e816a9c_68 (f : Key → Fact) :
    evaluate check_66e50e816a9c_68 f = .opposed ↔ Opposed check_66e50e816a9c_68 f :=
  opposed_iff _ _
example : probes check_66e50e816a9c_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第四条（节选）　市、县（市、区）人民政府应当将公园建设纳入国民经济和社会发展计划，并将政府投资建设管理的公园的保护、管理等费用列入本级财政预算。
并列义务
-/
def check_d9fef56c45ff_4 : Clause := .both "市、县（市、区）人民政府" "将公园建设纳入国民经济和社会发展计划" "将政府投资建设管理的公园的保护、管理等费用列入本级财政预算"
theorem rule_d9fef56c45ff_4 (f : Key → Fact) :
    evaluate check_d9fef56c45ff_4 f = .opposed ↔ Opposed check_d9fef56c45ff_4 f :=
  opposed_iff _ _
example : probes check_d9fef56c45ff_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9
原文节选
第十五条（节选）　因故不能开放的，应当提前公示。
条件义务
-/
def check_d9fef56c45ff_15 : Clause := .duty "因故不能开放的" "" "提前公示"
theorem rule_d9fef56c45ff_15 (f : Key → Fact) :
    evaluate check_d9fef56c45ff_15 f = .opposed ↔ Opposed check_d9fef56c45ff_15 f :=
  opposed_iff _ _
example : probes check_d9fef56c45ff_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697
原文节选
第十一条（节选）　设置的围挡占用城市道路或者存在其他交通安全隐患的，应当设置警示灯或者安全警示标识。
条件义务
-/
def check_4ca2e7861668_11 : Clause := .duty "设置的围挡占用城市道路或者存在其他交通安全隐患的" "" "设置警示灯或者安全警示标识"
theorem rule_4ca2e7861668_11 (f : Key → Fact) :
    evaluate check_4ca2e7861668_11 f = .opposed ↔ Opposed check_4ca2e7861668_11 f :=
  opposed_iff _ _
example : probes check_4ca2e7861668_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十五条（节选）　受理部门应当依法处理、答复，并为投诉人、举报人保密。
并列义务
-/
def check_83f7e081f7a3_15 : Clause := .both "受理部门" "依法处理、答复" "为投诉人、举报人保密"
theorem rule_83f7e081f7a3_15 (f : Key → Fact) :
    evaluate check_83f7e081f7a3_15 f = .opposed ↔ Opposed check_83f7e081f7a3_15 f :=
  opposed_iff _ _
example : probes check_83f7e081f7a3_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十五条（节选）　人员密集场所发生森林火灾的，其经营者、管理者或者现场工作人员应当立即组织、引导在场人员疏散。
条件义务
-/
def check_05dff3cf953a_15 : Clause := .duty "人员密集场所发生森林火灾的" "其经营者、管理者或者现场工作人员" "立即组织、引导在场人员疏散"
theorem rule_05dff3cf953a_15 (f : Key → Fact) :
    evaluate check_05dff3cf953a_15 f = .opposed ↔ Opposed check_05dff3cf953a_15 f :=
  opposed_iff _ _
example : probes check_05dff3cf953a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十四条（节选）　新建、改建、扩建城市道路的，应当按照规划设置非机动车道。
条件义务
-/
def check_ffa451c7b02c_14 : Clause := .duty "新建、改建、扩建城市道路的" "" "按照规划设置非机动车道"
theorem rule_ffa451c7b02c_14 (f : Key → Fact) :
    evaluate check_ffa451c7b02c_14 f = .opposed ↔ Opposed check_ffa451c7b02c_14 f :=
  opposed_iff _ _
example : probes check_ffa451c7b02c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第十九条（节选）　对当事人的违法行为依法不予行政处罚的，公安机关交通管理部门应当对当事人进行教育。
条件义务
-/
def check_ffa451c7b02c_19 : Clause := .duty "对当事人的违法行为依法不予行政处罚的" "公安机关交通管理部门" "对当事人进行教育"
theorem rule_ffa451c7b02c_19 (f : Key → Fact) :
    evaluate check_ffa451c7b02c_19 f = .opposed ↔ Opposed check_ffa451c7b02c_19 f :=
  opposed_iff _ _
example : probes check_ffa451c7b02c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第十九条（节选）　非国有不可移动红色资源保护责任人养护、修缮、修复能力不足的，红色资源所在地的人民政府应当给予支持。
条件义务
-/
def check_5de7790272c4_19 : Clause := .duty "非国有不可移动红色资源保护责任人养护、修缮、修复能力不足的" "红色资源所在地的人民政府" "给予支持"
theorem rule_5de7790272c4_19 (f : Key → Fact) :
    evaluate check_5de7790272c4_19 f = .opposed ↔ Opposed check_5de7790272c4_19 f :=
  opposed_iff _ _
example : probes check_5de7790272c4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
