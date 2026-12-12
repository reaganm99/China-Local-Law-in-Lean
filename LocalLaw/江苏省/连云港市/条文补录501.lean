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

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第三十条（节选）　有关机关和单位接到报告后，应当及时处置。
阶段义务
-/
def check_16c8fa65eeb1_30 : Clause := .duty "有关机关和单位接到报告后" "" "及时处置"
theorem rule_16c8fa65eeb1_30 (f : Key → Fact) :
    evaluate check_16c8fa65eeb1_30 f = .opposed ↔ Opposed check_16c8fa65eeb1_30 f :=
  opposed_iff _ _
example : probes check_16c8fa65eeb1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十六条（节选）　养老服务设施竣工后，建设单位应当依法组织竣工验收。
阶段义务
-/
def check_fa42ff21b7f9_16 : Clause := .duty "养老服务设施竣工后" "建设单位" "依法组织竣工验收"
theorem rule_fa42ff21b7f9_16 (f : Key → Fact) :
    evaluate check_fa42ff21b7f9_16 f = .opposed ↔ Opposed check_fa42ff21b7f9_16 f :=
  opposed_iff _ _
example : probes check_fa42ff21b7f9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十四条（节选）　法制工作委员会和有关专门委员会、常务委员会工作机构在法规案提请审议前，应当提前介入起草、论证、听证等工作。
阶段义务
-/
def check_f3d48d5c2350_24 : Clause := .duty "法制工作委员会和有关专门委员会、常务委员会工作机构在法规案提请审议前" "" "提前介入起草、论证、听证等工作"
theorem rule_f3d48d5c2350_24 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_24 f = .opposed ↔ Opposed check_f3d48d5c2350_24 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第四十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_f3d48d5c2350_42 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_f3d48d5c2350_42 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_42 f = .opposed ↔ Opposed check_f3d48d5c2350_42 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第六十六条（节选）　作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见。
阶段义务
-/
def check_f3d48d5c2350_66 : Clause := .duty "作出解释前" "" "征求省人民代表大会常务委员会法制工作委员会的意见"
theorem rule_f3d48d5c2350_66 (f : Key → Fact) :
    evaluate check_f3d48d5c2350_66 f = .opposed ↔ Opposed check_f3d48d5c2350_66 f :=
  opposed_iff _ _
example : probes check_f3d48d5c2350_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十条（节选）　海岛保护专项规划、县域海岛保护规划、无居民海岛保护和利用规划报批前，应当征求有关专家和公众的意见。
阶段义务
-/
def check_6cff3ba4926c_10 : Clause := .duty "海岛保护专项规划、县域海岛保护规划、无居民海岛保护和利用规划报批前" "" "征求有关专家和公众的意见"
theorem rule_6cff3ba4926c_10 (f : Key → Fact) :
    evaluate check_6cff3ba4926c_10 f = .opposed ↔ Opposed check_6cff3ba4926c_10 f :=
  opposed_iff _ _
example : probes check_6cff3ba4926c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十六条（节选）　未经批准，不得在连岛、羊山岛及其周边海域新建围填海工程。
批准或同意等前提
-/
def check_6cff3ba4926c_16 : Clause := .ban "未经批准" "" "在连岛、羊山岛及其周边海域新建围填海工程"
theorem rule_6cff3ba4926c_16 (f : Key → Fact) :
    evaluate check_6cff3ba4926c_16 f = .opposed ↔ Opposed check_6cff3ba4926c_16 f :=
  opposed_iff _ _
example : probes check_6cff3ba4926c_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十一条（节选）　未经批准，任何单位和个人不得进入该水域从事养殖和采捕。
批准或同意等前提
-/
def check_6cff3ba4926c_21 : Clause := .ban "未经批准" "任何单位和个人" "进入该水域从事养殖和采捕"
theorem rule_6cff3ba4926c_21 (f : Key → Fact) :
    evaluate check_6cff3ba4926c_21 f = .opposed ↔ Opposed check_6cff3ba4926c_21 f :=
  opposed_iff _ _
example : probes check_6cff3ba4926c_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第二十五条（节选）　国土资源、水利、海洋与渔业等部门在办理相关手续时，应当根据滨海湿地保护级别征求相应林业主管部门意见。
阶段义务
-/
def check_d34e704fd617_25 : Clause := .duty "国土资源、水利、海洋与渔业等部门在办理相关手续时" "" "根据滨海湿地保护级别征求相应林业主管部门意见"
theorem rule_d34e704fd617_25 (f : Key → Fact) :
    evaluate check_d34e704fd617_25 f = .opposed ↔ Opposed check_d34e704fd617_25 f :=
  opposed_iff _ _
example : probes check_d34e704fd617_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第二十六条（节选）　环境保护、海洋与渔业等主管部门在办理涉及市级重要滨海湿地的建设项目环境影响评价审批手续前，应当征求市级林业主管部门的意见。
阶段义务
-/
def check_d34e704fd617_26 : Clause := .duty "环境保护、海洋与渔业等主管部门在办理涉及市级重要滨海湿地的建设项目环境影响评价审批手续前" "" "征求市级林业主管部门的意见"
theorem rule_d34e704fd617_26 (f : Key → Fact) :
    evaluate check_d34e704fd617_26 f = .opposed ↔ Opposed check_d34e704fd617_26 f :=
  opposed_iff _ _
example : probes check_d34e704fd617_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
