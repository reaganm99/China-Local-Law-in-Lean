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

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第四十五条（节选）　机动车维修经营者应当实行维修档案电子化管理，并按照规定如实填报、及时上传承修机动车的维修电子数据记录至国家有关汽车维修电子健康档案系统。
并列义务
-/
def check_0ee86020247a_45 : Clause := .both "机动车维修经营者" "实行维修档案电子化管理" "按照规定如实填报、及时上传承修机动车的维修电子数据记录至国家有关汽车维修电子健康档案系统"
theorem rule_0ee86020247a_45 (f : Key → Fact) :
    evaluate check_0ee86020247a_45 f = .opposed ↔ Opposed check_0ee86020247a_45 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第五十五条（节选）　承租人应当具备驾驶租赁车辆相应的资格，并出示相关证件。
并列义务
-/
def check_0ee86020247a_55 : Clause := .both "承租人" "具备驾驶租赁车辆相应的资格" "出示相关证件"
theorem rule_0ee86020247a_55 (f : Key → Fact) :
    evaluate check_0ee86020247a_55 f = .opposed ↔ Opposed check_0ee86020247a_55 f :=
  opposed_iff _ _
example : probes check_0ee86020247a_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十三条（节选）　城市建成区已有的邮政设施不能满足邮政普遍服务要求的，应当扩建或者重建。
条件义务
-/
def check_0d2d1d5d9e34_13 : Clause := .duty "城市建成区已有的邮政设施不能满足邮政普遍服务要求的" "" "扩建或者重建"
theorem rule_0d2d1d5d9e34_13 (f : Key → Fact) :
    evaluate check_0d2d1d5d9e34_13 f = .opposed ↔ Opposed check_0d2d1d5d9e34_13 f :=
  opposed_iff _ _
example : probes check_0d2d1d5d9e34_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十七条（节选）　邮筒（箱）、邮政报刊亭确需迁移的，应当迁至方便群众用邮的地方。
条件义务
-/
def check_0d2d1d5d9e34_17 : Clause := .duty "邮筒（箱）、邮政报刊亭确需迁移的" "" "迁至方便群众用邮的地方"
theorem rule_0d2d1d5d9e34_17 (f : Key → Fact) :
    evaluate check_0d2d1d5d9e34_17 f = .opposed ↔ Opposed check_0d2d1d5d9e34_17 f :=
  opposed_iff _ _
example : probes check_0d2d1d5d9e34_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十八条（节选）　属于增加举借政府债务的，应当说明政府债务限额及余额变动情况、债务偿还计划、风险防控措施等。
条件义务
-/
def check_fff913ea8e78_28 : Clause := .duty "属于增加举借政府债务的" "" "说明政府债务限额及余额变动情况、债务偿还计划、风险防控措施等"
theorem rule_fff913ea8e78_28 (f : Key → Fact) :
    evaluate check_fff913ea8e78_28 f = .opposed ↔ Opposed check_fff913ea8e78_28 f :=
  opposed_iff _ _
example : probes check_fff913ea8e78_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
