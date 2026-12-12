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

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第二十八条（节选）　常务委员会组成人员之间、专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_ed2baa808c77_28 : Clause := .duty "常务委员会组成人员之间、专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_ed2baa808c77_28 (f : Key → Fact) :
    evaluate check_ed2baa808c77_28 f = .opposed ↔ Opposed check_ed2baa808c77_28 f :=
  opposed_iff _ _
example : probes check_ed2baa808c77_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二十条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_28ac0bec9152_20 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_28ac0bec9152_20 (f : Key → Fact) :
    evaluate check_28ac0bec9152_20 f = .opposed ↔ Opposed check_28ac0bec9152_20 f :=
  opposed_iff _ _
example : probes check_28ac0bec9152_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十一条（节选）　在发生危及工业遗产安全的突发事件、自然灾害等情况时，市、县（市、区）人民政府及其相关部门和工业遗产保护责任人应当采取相应保护措施。
阶段义务
-/
def check_3914d4ff0e53_21 : Clause := .duty "在发生危及工业遗产安全的突发事件、自然灾害等情况时" "市、县（市、区）人民政府及其相关部门和工业遗产保护责任人" "采取相应保护措施"
theorem rule_3914d4ff0e53_21 (f : Key → Fact) :
    evaluate check_3914d4ff0e53_21 f = .opposed ↔ Opposed check_3914d4ff0e53_21 f :=
  opposed_iff _ _
example : probes check_3914d4ff0e53_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十二条（节选）　划定不可移动物质工业遗产保护范围和建设控制地带前，市、县（市、区）人民政府文物行政主管部门应当征求保护责任人和利害关系人的意见。
阶段义务
-/
def check_3914d4ff0e53_22 : Clause := .duty "划定不可移动物质工业遗产保护范围和建设控制地带前" "市、县（市、区）人民政府文物行政主管部门" "征求保护责任人和利害关系人的意见"
theorem rule_3914d4ff0e53_22 (f : Key → Fact) :
    evaluate check_3914d4ff0e53_22 f = .opposed ↔ Opposed check_3914d4ff0e53_22 f :=
  opposed_iff _ _
example : probes check_3914d4ff0e53_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第五条（节选）　编制或者修改道路、绿地、水系、排水防涝、污水处理等专项规划时，应当与海绵城市专项规划相衔接。
阶段义务
-/
def check_7d8ce92a3769_5 : Clause := .duty "编制或者修改道路、绿地、水系、排水防涝、污水处理等专项规划时" "" "与海绵城市专项规划相衔接"
theorem rule_7d8ce92a3769_5 (f : Key → Fact) :
    evaluate check_7d8ce92a3769_5 f = .opposed ↔ Opposed check_7d8ce92a3769_5 f :=
  opposed_iff _ _
example : probes check_7d8ce92a3769_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十条（节选）　建设单位组织咨询、设计单位编制建设项目建议书、规划方案、可行性研究报告、初步设计和施工图设计文件时，应当落实源头减排以及雨水、污水分流要求等海绵城市建设内容和指标要求。
阶段义务
-/
def check_7d8ce92a3769_10 : Clause := .duty "建设单位组织咨询、设计单位编制建设项目建议书、规划方案、可行性研究报告、初步设计和施工图设计文件时" "" "落实源头减排以及雨水、污水分流要求等海绵城市建设内容和指标要求"
theorem rule_7d8ce92a3769_10 (f : Key → Fact) :
    evaluate check_7d8ce92a3769_10 f = .opposed ↔ Opposed check_7d8ce92a3769_10 f :=
  opposed_iff _ _
example : probes check_7d8ce92a3769_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
原文节选
第十九条（节选）　烟花爆竹生产企业的涉药生产环节采用新工艺、使用新设备前，应当组织具有相应能力的机构、专家进行安全性能、安全技术要求论证。
阶段义务
-/
def check_41bd9f400a26_19 : Clause := .duty "烟花爆竹生产企业的涉药生产环节采用新工艺、使用新设备前" "" "组织具有相应能力的机构、专家进行安全性能、安全技术要求论证"
theorem rule_41bd9f400a26_19 (f : Key → Fact) :
    evaluate check_41bd9f400a26_19 f = .opposed ↔ Opposed check_41bd9f400a26_19 f :=
  opposed_iff _ _
example : probes check_41bd9f400a26_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
