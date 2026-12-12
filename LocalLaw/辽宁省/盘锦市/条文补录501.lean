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

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第十一条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_7431e7d7edf4_11 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_7431e7d7edf4_11 (f : Key → Fact) :
    evaluate check_7431e7d7edf4_11 f = .opposed ↔ Opposed check_7431e7d7edf4_11 f :=
  opposed_iff _ _
example : probes check_7431e7d7edf4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第四十五条（节选）　未经批准，任何单位和个人不得擅自在村庄、集镇规划区内的街道、广场、市场和车站等场所修建建（构）筑物和其他设施。
批准或同意等前提
-/
def check_7431e7d7edf4_45 : Clause := .ban "未经批准" "任何单位和个人" "擅自在村庄、集镇规划区内的街道、广场、市场和车站等场所修建建（构）筑物和其他设施"
theorem rule_7431e7d7edf4_45 (f : Key → Fact) :
    evaluate check_7431e7d7edf4_45 f = .opposed ↔ Opposed check_7431e7d7edf4_45 f :=
  opposed_iff _ _
example : probes check_7431e7d7edf4_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十条（节选）　使用国有资金或者国家融资资金的城镇绿化工程开工前，建设单位应当向住房和城乡建设行政主管部门办理绿化工程质量监督手续。
阶段义务
-/
def check_31bcd5be220a_10 : Clause := .duty "使用国有资金或者国家融资资金的城镇绿化工程开工前" "建设单位" "向住房和城乡建设行政主管部门办理绿化工程质量监督手续"
theorem rule_31bcd5be220a_10 (f : Key → Fact) :
    evaluate check_31bcd5be220a_10 f = .opposed ↔ Opposed check_31bcd5be220a_10 f :=
  opposed_iff _ _
example : probes check_31bcd5be220a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十八条（节选）　市、县（区）生态环境主管部门和其他有关监督管理部门接到举报后，应当按照规定进行登记、核实并处理。
阶段义务
-/
def check_cd7a6bbd4b11_18 : Clause := .duty "市、县（区）生态环境主管部门和其他有关监督管理部门接到举报后" "" "按照规定进行登记、核实并处理"
theorem rule_cd7a6bbd4b11_18 (f : Key → Fact) :
    evaluate check_cd7a6bbd4b11_18 f = .opposed ↔ Opposed check_cd7a6bbd4b11_18 f :=
  opposed_iff _ _
example : probes check_cd7a6bbd4b11_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十二条（节选）　建筑材料、建筑构配件和设备进场时，供应单位应当依法提供真实、有效的质量证明文件。
阶段义务
-/
def check_8dc7d9afe504_12 : Clause := .duty "建筑材料、建筑构配件和设备进场时" "供应单位" "依法提供真实、有效的质量证明文件"
theorem rule_8dc7d9afe504_12 (f : Key → Fact) :
    evaluate check_8dc7d9afe504_12 f = .opposed ↔ Opposed check_8dc7d9afe504_12 f :=
  opposed_iff _ _
example : probes check_8dc7d9afe504_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第二十条（节选）　施工单位在向建设单位提交工程竣工报告时，应当向建设单位出具质量保修书。
阶段义务
-/
def check_8dc7d9afe504_20 : Clause := .duty "施工单位在向建设单位提交工程竣工报告时" "" "向建设单位出具质量保修书"
theorem rule_8dc7d9afe504_20 (f : Key → Fact) :
    evaluate check_8dc7d9afe504_20 f = .opposed ↔ Opposed check_8dc7d9afe504_20 f :=
  opposed_iff _ _
example : probes check_8dc7d9afe504_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第二十二条（节选）　向新选聘的物业服务企业办理交接手续时，应当在业主委员会的监督确认下进行。
阶段义务
-/
def check_7ec2117abf3f_22 : Clause := .duty "向新选聘的物业服务企业办理交接手续时" "" "在业主委员会的监督确认下进行"
theorem rule_7ec2117abf3f_22 (f : Key → Fact) :
    evaluate check_7ec2117abf3f_22 f = .opposed ↔ Opposed check_7ec2117abf3f_22 f :=
  opposed_iff _ _
example : probes check_7ec2117abf3f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第八条（节选）　管理责任人确定后，应当书面告知管理责任人。
阶段义务
-/
def check_89320eefb500_8 : Clause := .duty "管理责任人确定后" "" "书面告知管理责任人"
theorem rule_89320eefb500_8 (f : Key → Fact) :
    evaluate check_89320eefb500_8 f = .opposed ↔ Opposed check_89320eefb500_8 f :=
  opposed_iff _ _
example : probes check_89320eefb500_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
