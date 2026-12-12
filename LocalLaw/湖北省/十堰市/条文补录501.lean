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

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_e85621a53e60_31 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_e85621a53e60_31 (f : Key → Fact) :
    evaluate check_e85621a53e60_31 f = .opposed ↔ Opposed check_e85621a53e60_31 f :=
  opposed_iff _ _
example : probes check_e85621a53e60_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第十一条（节选）　建设单位组织竣工验收时，应当通知专业经营单位参加。
阶段义务
-/
def check_2c1429b4073b_11 : Clause := .duty "建设单位组织竣工验收时" "" "通知专业经营单位参加"
theorem rule_2c1429b4073b_11 (f : Key → Fact) :
    evaluate check_2c1429b4073b_11 f = .opposed ↔ Opposed check_2c1429b4073b_11 f :=
  opposed_iff _ _
example : probes check_2c1429b4073b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五十一条（节选）　应急维修工程竣工验收后，业主委员会应当将工程结算和应急备用金使用情况在物业区域内显著位置公示。
阶段义务
-/
def check_2c1429b4073b_51 : Clause := .duty "应急维修工程竣工验收后" "业主委员会" "将工程结算和应急备用金使用情况在物业区域内显著位置公示"
theorem rule_2c1429b4073b_51 (f : Key → Fact) :
    evaluate check_2c1429b4073b_51 f = .opposed ↔ Opposed check_2c1429b4073b_51 f :=
  opposed_iff _ _
example : probes check_2c1429b4073b_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第三十一条（节选）　建设工程或者拆除工程施工前，扬尘污染防治监督管理部门应当检查施工单位扬尘污染防治方案制定和设备设施配备情况。
阶段义务
-/
def check_9ac9a2dbc9d8_31 : Clause := .duty "建设工程或者拆除工程施工前" "扬尘污染防治监督管理部门" "检查施工单位扬尘污染防治方案制定和设备设施配备情况"
theorem rule_9ac9a2dbc9d8_31 (f : Key → Fact) :
    evaluate check_9ac9a2dbc9d8_31 f = .opposed ↔ Opposed check_9ac9a2dbc9d8_31 f :=
  opposed_iff _ _
example : probes check_9ac9a2dbc9d8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十一条（节选）　未经法定程序批准，不得在港口、机场、国防工程设施圈定地区内和国家划定的自然保护区、重要风景区、国家重点保护的不能移动的历史文物和名胜古迹所在地开采矿产资源。
批准或同意等前提
-/
def check_c55f873407d4_21 : Clause := .ban "未经法定程序批准" "" "在港口、机场、国防工程设施圈定地区内和国家划定的自然保护区、重要风景区、国家重点保护的不能移动的历史文物和名胜古迹所在地开采矿产资源"
theorem rule_c55f873407d4_21 (f : Key → Fact) :
    evaluate check_c55f873407d4_21 f = .opposed ↔ Opposed check_c55f873407d4_21 f :=
  opposed_iff _ _
example : probes check_c55f873407d4_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
