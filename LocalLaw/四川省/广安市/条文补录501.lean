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

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十二条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a86f31bf00d7_42 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a86f31bf00d7_42 (f : Key → Fact) :
    evaluate check_a86f31bf00d7_42 f = .opposed ↔ Opposed check_a86f31bf00d7_42 f :=
  opposed_iff _ _
example : probes check_a86f31bf00d7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十三条（节选）　旧城区改建和道路更新改造时，应当同步实施雨水、污水分流改造。
阶段义务
-/
def check_7a56283a42de_13 : Clause := .duty "旧城区改建和道路更新改造时" "" "同步实施雨水、污水分流改造"
theorem rule_7a56283a42de_13 (f : Key → Fact) :
    evaluate check_7a56283a42de_13 f = .opposed ↔ Opposed check_7a56283a42de_13 f :=
  opposed_iff _ _
example : probes check_7a56283a42de_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第十四条（节选）　市、县（市、区）人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落以及文化和旅游等专项规划时，应当体现红色资源保护传承的要求。
阶段义务
-/
def check_f9e301db3516_14 : Clause := .duty "市、县（市、区）人民政府在编制历史文化名城名镇名村、风景名胜区、传统村落以及文化和旅游等专项规划时" "" "体现红色资源保护传承的要求"
theorem rule_f9e301db3516_14 (f : Key → Fact) :
    evaluate check_f9e301db3516_14 f = .opposed ↔ Opposed check_f9e301db3516_14 f :=
  opposed_iff _ _
example : probes check_f9e301db3516_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十六条（节选）　新建、改建、扩建的集中式供水设施（含二次供水设施）投入使用前，建设单位或者供水企业应当对供水设施进行清洗消毒。
阶段义务
-/
def check_6d672fd32cbf_26 : Clause := .duty "新建、改建、扩建的集中式供水设施（含二次供水设施）投入使用前" "建设单位或者供水企业" "对供水设施进行清洗消毒"
theorem rule_6d672fd32cbf_26 (f : Key → Fact) :
    evaluate check_6d672fd32cbf_26 f = .opposed ↔ Opposed check_6d672fd32cbf_26 f :=
  opposed_iff _ _
example : probes check_6d672fd32cbf_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第三十一条（节选）　供水企业在完成抢修作业后，应当将因抢修作业影响到的相关设施或者妨碍物恢复原状。
阶段义务
-/
def check_6d672fd32cbf_31 : Clause := .duty "供水企业在完成抢修作业后" "" "将因抢修作业影响到的相关设施或者妨碍物恢复原状"
theorem rule_6d672fd32cbf_31 (f : Key → Fact) :
    evaluate check_6d672fd32cbf_31 f = .opposed ↔ Opposed check_6d672fd32cbf_31 f :=
  opposed_iff _ _
example : probes check_6d672fd32cbf_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
