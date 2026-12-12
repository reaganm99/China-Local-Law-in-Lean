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

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第三十六条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_fcaf3647d60e_36 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_fcaf3647d60e_36 (f : Key → Fact) :
    evaluate check_fcaf3647d60e_36 f = .opposed ↔ Opposed check_fcaf3647d60e_36 f :=
  opposed_iff _ _
example : probes check_fcaf3647d60e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第六十条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定。
条件义务
-/
def check_fcaf3647d60e_60 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自地方性法规施行之日起一年内作出规定"
theorem rule_fcaf3647d60e_60 (f : Key → Fact) :
    evaluate check_fcaf3647d60e_60 f = .opposed ↔ Opposed check_fcaf3647d60e_60 f :=
  opposed_iff _ _
example : probes check_fcaf3647d60e_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第六十二条（节选）　制定和修改后的地方性法规实施满二年的，有关地方性法规实施机关应当向常务委员会报告地方性法规实施情况。
条件义务
-/
def check_fcaf3647d60e_62 : Clause := .duty "制定和修改后的地方性法规实施满二年的" "有关地方性法规实施机关" "向常务委员会报告地方性法规实施情况"
theorem rule_fcaf3647d60e_62 (f : Key → Fact) :
    evaluate check_fcaf3647d60e_62 f = .opposed ↔ Opposed check_fcaf3647d60e_62 f :=
  opposed_iff _ _
example : probes check_fcaf3647d60e_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第五条（节选）　搭设施工现场临时建筑物、临时围挡的，应当采用可重复使用的材料。
条件义务
-/
def check_7d02ce5c07da_5 : Clause := .duty "搭设施工现场临时建筑物、临时围挡的" "" "采用可重复使用的材料"
theorem rule_7d02ce5c07da_5 (f : Key → Fact) :
    evaluate check_7d02ce5c07da_5 f = .opposed ↔ Opposed check_7d02ce5c07da_5 f :=
  opposed_iff _ _
example : probes check_7d02ce5c07da_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第十五条（节选）　工程施工单位需要使用施工现场的建筑垃圾回填的，应当使用符合回填标准的建筑垃圾。
条件义务
-/
def check_7d02ce5c07da_15 : Clause := .duty "工程施工单位需要使用施工现场的建筑垃圾回填的" "" "使用符合回填标准的建筑垃圾"
theorem rule_7d02ce5c07da_15 (f : Key → Fact) :
    evaluate check_7d02ce5c07da_15 f = .opposed ↔ Opposed check_7d02ce5c07da_15 f :=
  opposed_iff _ _
example : probes check_7d02ce5c07da_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第十五条（节选）　按照设计施工规范不能入地或者现场不具备入地条件的，应当规范设置。
条件义务
-/
def check_0369012b6af4_15 : Clause := .duty "按照设计施工规范不能入地或者现场不具备入地条件的" "" "规范设置"
theorem rule_0369012b6af4_15 (f : Key → Fact) :
    evaluate check_0369012b6af4_15 f = .opposed ↔ Opposed check_0369012b6af4_15 f :=
  opposed_iff _ _
example : probes check_0369012b6af4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第十七条（节选）　出现污浊、损坏、脱落的，管理单位应当及时清洗、修复。
条件义务
-/
def check_0369012b6af4_17 : Clause := .duty "出现污浊、损坏、脱落的" "管理单位" "及时清洗、修复"
theorem rule_0369012b6af4_17 (f : Key → Fact) :
    evaluate check_0369012b6af4_17 f = .opposed ↔ Opposed check_0369012b6af4_17 f :=
  opposed_iff _ _
example : probes check_0369012b6af4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第七十条（节选）　因采取不正确的方法拖车造成机动车损坏的，应当依法承担补偿责任。
条件义务
-/
def check_0369012b6af4_70 : Clause := .duty "因采取不正确的方法拖车造成机动车损坏的" "" "依法承担补偿责任"
theorem rule_0369012b6af4_70 (f : Key → Fact) :
    evaluate check_0369012b6af4_70 f = .opposed ↔ Opposed check_0369012b6af4_70 f :=
  opposed_iff _ _
example : probes check_0369012b6af4_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第十三条（节选）　装饰装修人委托装饰装修企业对住宅进行装饰装修的，应当订立住宅装饰装修合同。
条件义务
-/
def check_b688ea95188a_13 : Clause := .duty "装饰装修人委托装饰装修企业对住宅进行装饰装修的" "" "订立住宅装饰装修合同"
theorem rule_b688ea95188a_13 (f : Key → Fact) :
    evaluate check_b688ea95188a_13 f = .opposed ↔ Opposed check_b688ea95188a_13 f :=
  opposed_iff _ _
example : probes check_b688ea95188a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第二十三条（节选）　未经检测或者检测不合格的，不得投入使用。
条件禁止
-/
def check_b688ea95188a_23 : Clause := .ban "未经检测或者检测不合格的" "" "投入使用"
theorem rule_b688ea95188a_23 (f : Key → Fact) :
    evaluate check_b688ea95188a_23 f = .opposed ↔ Opposed check_b688ea95188a_23 f :=
  opposed_iff _ _
example : probes check_b688ea95188a_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第十条（节选）　对不符合国土空间用途管制要求的，县级以上人民政府自然资源和城乡建设主管部门不得办理规划许可。
条件禁止
-/
def check_ba0116bd5c90_10 : Clause := .ban "对不符合国土空间用途管制要求的" "县级以上人民政府自然资源和城乡建设主管部门" "办理规划许可"
theorem rule_ba0116bd5c90_10 (f : Key → Fact) :
    evaluate check_ba0116bd5c90_10 f = .opposed ↔ Opposed check_ba0116bd5c90_10 f :=
  opposed_iff _ _
example : probes check_ba0116bd5c90_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第十四条（节选）　已经建成的，应当依法拆除。
条件义务
-/
def check_855748727ad2_14 : Clause := .duty "已经建成的" "" "依法拆除"
theorem rule_855748727ad2_14 (f : Key → Fact) :
    evaluate check_855748727ad2_14 f = .opposed ↔ Opposed check_855748727ad2_14 f :=
  opposed_iff _ _
example : probes check_855748727ad2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
