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

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十八条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_68191288a642_28 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_68191288a642_28 (f : Key → Fact) :
    evaluate check_68191288a642_28 f = .opposed ↔ Opposed check_68191288a642_28 f :=
  opposed_iff _ _
example : probes check_68191288a642_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第三十一条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_68191288a642_31 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_68191288a642_31 (f : Key → Fact) :
    evaluate check_68191288a642_31 f = .opposed ↔ Opposed check_68191288a642_31 f :=
  opposed_iff _ _
example : probes check_68191288a642_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第九条（节选）　市、旗县区人民政府自然资源主管部门在审批建设项目用地时，应当根据城镇供热专项规划预留供热设施配套建设用地。
阶段义务
-/
def check_8cfeb20a30c7_9 : Clause := .duty "市、旗县区人民政府自然资源主管部门在审批建设项目用地时" "" "根据城镇供热专项规划预留供热设施配套建设用地"
theorem rule_8cfeb20a30c7_9 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_9 f = .opposed ↔ Opposed check_8cfeb20a30c7_9 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十二条（节选）　建设单位在编制建设工程规划设计方案时，应当征求供热企业意见。
阶段义务
-/
def check_8cfeb20a30c7_12 : Clause := .duty "建设单位在编制建设工程规划设计方案时" "" "征求供热企业意见"
theorem rule_8cfeb20a30c7_12 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_12 f = .opposed ↔ Opposed check_8cfeb20a30c7_12 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十三条（节选）　新建房屋建筑供热系统验收合格后，供热企业应当及时接入供热管网。
阶段义务
-/
def check_8cfeb20a30c7_13 : Clause := .duty "新建房屋建筑供热系统验收合格后" "供热企业" "及时接入供热管网"
theorem rule_8cfeb20a30c7_13 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_13 f = .opposed ↔ Opposed check_8cfeb20a30c7_13 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十六条（节选）　供热企业供热能力不能满足用热需求时，供热主管部门应当及时调整其供热区域。
阶段义务
-/
def check_8cfeb20a30c7_16 : Clause := .duty "供热企业供热能力不能满足用热需求时" "供热主管部门" "及时调整其供热区域"
theorem rule_8cfeb20a30c7_16 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_16 f = .opposed ↔ Opposed check_8cfeb20a30c7_16 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第二十五条（节选）　供热企业办理停止或者恢复用热手续以及施工处理时，不得向热用户收取施工材料费和人工费等费用。
阶段禁止
-/
def check_8cfeb20a30c7_25 : Clause := .ban "供热企业办理停止或者恢复用热手续以及施工处理时" "" "向热用户收取施工材料费和人工费等费用"
theorem rule_8cfeb20a30c7_25 (f : Key → Fact) :
    evaluate check_8cfeb20a30c7_25 f = .opposed ↔ Opposed check_8cfeb20a30c7_25 f :=
  opposed_iff _ _
example : probes check_8cfeb20a30c7_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
