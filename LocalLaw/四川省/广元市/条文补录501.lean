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

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十三条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_b6c931c2d55c_43 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_b6c931c2d55c_43 (f : Key → Fact) :
    evaluate check_b6c931c2d55c_43 f = .opposed ↔ Opposed check_b6c931c2d55c_43 f :=
  opposed_iff _ _
example : probes check_b6c931c2d55c_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十条（节选）　县（区）自然资源、林业等主管部门在组织开展剑门蜀道生态修复时，应当编制生态修复方案并报上一级主管部门批准。
阶段义务
-/
def check_d683bfa29475_20 : Clause := .duty "县（区）自然资源、林业等主管部门在组织开展剑门蜀道生态修复时" "" "编制生态修复方案并报上一级主管部门批准"
theorem rule_d683bfa29475_20 (f : Key → Fact) :
    evaluate check_d683bfa29475_20 f = .opposed ↔ Opposed check_d683bfa29475_20 f :=
  opposed_iff _ _
example : probes check_d683bfa29475_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十九条（节选）　城市绿化工程和建设项目附属绿化工程竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_861956b7227f_19 : Clause := .duty "城市绿化工程和建设项目附属绿化工程竣工后" "建设单位" "依法组织验收"
theorem rule_861956b7227f_19 (f : Key → Fact) :
    evaluate check_861956b7227f_19 f = .opposed ↔ Opposed check_861956b7227f_19 f :=
  opposed_iff _ _
example : probes check_861956b7227f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第二十条（节选）　公园绿地、居住区附属绿地竣工验收合格后，建设单位应当在该项目的显著位置永久公示绿化用地平面图、面积和限制性规定。
阶段义务
-/
def check_861956b7227f_20 : Clause := .duty "公园绿地、居住区附属绿地竣工验收合格后" "建设单位" "在该项目的显著位置永久公示绿化用地平面图、面积和限制性规定"
theorem rule_861956b7227f_20 (f : Key → Fact) :
    evaluate check_861956b7227f_20 f = .opposed ↔ Opposed check_861956b7227f_20 f :=
  opposed_iff _ _
example : probes check_861956b7227f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十八条（节选）　建设项目竣工验收合格后，建设单位应当在三个月内将海绵城市设施建设的工程档案资料移交城建档案管理机构。
阶段义务
-/
def check_f0810309e45a_18 : Clause := .duty "建设项目竣工验收合格后" "建设单位" "在三个月内将海绵城市设施建设的工程档案资料移交城建档案管理机构"
theorem rule_f0810309e45a_18 (f : Key → Fact) :
    evaluate check_f0810309e45a_18 f = .opposed ↔ Opposed check_f0810309e45a_18 f :=
  opposed_iff _ _
example : probes check_f0810309e45a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二十七条（节选）　湖区建设项目开工前，应当依法进行环境影响评价。
阶段义务
-/
def check_4ee2f5f66ba0_27 : Clause := .duty "湖区建设项目开工前" "" "依法进行环境影响评价"
theorem rule_4ee2f5f66ba0_27 (f : Key → Fact) :
    evaluate check_4ee2f5f66ba0_27 f = .opposed ↔ Opposed check_4ee2f5f66ba0_27 f :=
  opposed_iff _ _
example : probes check_4ee2f5f66ba0_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
