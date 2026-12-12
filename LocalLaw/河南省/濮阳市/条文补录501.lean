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

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第十条（节选）　组织编制新建片区或者小区规划时，应当按照配建标准规划停车设施。
阶段义务
-/
def check_7ae6a03363fe_10 : Clause := .duty "组织编制新建片区或者小区规划时" "" "按照配建标准规划停车设施"
theorem rule_7ae6a03363fe_10 (f : Key → Fact) :
    evaluate check_7ae6a03363fe_10 f = .opposed ↔ Opposed check_7ae6a03363fe_10 f :=
  opposed_iff _ _
example : probes check_7ae6a03363fe_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十条（节选）　相关部门接到举报投诉后，应当及时处理。
阶段义务
-/
def check_409e03e541f8_10 : Clause := .duty "相关部门接到举报投诉后" "" "及时处理"
theorem rule_409e03e541f8_10 (f : Key → Fact) :
    evaluate check_409e03e541f8_10 f = .opposed ↔ Opposed check_409e03e541f8_10 f :=
  opposed_iff _ _
example : probes check_409e03e541f8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十条（节选）　立法计划确定前，应当征求省人民代表大会常务委员会法制工作委员会的意见。
阶段义务
-/
def check_8197d3d17f94_10 : Clause := .duty "立法计划确定前" "" "征求省人民代表大会常务委员会法制工作委员会的意见"
theorem rule_8197d3d17f94_10 (f : Key → Fact) :
    evaluate check_8197d3d17f94_10 f = .opposed ↔ Opposed check_8197d3d17f94_10 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十四条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_8197d3d17f94_44 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_8197d3d17f94_44 (f : Key → Fact) :
    evaluate check_8197d3d17f94_44 f = .opposed ↔ Opposed check_8197d3d17f94_44 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十一条（节选）　市人民代表大会常务委员会对地方性法规草案第一次审议后，市人民代表大会常务委员会法制工作委员会应当及时征询省人民代表大会常务委员会法制工作委员会对该地方性法规草案的意见。
阶段义务
-/
def check_8197d3d17f94_61 : Clause := .duty "市人民代表大会常务委员会对地方性法规草案第一次审议后" "市人民代表大会常务委员会法制工作委员会" "及时征询省人民代表大会常务委员会法制工作委员会对该地方性法规草案的意见"
theorem rule_8197d3d17f94_61 (f : Key → Fact) :
    evaluate check_8197d3d17f94_61 f = .opposed ↔ Opposed check_8197d3d17f94_61 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十二条（节选）　报请批准时，应当附上制定该地方性法规的说明、参阅资料及其他有关材料。
阶段义务
-/
def check_8197d3d17f94_62 : Clause := .duty "报请批准时" "" "附上制定该地方性法规的说明、参阅资料及其他有关材料"
theorem rule_8197d3d17f94_62 (f : Key → Fact) :
    evaluate check_8197d3d17f94_62 f = .opposed ↔ Opposed check_8197d3d17f94_62 f :=
  opposed_iff _ _
example : probes check_8197d3d17f94_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第十七条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水行政等有关部门。
阶段义务
-/
def check_076c07539ec0_17 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水行政等有关部门"
theorem rule_076c07539ec0_17 (f : Key → Fact) :
    evaluate check_076c07539ec0_17 f = .opposed ↔ Opposed check_076c07539ec0_17 f :=
  opposed_iff _ _
example : probes check_076c07539ec0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第八条（节选）　建设单位在编制住宅区建设项目设计方案时，应当在规划设计图纸中标注配套建设居家社区养老服务设施的具体位置和建设面积。
阶段义务
-/
def check_5d1db6630303_8 : Clause := .duty "建设单位在编制住宅区建设项目设计方案时" "" "在规划设计图纸中标注配套建设居家社区养老服务设施的具体位置和建设面积"
theorem rule_5d1db6630303_8 (f : Key → Fact) :
    evaluate check_5d1db6630303_8 f = .opposed ↔ Opposed check_5d1db6630303_8 f :=
  opposed_iff _ _
example : probes check_5d1db6630303_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第十二条（节选）　考古调查、勘探和发掘结束后，应当及时向市文物行政部门提供考古调查、勘探和发掘情况以及出土文物清单和保护意见。
阶段义务
-/
def check_282153c93621_12 : Clause := .duty "考古调查、勘探和发掘结束后" "" "及时向市文物行政部门提供考古调查、勘探和发掘情况以及出土文物清单和保护意见"
theorem rule_282153c93621_12 (f : Key → Fact) :
    evaluate check_282153c93621_12 f = .opposed ↔ Opposed check_282153c93621_12 f :=
  opposed_iff _ _
example : probes check_282153c93621_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
