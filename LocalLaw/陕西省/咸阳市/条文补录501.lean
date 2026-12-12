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

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十八条（节选）　制定与市场主体生产经营活动密切相关的政府规章、规范性文件和政策措施时，政府及有关部门应当按照规定进行公平竞争审查。
阶段义务
-/
def check_5ba6611f49a4_48 : Clause := .duty "制定与市场主体生产经营活动密切相关的政府规章、规范性文件和政策措施时" "政府及有关部门" "按照规定进行公平竞争审查"
theorem rule_5ba6611f49a4_48 (f : Key → Fact) :
    evaluate check_5ba6611f49a4_48 f = .opposed ↔ Opposed check_5ba6611f49a4_48 f :=
  opposed_iff _ _
example : probes check_5ba6611f49a4_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十五条（节选）　职务科技成果转化后，单位应当按照规定或者与科学技术人员约定科技成果转化的奖励和报酬的方式、数额和时限。
阶段义务
-/
def check_736701d5a470_45 : Clause := .duty "职务科技成果转化后" "单位" "按照规定或者与科学技术人员约定科技成果转化的奖励和报酬的方式、数额和时限"
theorem rule_736701d5a470_45 (f : Key → Fact) :
    evaluate check_736701d5a470_45 f = .opposed ↔ Opposed check_736701d5a470_45 f :=
  opposed_iff _ _
example : probes check_736701d5a470_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第三十一条（节选）　有关的委员会之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_6cb0dcf265d9_31 : Clause := .duty "有关的委员会之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_6cb0dcf265d9_31 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_31 f = .opposed ↔ Opposed check_6cb0dcf265d9_31 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第五十四条（节选）　向市人民代表大会常务委员会提出法规案时，应当提供第三方评估报告。
阶段义务
-/
def check_6cb0dcf265d9_54 : Clause := .duty "向市人民代表大会常务委员会提出法规案时" "" "提供第三方评估报告"
theorem rule_6cb0dcf265d9_54 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_54 f = .opposed ↔ Opposed check_6cb0dcf265d9_54 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第五十九条（节选）　市地方性法规修改后，应当公布新的法规文本。
阶段义务
-/
def check_6cb0dcf265d9_59 : Clause := .duty "市地方性法规修改后" "" "公布新的法规文本"
theorem rule_6cb0dcf265d9_59 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_59 f = .opposed ↔ Opposed check_6cb0dcf265d9_59 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十四条（节选）　市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后，主要负责执行的部门应当将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会。
阶段义务
-/
def check_6cb0dcf265d9_64 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的市地方性法规实施一年后" "主要负责执行的部门" "将法规实施情况书面报告法制委员会、有关的委员会和常务委员会法制工作委员会"
theorem rule_6cb0dcf265d9_64 (f : Key → Fact) :
    evaluate check_6cb0dcf265d9_64 f = .opposed ↔ Opposed check_6cb0dcf265d9_64 f :=
  opposed_iff _ _
example : probes check_6cb0dcf265d9_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第十九条（节选）　重污染天气应急响应结束后，市、县（市、区）人民政府应当及时对应急预案实施情况进行评估。
阶段义务
-/
def check_56768805f4ca_19 : Clause := .duty "重污染天气应急响应结束后" "市、县（市、区）人民政府" "及时对应急预案实施情况进行评估"
theorem rule_56768805f4ca_19 (f : Key → Fact) :
    evaluate check_56768805f4ca_19 f = .opposed ↔ Opposed check_56768805f4ca_19 f :=
  opposed_iff _ _
example : probes check_56768805f4ca_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第十八条（节选）　文物主管部门接到报告后，应当依法处理。
阶段义务
-/
def check_09534db470f8_18 : Clause := .duty "文物主管部门接到报告后" "" "依法处理"
theorem rule_09534db470f8_18 (f : Key → Fact) :
    evaluate check_09534db470f8_18 f = .opposed ↔ Opposed check_09534db470f8_18 f :=
  opposed_iff _ _
example : probes check_09534db470f8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
