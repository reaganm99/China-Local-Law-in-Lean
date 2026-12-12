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

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第十五条（节选）　编制传统村落保护发展规划时，编制单位应当通过召开论证会、座谈会等形式征求相关部门、专家和当地村（居）民的意见。
阶段义务
-/
def check_26db3c0682d0_15 : Clause := .duty "编制传统村落保护发展规划时" "编制单位" "通过召开论证会、座谈会等形式征求相关部门、专家和当地村（居）民的意见"
theorem rule_26db3c0682d0_15 (f : Key → Fact) :
    evaluate check_26db3c0682d0_15 f = .opposed ↔ Opposed check_26db3c0682d0_15 f :=
  opposed_iff _ _
example : probes check_26db3c0682d0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十八条（节选）　在企业转产、改制或者拍卖、置换资产等过程中，应当保护工业遗产的式样、结构等历史特征。
阶段义务
-/
def check_9134ee6f3886_38 : Clause := .duty "在企业转产、改制或者拍卖、置换资产等过程中" "" "保护工业遗产的式样、结构等历史特征"
theorem rule_9134ee6f3886_38 (f : Key → Fact) :
    evaluate check_9134ee6f3886_38 f = .opposed ↔ Opposed check_9134ee6f3886_38 f :=
  opposed_iff _ _
example : probes check_9134ee6f3886_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十六条（节选）　建设单位向市规划行政主管部门报送建设工程设计方案时，应当同时报送附属绿化工程设计方案。
阶段义务
-/
def check_ee089d6b8452_16 : Clause := .duty "建设单位向市规划行政主管部门报送建设工程设计方案时" "" "同时报送附属绿化工程设计方案"
theorem rule_ee089d6b8452_16 (f : Key → Fact) :
    evaluate check_ee089d6b8452_16 f = .opposed ↔ Opposed check_ee089d6b8452_16 f :=
  opposed_iff _ _
example : probes check_ee089d6b8452_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第十八条（节选）　市规划行政主管部门对建设工程进行规划条件核实时，市城市绿化行政主管部门应当对附属绿化工程是否符合规划条件提出意见。
阶段义务
-/
def check_ee089d6b8452_18 : Clause := .duty "市规划行政主管部门对建设工程进行规划条件核实时" "市城市绿化行政主管部门" "对附属绿化工程是否符合规划条件提出意见"
theorem rule_ee089d6b8452_18 (f : Key → Fact) :
    evaluate check_ee089d6b8452_18 f = .opposed ↔ Opposed check_ee089d6b8452_18 f :=
  opposed_iff _ _
example : probes check_ee089d6b8452_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十五条（节选）　充电基础设施建设竣工后，建设单位应当按照相关规定组织验收。
阶段义务
-/
def check_3d6189a46710_15 : Clause := .duty "充电基础设施建设竣工后" "建设单位" "按照相关规定组织验收"
theorem rule_3d6189a46710_15 (f : Key → Fact) :
    evaluate check_3d6189a46710_15 f = .opposed ↔ Opposed check_3d6189a46710_15 f :=
  opposed_iff _ _
example : probes check_3d6189a46710_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十九条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_625dff11d637_39 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_625dff11d637_39 (f : Key → Fact) :
    evaluate check_625dff11d637_39 f = .opposed ↔ Opposed check_625dff11d637_39 f :=
  opposed_iff _ _
example : probes check_625dff11d637_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
