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

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十七条（节选）　有关专门委员会、常务委员会有关工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_b974e8d83f89_37 : Clause := .duty "有关专门委员会、常务委员会有关工作机构之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_b974e8d83f89_37 (f : Key → Fact) :
    evaluate check_b974e8d83f89_37 f = .opposed ↔ Opposed check_b974e8d83f89_37 f :=
  opposed_iff _ _
example : probes check_b974e8d83f89_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十三条（节选）　调整方案经人民政府批准后，应当报同级人民代表大会常务委员会备案。
阶段义务
-/
def check_27b322dc3cb1_13 : Clause := .duty "调整方案经人民政府批准后" "" "报同级人民代表大会常务委员会备案"
theorem rule_27b322dc3cb1_13 (f : Key → Fact) :
    evaluate check_27b322dc3cb1_13 f = .opposed ↔ Opposed check_27b322dc3cb1_13 f :=
  opposed_iff _ _
example : probes check_27b322dc3cb1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第十六条（节选）　乡镇人民政府、街道办事处、村民委员会、居民委员会在收到暴雨灾害预警信息后，应当根据实际情况利用有线广播、高音喇叭、鸣锣吹哨、社交网络、敲门入户等多种方式及时将暴雨灾害预警信息传达到户到人。
阶段义务
-/
def check_26d719a891ec_16 : Clause := .duty "乡镇人民政府、街道办事处、村民委员会、居民委员会在收到暴雨灾害预警信息后" "" "根据实际情况利用有线广播、高音喇叭、鸣锣吹哨、社交网络、敲门入户等多种方式及时将暴雨灾害预警信息传达到户到人"
theorem rule_26d719a891ec_16 (f : Key → Fact) :
    evaluate check_26d719a891ec_16 f = .opposed ↔ Opposed check_26d719a891ec_16 f :=
  opposed_iff _ _
example : probes check_26d719a891ec_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第二十七条（节选）　相关单位接到报告后，应当立即报告主管部门和防汛指挥机构。
阶段义务
-/
def check_26d719a891ec_27 : Clause := .duty "相关单位接到报告后" "" "立即报告主管部门和防汛指挥机构"
theorem rule_26d719a891ec_27 (f : Key → Fact) :
    evaluate check_26d719a891ec_27 f = .opposed ↔ Opposed check_26d719a891ec_27 f :=
  opposed_iff _ _
example : probes check_26d719a891ec_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第九条（节选）　编制市政道路、绿地、广场、河道水系、排水防涝等相关专项规划时，应当将雨水年径流总量控制率作为其刚性控制指标。
阶段义务
-/
def check_3b8c7ecd69cf_9 : Clause := .duty "编制市政道路、绿地、广场、河道水系、排水防涝等相关专项规划时" "" "将雨水年径流总量控制率作为其刚性控制指标"
theorem rule_3b8c7ecd69cf_9 (f : Key → Fact) :
    evaluate check_3b8c7ecd69cf_9 f = .opposed ↔ Opposed check_3b8c7ecd69cf_9 f :=
  opposed_iff _ _
example : probes check_3b8c7ecd69cf_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第二十一条（节选）　海绵城市设施竣工验收合格后，应当及时移交运行维护单位。
阶段义务
-/
def check_3b8c7ecd69cf_21 : Clause := .duty "海绵城市设施竣工验收合格后" "" "及时移交运行维护单位"
theorem rule_3b8c7ecd69cf_21 (f : Key → Fact) :
    evaluate check_3b8c7ecd69cf_21 f = .opposed ↔ Opposed check_3b8c7ecd69cf_21 f :=
  opposed_iff _ _
example : probes check_3b8c7ecd69cf_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二十条（节选）　生产建设单位在报送水土保持方案时，应当提供有关部门对专门存放地选址的意见。
阶段义务
-/
def check_02ca895d971c_20 : Clause := .duty "生产建设单位在报送水土保持方案时" "" "提供有关部门对专门存放地选址的意见"
theorem rule_02ca895d971c_20 (f : Key → Fact) :
    evaluate check_02ca895d971c_20 f = .opposed ↔ Opposed check_02ca895d971c_20 f :=
  opposed_iff _ _
example : probes check_02ca895d971c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
