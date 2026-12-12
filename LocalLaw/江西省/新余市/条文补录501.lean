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

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第六条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_62e80ebdc2cd_6 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_62e80ebdc2cd_6 (f : Key → Fact) :
    evaluate check_62e80ebdc2cd_6 f = .opposed ↔ Opposed check_62e80ebdc2cd_6 f :=
  opposed_iff _ _
example : probes check_62e80ebdc2cd_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第十七条（节选）　县级人民政府自然资源主管部门或者乡（镇）人民政府核发乡村建设规划许可证时，应当在主文及其附图、附件上明确建房户、建房位置、用地面积、建筑面积、建筑高度、四至范围、建筑朝向、建筑风格和色彩等要求。
阶段义务
-/
def check_62e80ebdc2cd_17 : Clause := .duty "县级人民政府自然资源主管部门或者乡（镇）人民政府核发乡村建设规划许可证时" "" "在主文及其附图、附件上明确建房户、建房位置、用地面积、建筑面积、建筑高度、四至范围、建筑朝向、建筑风格和色彩等要求"
theorem rule_62e80ebdc2cd_17 (f : Key → Fact) :
    evaluate check_62e80ebdc2cd_17 f = .opposed ↔ Opposed check_62e80ebdc2cd_17 f :=
  opposed_iff _ _
example : probes check_62e80ebdc2cd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二十条（节选）　农村村民住房建设完工后，乡（镇）人民政府应当组织竣工核实。
阶段义务
-/
def check_62e80ebdc2cd_20 : Clause := .duty "农村村民住房建设完工后" "乡（镇）人民政府" "组织竣工核实"
theorem rule_62e80ebdc2cd_20 (f : Key → Fact) :
    evaluate check_62e80ebdc2cd_20 f = .opposed ↔ Opposed check_62e80ebdc2cd_20 f :=
  opposed_iff _ _
example : probes check_62e80ebdc2cd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第八条（节选）　编制立法规划项目库和拟订年度立法计划前，应当向社会公开征集立法项目的建议。
阶段义务
-/
def check_f74f5f7998ea_8 : Clause := .duty "编制立法规划项目库和拟订年度立法计划前" "" "向社会公开征集立法项目的建议"
theorem rule_f74f5f7998ea_8 (f : Key → Fact) :
    evaluate check_f74f5f7998ea_8 f = .opposed ↔ Opposed check_f74f5f7998ea_8 f :=
  opposed_iff _ _
example : probes check_f74f5f7998ea_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第九条（节选）　有关机关或部门提出立法项目建议时，应当报送法规项目建议稿。
阶段义务
-/
def check_f74f5f7998ea_9 : Clause := .duty "有关机关或部门提出立法项目建议时" "" "报送法规项目建议稿"
theorem rule_f74f5f7998ea_9 (f : Key → Fact) :
    evaluate check_f74f5f7998ea_9 f = .opposed ↔ Opposed check_f74f5f7998ea_9 f :=
  opposed_iff _ _
example : probes check_f74f5f7998ea_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第三十七条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_f74f5f7998ea_37 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_f74f5f7998ea_37 (f : Key → Fact) :
    evaluate check_f74f5f7998ea_37 f = .opposed ↔ Opposed check_f74f5f7998ea_37 f :=
  opposed_iff _ _
example : probes check_f74f5f7998ea_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
