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

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十八条（节选）　未经依法批准，不得擅自开工建设。
批准或同意等前提
-/
def check_6327cbbf263b_18 : Clause := .ban "未经依法批准" "" "擅自开工建设"
theorem rule_6327cbbf263b_18 (f : Key → Fact) :
    evaluate check_6327cbbf263b_18 f = .opposed ↔ Opposed check_6327cbbf263b_18 f :=
  opposed_iff _ _
example : probes check_6327cbbf263b_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十七条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_0cdb35d78054_27 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_0cdb35d78054_27 (f : Key → Fact) :
    evaluate check_0cdb35d78054_27 f = .opposed ↔ Opposed check_0cdb35d78054_27 f :=
  opposed_iff _ _
example : probes check_0cdb35d78054_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第十条（节选）　住房和城乡建设部门在房屋竣工验收和房屋买卖合同备案时，应当核查物业专项维修资金交存凭证。
阶段义务
-/
def check_a526aa6d5d14_10 : Clause := .duty "住房和城乡建设部门在房屋竣工验收和房屋买卖合同备案时" "" "核查物业专项维修资金交存凭证"
theorem rule_a526aa6d5d14_10 (f : Key → Fact) :
    evaluate check_a526aa6d5d14_10 f = .opposed ↔ Opposed check_a526aa6d5d14_10 f :=
  opposed_iff _ _
example : probes check_a526aa6d5d14_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十一条（节选）　地下管线工程竣工后，建设单位应当按照规定向自然资源和规划部门申请规划核实。
阶段义务
-/
def check_3e4fb5724ef6_11 : Clause := .duty "地下管线工程竣工后" "建设单位" "按照规定向自然资源和规划部门申请规划核实"
theorem rule_3e4fb5724ef6_11 (f : Key → Fact) :
    evaluate check_3e4fb5724ef6_11 f = .opposed ↔ Opposed check_3e4fb5724ef6_11 f :=
  opposed_iff _ _
example : probes check_3e4fb5724ef6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十三条（节选）　地下管线建设工程开工前，建设单位应当依法向住房和城乡建设部门申请办理施工许可手续。
阶段义务
-/
def check_3e4fb5724ef6_13 : Clause := .duty "地下管线建设工程开工前" "建设单位" "依法向住房和城乡建设部门申请办理施工许可手续"
theorem rule_3e4fb5724ef6_13 (f : Key → Fact) :
    evaluate check_3e4fb5724ef6_13 f = .opposed ↔ Opposed check_3e4fb5724ef6_13 f :=
  opposed_iff _ _
example : probes check_3e4fb5724ef6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第十一条（节选）　配套建设、配置的居家养老服务用房经验收合格后，应当移交给所在地街道办事处、乡（镇）人民政府管理。
阶段义务
-/
def check_aa3aadd37932_11 : Clause := .duty "配套建设、配置的居家养老服务用房经验收合格后" "" "移交给所在地街道办事处、乡（镇）人民政府管理"
theorem rule_aa3aadd37932_11 (f : Key → Fact) :
    evaluate check_aa3aadd37932_11 f = .opposed ↔ Opposed check_aa3aadd37932_11 f :=
  opposed_iff _ _
example : probes check_aa3aadd37932_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
