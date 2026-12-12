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

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第九条（节选）　年度立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_ccda66aa0b63_9 : Clause := .duty "年度立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_ccda66aa0b63_9 (f : Key → Fact) :
    evaluate check_ccda66aa0b63_9 f = .opposed ↔ Opposed check_ccda66aa0b63_9 f :=
  opposed_iff _ _
example : probes check_ccda66aa0b63_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十条（节选）　提出立法建议项目时，应当同时送交项目建议书。
阶段义务
-/
def check_ccda66aa0b63_10 : Clause := .duty "提出立法建议项目时" "" "同时送交项目建议书"
theorem rule_ccda66aa0b63_10 (f : Key → Fact) :
    evaluate check_ccda66aa0b63_10 f = .opposed ↔ Opposed check_ccda66aa0b63_10 f :=
  opposed_iff _ _
example : probes check_ccda66aa0b63_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第三十八条（节选）　燃气设施损坏造成停气时，燃气经营者应当及时抢修并恢复供气。
阶段义务
-/
def check_a9765f70e928_38 : Clause := .duty "燃气设施损坏造成停气时" "燃气经营者" "及时抢修并恢复供气"
theorem rule_a9765f70e928_38 (f : Key → Fact) :
    evaluate check_a9765f70e928_38 f = .opposed ↔ Opposed check_a9765f70e928_38 f :=
  opposed_iff _ _
example : probes check_a9765f70e928_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第十条（节选）　物业管理区域划分或者变更后，县（区）住房和城乡建设主管部门应当在物业管理区域内公告。
阶段义务
-/
def check_e39cb1f0f207_10 : Clause := .duty "物业管理区域划分或者变更后" "县（区）住房和城乡建设主管部门" "在物业管理区域内公告"
theorem rule_e39cb1f0f207_10 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_10 f = .opposed ↔ Opposed check_e39cb1f0f207_10 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十六条（节选）　新建物业交付使用前，建设单位和前期物业服务人应当进行物业承接现场查验。
阶段义务
-/
def check_e39cb1f0f207_36 : Clause := .duty "新建物业交付使用前" "建设单位和前期物业服务人" "进行物业承接现场查验"
theorem rule_e39cb1f0f207_36 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_36 f = .opposed ↔ Opposed check_e39cb1f0f207_36 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十一条（节选）　未经业主大会同意，物业服务人不得改变物业管理用房的用途。
批准或同意等前提
-/
def check_e39cb1f0f207_41 : Clause := .ban "未经业主大会同意" "物业服务人" "改变物业管理用房的用途"
theorem rule_e39cb1f0f207_41 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_41 f = .opposed ↔ Opposed check_e39cb1f0f207_41 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第四十六条（节选）　物业服务人承接物业时，应当与业主委员会办理物业验收手续。
阶段义务
-/
def check_e39cb1f0f207_46 : Clause := .duty "物业服务人承接物业时" "" "与业主委员会办理物业验收手续"
theorem rule_e39cb1f0f207_46 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_46 f = .opposed ↔ Opposed check_e39cb1f0f207_46 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十四条（节选）　有关主管部门在接到物业服务人的报告后，应当依法对违法行为予以制止或者处理。
阶段义务
-/
def check_e39cb1f0f207_64 : Clause := .duty "有关主管部门在接到物业服务人的报告后" "" "依法对违法行为予以制止或者处理"
theorem rule_e39cb1f0f207_64 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_64 f = .opposed ↔ Opposed check_e39cb1f0f207_64 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十三条（节选）　县（区）住房和城乡建设主管部门收到申请后，应当立即赴现场查勘。
阶段义务
-/
def check_e39cb1f0f207_73 : Clause := .duty "县（区）住房和城乡建设主管部门收到申请后" "" "立即赴现场查勘"
theorem rule_e39cb1f0f207_73 (f : Key → Fact) :
    evaluate check_e39cb1f0f207_73 f = .opposed ↔ Opposed check_e39cb1f0f207_73 f :=
  opposed_iff _ _
example : probes check_e39cb1f0f207_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
