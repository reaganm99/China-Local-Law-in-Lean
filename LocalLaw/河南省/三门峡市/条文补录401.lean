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

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十六条（节选）　日常养护责任人发生变更的，应当重新签订日常养护协议。
条件义务
-/
def check_14725648f1b8_16 : Clause := .duty "日常养护责任人发生变更的" "" "重新签订日常养护协议"
theorem rule_14725648f1b8_16 (f : Key → Fact) :
    evaluate check_14725648f1b8_16 f = .opposed ↔ Opposed check_14725648f1b8_16 f :=
  opposed_iff _ _
example : probes check_14725648f1b8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第二十二条（节选）　因建设施工对古树名木生长造成损害的，建设单位应当承担相应的复壮、养护费用。
条件义务
-/
def check_14725648f1b8_22 : Clause := .duty "因建设施工对古树名木生长造成损害的" "建设单位" "承担相应的复壮、养护费用"
theorem rule_14725648f1b8_22 (f : Key → Fact) :
    evaluate check_14725648f1b8_22 f = .opposed ↔ Opposed check_14725648f1b8_22 f :=
  opposed_iff _ _
example : probes check_14725648f1b8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十八条（节选）　产权人或者管理人不具备疏通、掏挖、清除、消毒、防疫和运输条件的，应当委托环境卫生作业单位进行。
条件义务
-/
def check_82213b7c4ea9_28 : Clause := .duty "产权人或者管理人不具备疏通、掏挖、清除、消毒、防疫和运输条件的" "" "委托环境卫生作业单位进行"
theorem rule_82213b7c4ea9_28 (f : Key → Fact) :
    evaluate check_82213b7c4ea9_28 f = .opposed ↔ Opposed check_82213b7c4ea9_28 f :=
  opposed_iff _ _
example : probes check_82213b7c4ea9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十一条（节选）　建设项目的生态环境影响报告书未依法批准的，不得开工建设。
条件禁止
-/
def check_6706978b09b5_11 : Clause := .ban "建设项目的生态环境影响报告书未依法批准的" "" "开工建设"
theorem rule_6706978b09b5_11 (f : Key → Fact) :
    evaluate check_6706978b09b5_11 f = .opposed ↔ Opposed check_6706978b09b5_11 f :=
  opposed_iff _ _
example : probes check_6706978b09b5_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第九条（节选）　现有详细规划未明确或者不能满足有关居家社区养老服务设施标准的，应当按照标准将居家社区养老服务设施作为规划条件纳入土地出让合同。
条件义务
-/
def check_5af196fa6a08_9 : Clause := .duty "现有详细规划未明确或者不能满足有关居家社区养老服务设施标准的" "" "按照标准将居家社区养老服务设施作为规划条件纳入土地出让合同"
theorem rule_5af196fa6a08_9 (f : Key → Fact) :
    evaluate check_5af196fa6a08_9 f = .opposed ↔ Opposed check_5af196fa6a08_9 f :=
  opposed_iff _ _
example : probes check_5af196fa6a08_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第九条（节选）　接到举报的有关部门应当按照相关规定调查处理，并对举报人信息保密。
并列义务
-/
def check_1f33dbecf7bf_9 : Clause := .both "接到举报的有关部门" "按照相关规定调查处理" "对举报人信息保密"
theorem rule_1f33dbecf7bf_9 (f : Key → Fact) :
    evaluate check_1f33dbecf7bf_9 f = .opposed ↔ Opposed check_1f33dbecf7bf_9 f :=
  opposed_iff _ _
example : probes check_1f33dbecf7bf_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第十八条（节选）　在一般保护名录的山体保护范围内进行生产和建设活动的，应当依法经过批准。
条件义务
-/
def check_1f33dbecf7bf_18 : Clause := .duty "在一般保护名录的山体保护范围内进行生产和建设活动的" "" "依法经过批准"
theorem rule_1f33dbecf7bf_18 (f : Key → Fact) :
    evaluate check_1f33dbecf7bf_18 f = .opposed ↔ Opposed check_1f33dbecf7bf_18 f :=
  opposed_iff _ _
example : probes check_1f33dbecf7bf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十八条（节选）　外国人违反上述规定的，小秦岭保护区管理机构应当及时制止并报告外事、国家安全、公安等部门处理。
条件义务
-/
def check_c3e40b26f7a9_18 : Clause := .duty "外国人违反上述规定的" "小秦岭保护区管理机构" "及时制止并报告外事、国家安全、公安等部门处理"
theorem rule_c3e40b26f7a9_18 (f : Key → Fact) :
    evaluate check_c3e40b26f7a9_18 f = .opposed ↔ Opposed check_c3e40b26f7a9_18 f :=
  opposed_iff _ _
example : probes check_c3e40b26f7a9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
