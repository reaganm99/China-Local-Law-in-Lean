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

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第三十三条（节选）　法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_6ff3f224b483_33 : Clause := .duty "法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_6ff3f224b483_33 (f : Key → Fact) :
    evaluate check_6ff3f224b483_33 f = .opposed ↔ Opposed check_6ff3f224b483_33 f :=
  opposed_iff _ _
example : probes check_6ff3f224b483_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第四十六条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自法规施行之日起1年内作出规定。
条件义务
-/
def check_6ff3f224b483_46 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自法规施行之日起1年内作出规定"
theorem rule_6ff3f224b483_46 (f : Key → Fact) :
    evaluate check_6ff3f224b483_46 f = .opposed ↔ Opposed check_6ff3f224b483_46 f :=
  opposed_iff _ _
example : probes check_6ff3f224b483_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十八条（节选）　设立养老机构的，应当符合国家规定的有关条件并依法办理登记、备案。
条件义务
-/
def check_a71f237d9f2d_18 : Clause := .duty "设立养老机构的" "" "符合国家规定的有关条件并依法办理登记、备案"
theorem rule_a71f237d9f2d_18 (f : Key → Fact) :
    evaluate check_a71f237d9f2d_18 f = .opposed ↔ Opposed check_a71f237d9f2d_18 f :=
  opposed_iff _ _
example : probes check_a71f237d9f2d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第二十三条（节选）　无法避开的，市、县（市、区）人民政府及其有关部门应当按照相关规定采取相应的安全防护措施。
条件义务
-/
def check_98ccfe2faed2_23 : Clause := .duty "无法避开的" "市、县（市、区）人民政府及其有关部门" "按照相关规定采取相应的安全防护措施"
theorem rule_98ccfe2faed2_23 (f : Key → Fact) :
    evaluate check_98ccfe2faed2_23 f = .opposed ↔ Opposed check_98ccfe2faed2_23 f :=
  opposed_iff _ _
example : probes check_98ccfe2faed2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
