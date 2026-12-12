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

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_76a43f957cc2_37 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_76a43f957cc2_37 (f : Key → Fact) :
    evaluate check_76a43f957cc2_37 f = .opposed ↔ Opposed check_76a43f957cc2_37 f :=
  opposed_iff _ _
example : probes check_76a43f957cc2_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第三十二条（节选）　志愿服务组织依照规定在公共场所开展志愿服务时，相关组织和个人应当提供便利。
阶段义务
-/
def check_de46115e1705_32 : Clause := .duty "志愿服务组织依照规定在公共场所开展志愿服务时" "相关组织和个人" "提供便利"
theorem rule_de46115e1705_32 (f : Key → Fact) :
    evaluate check_de46115e1705_32 f = .opposed ↔ Opposed check_de46115e1705_32 f :=
  opposed_iff _ _
example : probes check_de46115e1705_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第十七条（节选）　公安机关交通管理部门办理登记时，应当对申请人进行交通安全教育。
阶段义务
-/
def check_158a42322335_17 : Clause := .duty "公安机关交通管理部门办理登记时" "" "对申请人进行交通安全教育"
theorem rule_158a42322335_17 (f : Key → Fact) :
    evaluate check_158a42322335_17 f = .opposed ↔ Opposed check_158a42322335_17 f :=
  opposed_iff _ _
example : probes check_158a42322335_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三十条（节选）　长湖水位接近最低生态水位时，应当采取补水等措施。
阶段义务
-/
def check_da85bf6c716e_30 : Clause := .duty "长湖水位接近最低生态水位时" "" "采取补水等措施"
theorem rule_da85bf6c716e_30 (f : Key → Fact) :
    evaluate check_da85bf6c716e_30 f = .opposed ↔ Opposed check_da85bf6c716e_30 f :=
  opposed_iff _ _
example : probes check_da85bf6c716e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
