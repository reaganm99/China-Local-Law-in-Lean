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

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十二条（节选）　市人民政府年度立法计划通过后，应当及时书面报送常务委员会。
阶段义务
-/
def check_a86a5b2b49ea_12 : Clause := .duty "市人民政府年度立法计划通过后" "" "及时书面报送常务委员会"
theorem rule_a86a5b2b49ea_12 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_12 f = .opposed ↔ Opposed check_a86a5b2b49ea_12 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十八条（节选）　立法规划草案、年度立法计划草案经主任会议通过后，应当印发常务委员会会议并向社会公布。
阶段义务
-/
def check_a86a5b2b49ea_18 : Clause := .duty "立法规划草案、年度立法计划草案经主任会议通过后" "" "印发常务委员会会议并向社会公布"
theorem rule_a86a5b2b49ea_18 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_18 f = .opposed ↔ Opposed check_a86a5b2b49ea_18 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十三条（节选）　地方性法规案在提请审议前，应当对地方性法规案中有关执法主体的职责和权限划分以及与部门规章、省人民政府规章不一致的规定等重大问题做好协调工作。
阶段义务
-/
def check_a86a5b2b49ea_23 : Clause := .duty "地方性法规案在提请审议前" "" "对地方性法规案中有关执法主体的职责和权限划分以及与部门规章、省人民政府规章不一致的规定等重大问题做好协调工作"
theorem rule_a86a5b2b49ea_23 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_23 f = .opposed ↔ Opposed check_a86a5b2b49ea_23 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_a86a5b2b49ea_39 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_a86a5b2b49ea_39 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_39 f = .opposed ↔ Opposed check_a86a5b2b49ea_39 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十七条（节选）　专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a86a5b2b49ea_47 : Clause := .duty "专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a86a5b2b49ea_47 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_47 f = .opposed ↔ Opposed check_a86a5b2b49ea_47 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十八条（节选）　地方性法规颁布后，应当在一个月内印制法规单行本。
阶段义务
-/
def check_a86a5b2b49ea_68 : Clause := .duty "地方性法规颁布后" "" "在一个月内印制法规单行本"
theorem rule_a86a5b2b49ea_68 (f : Key → Fact) :
    evaluate check_a86a5b2b49ea_68 f = .opposed ↔ Opposed check_a86a5b2b49ea_68 f :=
  opposed_iff _ _
example : probes check_a86a5b2b49ea_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十三条（节选）　污水处理主管部门、生态环境主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_fde7b61664bb_23 : Clause := .duty "污水处理主管部门、生态环境主管部门接到报告后" "" "及时核查处理"
theorem rule_fde7b61664bb_23 (f : Key → Fact) :
    evaluate check_fde7b61664bb_23 f = .opposed ↔ Opposed check_fde7b61664bb_23 f :=
  opposed_iff _ _
example : probes check_fde7b61664bb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十六条（节选）　市、县级人民政府规划农贸市场、大型交易市场等公共区域时，应当避开红军文物保护单位和红军纪念设施。
阶段义务
-/
def check_05d6aa0fa83f_36 : Clause := .duty "市、县级人民政府规划农贸市场、大型交易市场等公共区域时" "" "避开红军文物保护单位和红军纪念设施"
theorem rule_05d6aa0fa83f_36 (f : Key → Fact) :
    evaluate check_05d6aa0fa83f_36 f = .opposed ↔ Opposed check_05d6aa0fa83f_36 f :=
  opposed_iff _ _
example : probes check_05d6aa0fa83f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十条（节选）　市、县级人民政府有关部门在批准涉及红军文物的旅游项目时，应当征求同级文物行政主管部门的意见。
阶段义务
-/
def check_05d6aa0fa83f_40 : Clause := .duty "市、县级人民政府有关部门在批准涉及红军文物的旅游项目时" "" "征求同级文物行政主管部门的意见"
theorem rule_05d6aa0fa83f_40 (f : Key → Fact) :
    evaluate check_05d6aa0fa83f_40 f = .opposed ↔ Opposed check_05d6aa0fa83f_40 f :=
  opposed_iff _ _
example : probes check_05d6aa0fa83f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
