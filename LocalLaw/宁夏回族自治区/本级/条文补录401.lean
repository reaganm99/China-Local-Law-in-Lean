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

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十八条（节选）　列席会议的人员因病或者其他特殊原因不能列席会议的，应当在会议召开前向自治区人民代表大会常务委员会请假。
条件义务
-/
def check_86c365e18969_18 : Clause := .duty "列席会议的人员因病或者其他特殊原因不能列席会议的" "" "在会议召开前向自治区人民代表大会常务委员会请假"
theorem rule_86c365e18969_18 (f : Key → Fact) :
    evaluate check_86c365e18969_18 f = .opposed ↔ Opposed check_86c365e18969_18 f :=
  opposed_iff _ _
example : probes check_86c365e18969_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十四条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复。
条件义务
-/
def check_86c365e18969_54 : Clause := .duty "质询案以口头答复的" "" "由受质询机关的负责人到会答复"
theorem rule_86c365e18969_54 (f : Key → Fact) :
    evaluate check_86c365e18969_54 f = .opposed ↔ Opposed check_86c365e18969_54 f :=
  opposed_iff _ _
example : probes check_86c365e18969_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十九条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_86c365e18969_59 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_86c365e18969_59 (f : Key → Fact) :
    evaluate check_86c365e18969_59 f = .opposed ↔ Opposed check_86c365e18969_59 f :=
  opposed_iff _ _
example : probes check_86c365e18969_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第二十一条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当采取有效措施进行治理。
条件义务
-/
def check_14ccc0c73646_21 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "采取有效措施进行治理"
theorem rule_14ccc0c73646_21 (f : Key → Fact) :
    evaluate check_14ccc0c73646_21 f = .opposed ↔ Opposed check_14ccc0c73646_21 f :=
  opposed_iff _ _
example : probes check_14ccc0c73646_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十四条（节选）　县级人民政府民政部门应当加强对乡镇人民政府、街道办事处的业务指导和监督，并对最低生活保障对象的家庭人口、收入、支出、财产等状况进行抽查。
并列义务
-/
def check_719fa6e5c2d3_14 : Clause := .both "县级人民政府民政部门" "加强对乡镇人民政府、街道办事处的业务指导和监督" "对最低生活保障对象的家庭人口、收入、支出、财产等状况进行抽查"
theorem rule_719fa6e5c2d3_14 (f : Key → Fact) :
    evaluate check_719fa6e5c2d3_14 f = .opposed ↔ Opposed check_719fa6e5c2d3_14 f :=
  opposed_iff _ _
example : probes check_719fa6e5c2d3_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十四条（节选）　需要转交其他部门和单位的，相关部门和单位应当及时接办。
条件义务
-/
def check_719fa6e5c2d3_64 : Clause := .duty "需要转交其他部门和单位的" "相关部门和单位" "及时接办"
theorem rule_719fa6e5c2d3_64 (f : Key → Fact) :
    evaluate check_719fa6e5c2d3_64 f = .opposed ↔ Opposed check_719fa6e5c2d3_64 f :=
  opposed_iff _ _
example : probes check_719fa6e5c2d3_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十七条（节选）　家庭人口、收入、支出、财产等状况发生变化的，申请社会救助或者获得社会救助的家庭、人员应当及时告知社会救助管理部门或者乡镇人民政府、街道办事处。
条件义务
-/
def check_719fa6e5c2d3_67 : Clause := .duty "家庭人口、收入、支出、财产等状况发生变化的" "申请社会救助或者获得社会救助的家庭、人员" "及时告知社会救助管理部门或者乡镇人民政府、街道办事处"
theorem rule_719fa6e5c2d3_67 (f : Key → Fact) :
    evaluate check_719fa6e5c2d3_67 f = .opposed ↔ Opposed check_719fa6e5c2d3_67 f :=
  opposed_iff _ _
example : probes check_719fa6e5c2d3_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十八条（节选）　决定调减、停止社会救助的，应当书面告知并说明理由。
条件义务
-/
def check_719fa6e5c2d3_68 : Clause := .duty "决定调减、停止社会救助的" "" "书面告知并说明理由"
theorem rule_719fa6e5c2d3_68 (f : Key → Fact) :
    evaluate check_719fa6e5c2d3_68 f = .opposed ↔ Opposed check_719fa6e5c2d3_68 f :=
  opposed_iff _ _
example : probes check_719fa6e5c2d3_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
