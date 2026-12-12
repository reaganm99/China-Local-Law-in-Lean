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

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第十一条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出立法建议项目草案及其说明。
阶段义务
-/
def check_0250b44c6cf1_11 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出立法建议项目草案及其说明"
theorem rule_0250b44c6cf1_11 (f : Key → Fact) :
    evaluate check_0250b44c6cf1_11 f = .opposed ↔ Opposed check_0250b44c6cf1_11 f :=
  opposed_iff _ _
example : probes check_0250b44c6cf1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_0250b44c6cf1_30 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_0250b44c6cf1_30 (f : Key → Fact) :
    evaluate check_0250b44c6cf1_30 f = .opposed ↔ Opposed check_0250b44c6cf1_30 f :=
  opposed_iff _ _
example : probes check_0250b44c6cf1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十七条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议。
阶段义务
-/
def check_0250b44c6cf1_37 : Clause := .duty "法制委员会审议地方性法规案时" "" "召开全体会议审议"
theorem rule_0250b44c6cf1_37 (f : Key → Fact) :
    evaluate check_0250b44c6cf1_37 f = .opposed ↔ Opposed check_0250b44c6cf1_37 f :=
  opposed_iff _ _
example : probes check_0250b44c6cf1_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十二条（节选）　嘎查村庄规划在报送审批前，应当经嘎查村庄村民会议或者嘎查村庄村民代表会议讨论同意。
阶段义务
-/
def check_4e29d5ce8ad7_12 : Clause := .duty "嘎查村庄规划在报送审批前" "" "经嘎查村庄村民会议或者嘎查村庄村民代表会议讨论同意"
theorem rule_4e29d5ce8ad7_12 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_12 f = .opposed ↔ Opposed check_4e29d5ce8ad7_12 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十六条（节选）　在编制控制性详细规划时，应当同步开展城市设计工作。
阶段义务
-/
def check_4e29d5ce8ad7_16 : Clause := .duty "在编制控制性详细规划时" "" "同步开展城市设计工作"
theorem rule_4e29d5ce8ad7_16 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_16 f = .opposed ↔ Opposed check_4e29d5ce8ad7_16 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第三十条（节选）　建设工程开工前以及基础工程或者隐蔽工程施工前，应当依法验线。
阶段义务
-/
def check_4e29d5ce8ad7_30 : Clause := .duty "建设工程开工前以及基础工程或者隐蔽工程施工前" "" "依法验线"
theorem rule_4e29d5ce8ad7_30 (f : Key → Fact) :
    evaluate check_4e29d5ce8ad7_30 f = .opposed ↔ Opposed check_4e29d5ce8ad7_30 f :=
  opposed_iff _ _
example : probes check_4e29d5ce8ad7_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十四条（节选）　附属绿化工程设计方案确需变更时，应当按原审批程序报批。
阶段义务
-/
def check_3b4c1bf9b062_14 : Clause := .duty "附属绿化工程设计方案确需变更时" "" "按原审批程序报批"
theorem rule_3b4c1bf9b062_14 (f : Key → Fact) :
    evaluate check_3b4c1bf9b062_14 f = .opposed ↔ Opposed check_3b4c1bf9b062_14 f :=
  opposed_iff _ _
example : probes check_3b4c1bf9b062_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十六条（节选）　建设单位在组织建设项目竣工验收时，应当书面告知城市园林绿化主管部门参加验收。
阶段义务
-/
def check_3b4c1bf9b062_16 : Clause := .duty "建设单位在组织建设项目竣工验收时" "" "书面告知城市园林绿化主管部门参加验收"
theorem rule_3b4c1bf9b062_16 (f : Key → Fact) :
    evaluate check_3b4c1bf9b062_16 f = .opposed ↔ Opposed check_3b4c1bf9b062_16 f :=
  opposed_iff _ _
example : probes check_3b4c1bf9b062_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二十三条（节选）　规划行政主管部门在核发建设工程规划许可证时，应当对规划图纸中标注的物业服务用房的位置和面积进行审核。
阶段义务
-/
def check_2220f4bfd8f0_23 : Clause := .duty "规划行政主管部门在核发建设工程规划许可证时" "" "对规划图纸中标注的物业服务用房的位置和面积进行审核"
theorem rule_2220f4bfd8f0_23 (f : Key → Fact) :
    evaluate check_2220f4bfd8f0_23 f = .opposed ↔ Opposed check_2220f4bfd8f0_23 f :=
  opposed_iff _ _
example : probes check_2220f4bfd8f0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第二十八条（节选）　新选聘的物业服务人承接物业时，业主委员会应当向物业服务人移交有关资料、物业服务用房和有关财物。
阶段义务
-/
def check_2220f4bfd8f0_28 : Clause := .duty "新选聘的物业服务人承接物业时" "业主委员会" "向物业服务人移交有关资料、物业服务用房和有关财物"
theorem rule_2220f4bfd8f0_28 (f : Key → Fact) :
    evaluate check_2220f4bfd8f0_28 f = .opposed ↔ Opposed check_2220f4bfd8f0_28 f :=
  opposed_iff _ _
example : probes check_2220f4bfd8f0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第八条（节选）　总体规划在市人民政府批准前，应当提请市人民代表大会常务委员会审议。
阶段义务
-/
def check_7453f5508b8e_8 : Clause := .duty "总体规划在市人民政府批准前" "" "提请市人民代表大会常务委员会审议"
theorem rule_7453f5508b8e_8 (f : Key → Fact) :
    evaluate check_7453f5508b8e_8 f = .opposed ↔ Opposed check_7453f5508b8e_8 f :=
  opposed_iff _ _
example : probes check_7453f5508b8e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
