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

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十条（节选）　市、县（市、区）人民政府自然资源主管部门在审核修建性详细规划或者建设工程设计方案时，应当对城市居住区配套设施的名称、建设规模等内容是否符合规划条件进行审查。
阶段义务
-/
def check_dc5044daa8a9_10 : Clause := .duty "市、县（市、区）人民政府自然资源主管部门在审核修建性详细规划或者建设工程设计方案时" "" "对城市居住区配套设施的名称、建设规模等内容是否符合规划条件进行审查"
theorem rule_dc5044daa8a9_10 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_10 f = .opposed ↔ Opposed check_dc5044daa8a9_10 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十条（节选）　市、县（市、区）人民政府自然资源主管部门在建设工程规划核实时，应当核实建设单位是否按照规划条件进行配套设施建设。
阶段义务
-/
def check_dc5044daa8a9_20 : Clause := .duty "市、县（市、区）人民政府自然资源主管部门在建设工程规划核实时" "" "核实建设单位是否按照规划条件进行配套设施建设"
theorem rule_dc5044daa8a9_20 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_20 f = .opposed ↔ Opposed check_dc5044daa8a9_20 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第二十一条（节选）　建设单位在组织建设工程竣工验收时，应当对规划条件中的城市居住区配套设施进行验收。
阶段义务
-/
def check_dc5044daa8a9_21 : Clause := .duty "建设单位在组织建设工程竣工验收时" "" "对规划条件中的城市居住区配套设施进行验收"
theorem rule_dc5044daa8a9_21 (f : Key → Fact) :
    evaluate check_dc5044daa8a9_21 f = .opposed ↔ Opposed check_dc5044daa8a9_21 f :=
  opposed_iff _ _
example : probes check_dc5044daa8a9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第十三条（节选）　未经原审批机关批准，不得变更设计方案。
批准或同意等前提
-/
def check_f39c8fc309c3_13 : Clause := .ban "未经原审批机关批准" "" "变更设计方案"
theorem rule_f39c8fc309c3_13 (f : Key → Fact) :
    evaluate check_f39c8fc309c3_13 f = .opposed ↔ Opposed check_f39c8fc309c3_13 f :=
  opposed_iff _ _
example : probes check_f39c8fc309c3_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第十四条（节选）　居住区、商住楼等建设项目的附属绿化工程竣工验收合格后，建设单位应当在建设项目的显著位置公示绿地竣工平面图。
阶段义务
-/
def check_f39c8fc309c3_14 : Clause := .duty "居住区、商住楼等建设项目的附属绿化工程竣工验收合格后" "建设单位" "在建设项目的显著位置公示绿地竣工平面图"
theorem rule_f39c8fc309c3_14 (f : Key → Fact) :
    evaluate check_f39c8fc309c3_14 f = .opposed ↔ Opposed check_f39c8fc309c3_14 f :=
  opposed_iff _ _
example : probes check_f39c8fc309c3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第九条（节选）　有关单位在城市道路交通安全设施设计时，应当征求公安机关交通管理部门意见。
阶段义务
-/
def check_b8255bb92e67_9 : Clause := .duty "有关单位在城市道路交通安全设施设计时" "" "征求公安机关交通管理部门意见"
theorem rule_b8255bb92e67_9 (f : Key → Fact) :
    evaluate check_b8255bb92e67_9 f = .opposed ↔ Opposed check_b8255bb92e67_9 f :=
  opposed_iff _ _
example : probes check_b8255bb92e67_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十六条（节选）　项目建设过程中，建设单位应当接受水行政主管部门的监督。
阶段义务
-/
def check_100dfc0d8cc8_16 : Clause := .duty "项目建设过程中" "建设单位" "接受水行政主管部门的监督"
theorem rule_100dfc0d8cc8_16 (f : Key → Fact) :
    evaluate check_100dfc0d8cc8_16 f = .opposed ↔ Opposed check_100dfc0d8cc8_16 f :=
  opposed_iff _ _
example : probes check_100dfc0d8cc8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十八条（节选）　因防汛抗旱或者抢险避险救灾需要对水利工程蓄水、排水时，水利工程管理单位、经营管理者应当服从县级以上人民政府（管委会）防汛抗旱指挥机构或者应急救援指挥机构的调度指挥。
阶段义务
-/
def check_100dfc0d8cc8_18 : Clause := .duty "因防汛抗旱或者抢险避险救灾需要对水利工程蓄水、排水时" "水利工程管理单位、经营管理者" "服从县级以上人民政府（管委会）防汛抗旱指挥机构或者应急救援指挥机构的调度指挥"
theorem rule_100dfc0d8cc8_18 (f : Key → Fact) :
    evaluate check_100dfc0d8cc8_18 f = .opposed ↔ Opposed check_100dfc0d8cc8_18 f :=
  opposed_iff _ _
example : probes check_100dfc0d8cc8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三十五条（节选）　专门委员会之间或者专门委员会与市人民代表大会常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时，应当向市人民代表大会常务委员会主任会议报告。
阶段义务
-/
def check_ea03e2b1a720_35 : Clause := .duty "专门委员会之间或者专门委员会与市人民代表大会常务委员会工作机构之间对地方性法规草案的重要问题意见不一致时" "" "向市人民代表大会常务委员会主任会议报告"
theorem rule_ea03e2b1a720_35 (f : Key → Fact) :
    evaluate check_ea03e2b1a720_35 f = .opposed ↔ Opposed check_ea03e2b1a720_35 f :=
  opposed_iff _ _
example : probes check_ea03e2b1a720_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第四十五条（节选）　地方性法规公布后，应当及时在《九江市人民代表大会常务委员会公报》《九江日报》、九江人大信息网等媒体上刊登。
阶段义务
-/
def check_ea03e2b1a720_45 : Clause := .duty "地方性法规公布后" "" "及时在《九江市人民代表大会常务委员会公报》《九江日报》、九江人大信息网等媒体上刊登"
theorem rule_ea03e2b1a720_45 (f : Key → Fact) :
    evaluate check_ea03e2b1a720_45 f = .opposed ↔ Opposed check_ea03e2b1a720_45 f :=
  opposed_iff _ _
example : probes check_ea03e2b1a720_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
