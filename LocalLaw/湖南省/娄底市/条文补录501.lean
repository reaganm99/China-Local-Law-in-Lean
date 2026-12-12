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

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_c7b1e84ae1de_26 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_c7b1e84ae1de_26 (f : Key → Fact) :
    evaluate check_c7b1e84ae1de_26 f = .opposed ↔ Opposed check_c7b1e84ae1de_26 f :=
  opposed_iff _ _
example : probes check_c7b1e84ae1de_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第七条（节选）　村庄规划编制前，县（市、区）人民政府自然资源主管部门应当指导乡（镇）人民政府组织合理划定村民住房建设用地范围。
阶段义务
-/
def check_a48e59a5e5f7_7 : Clause := .duty "村庄规划编制前" "县（市、区）人民政府自然资源主管部门" "指导乡（镇）人民政府组织合理划定村民住房建设用地范围"
theorem rule_a48e59a5e5f7_7 (f : Key → Fact) :
    evaluate check_a48e59a5e5f7_7 f = .opposed ↔ Opposed check_a48e59a5e5f7_7 f :=
  opposed_iff _ _
example : probes check_a48e59a5e5f7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十四条（节选）　建设活动结束后，应当及时进行生态修复。
阶段义务
-/
def check_61a10b6a14ea_14 : Clause := .duty "建设活动结束后" "" "及时进行生态修复"
theorem rule_61a10b6a14ea_14 (f : Key → Fact) :
    evaluate check_61a10b6a14ea_14 f = .opposed ↔ Opposed check_61a10b6a14ea_14 f :=
  opposed_iff _ _
example : probes check_61a10b6a14ea_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十四条（节选）　编制或者修改湄江风景名胜区所在地的乡镇规划、湄江风景名胜区内的村庄规划时，有关部门应当书面征求湄江风景名胜区管理机构的意见。
阶段义务
-/
def check_b65071f4cc50_14 : Clause := .duty "编制或者修改湄江风景名胜区所在地的乡镇规划、湄江风景名胜区内的村庄规划时" "有关部门" "书面征求湄江风景名胜区管理机构的意见"
theorem rule_b65071f4cc50_14 (f : Key → Fact) :
    evaluate check_b65071f4cc50_14 f = .opposed ↔ Opposed check_b65071f4cc50_14 f :=
  opposed_iff _ _
example : probes check_b65071f4cc50_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
