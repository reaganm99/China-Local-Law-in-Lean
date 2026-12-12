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

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第十三条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_eda75d09a9c1_13 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_eda75d09a9c1_13 (f : Key → Fact) :
    evaluate check_eda75d09a9c1_13 f = .opposed ↔ Opposed check_eda75d09a9c1_13 f :=
  opposed_iff _ _
example : probes check_eda75d09a9c1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十六条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_eda75d09a9c1_36 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_eda75d09a9c1_36 (f : Key → Fact) :
    evaluate check_eda75d09a9c1_36 f = .opposed ↔ Opposed check_eda75d09a9c1_36 f :=
  opposed_iff _ _
example : probes check_eda75d09a9c1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六十一条（节选）　市地方性法规实施一年后，主要负责执行的部门应当将实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_eda75d09a9c1_61 : Clause := .duty "市地方性法规实施一年后" "主要负责执行的部门" "将实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_eda75d09a9c1_61 (f : Key → Fact) :
    evaluate check_eda75d09a9c1_61 f = .opposed ↔ Opposed check_eda75d09a9c1_61 f :=
  opposed_iff _ _
example : probes check_eda75d09a9c1_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十八条（节选）　使用安塞腰鼓非物质文化遗产从事创作、改编、表演、产品开发等活动时，应当尊重其核心技艺和文化内涵。
阶段义务
-/
def check_dc808ef86621_18 : Clause := .duty "使用安塞腰鼓非物质文化遗产从事创作、改编、表演、产品开发等活动时" "" "尊重其核心技艺和文化内涵"
theorem rule_dc808ef86621_18 (f : Key → Fact) :
    evaluate check_dc808ef86621_18 f = .opposed ↔ Opposed check_dc808ef86621_18 f :=
  opposed_iff _ _
example : probes check_dc808ef86621_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十一条（节选）　旧城改造管理机构依法对非国有革命旧址所依存的建（构）筑物及其他设施进行征收前，应当征求文物主管部门意见。
阶段义务
-/
def check_424ec1f04578_31 : Clause := .duty "旧城改造管理机构依法对非国有革命旧址所依存的建（构）筑物及其他设施进行征收前" "" "征求文物主管部门意见"
theorem rule_424ec1f04578_31 (f : Key → Fact) :
    evaluate check_424ec1f04578_31 f = .opposed ↔ Opposed check_424ec1f04578_31 f :=
  opposed_iff _ _
example : probes check_424ec1f04578_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第九条（节选）　市、县（区）人民政府每年向本级人民代表大会及其常务委员会报告工作时，应当报告延河流域水污染防治情况。
阶段义务
-/
def check_58458c5574c3_9 : Clause := .duty "市、县（区）人民政府每年向本级人民代表大会及其常务委员会报告工作时" "" "报告延河流域水污染防治情况"
theorem rule_58458c5574c3_9 (f : Key → Fact) :
    evaluate check_58458c5574c3_9 f = .opposed ↔ Opposed check_58458c5574c3_9 f :=
  opposed_iff _ _
example : probes check_58458c5574c3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第十条（节选）　建设项目审批部门在审查集中供热工程项目申请时，应当征求集中供热行政主管部门的意见。
阶段义务
-/
def check_670cafe70ca9_10 : Clause := .duty "建设项目审批部门在审查集中供热工程项目申请时" "" "征求集中供热行政主管部门的意见"
theorem rule_670cafe70ca9_10 (f : Key → Fact) :
    evaluate check_670cafe70ca9_10 f = .opposed ↔ Opposed check_670cafe70ca9_10 f :=
  opposed_iff _ _
example : probes check_670cafe70ca9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第十九条（节选）　用户变更用热面积、用热量、用热性质等供用热合同约定的事项时，应当重新签订合同。
阶段义务
-/
def check_670cafe70ca9_19 : Clause := .duty "用户变更用热面积、用热量、用热性质等供用热合同约定的事项时" "" "重新签订合同"
theorem rule_670cafe70ca9_19 (f : Key → Fact) :
    evaluate check_670cafe70ca9_19 f = .opposed ↔ Opposed check_670cafe70ca9_19 f :=
  opposed_iff _ _
example : probes check_670cafe70ca9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
