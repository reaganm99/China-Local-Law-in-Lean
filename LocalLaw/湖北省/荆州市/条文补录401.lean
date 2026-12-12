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

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十四条（节选）　新建、改建、扩建公共建筑物的，应当按照配建停车设施标准和设计规范建设公共停车场。
条件义务
-/
def check_e7e4a3396f0b_14 : Clause := .duty "新建、改建、扩建公共建筑物的" "" "按照配建停车设施标准和设计规范建设公共停车场"
theorem rule_e7e4a3396f0b_14 (f : Key → Fact) :
    evaluate check_e7e4a3396f0b_14 f = .opposed ↔ Opposed check_e7e4a3396f0b_14 f :=
  opposed_iff _ _
example : probes check_e7e4a3396f0b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二十八条（节选）　在道路临时停车泊位停放机动车辆的，应当在划定的停车泊位内按照规定的标线、方向、时段、时限、准停车型停放。
条件义务
-/
def check_e7e4a3396f0b_28 : Clause := .duty "在道路临时停车泊位停放机动车辆的" "" "在划定的停车泊位内按照规定的标线、方向、时段、时限、准停车型停放"
theorem rule_e7e4a3396f0b_28 (f : Key → Fact) :
    evaluate check_e7e4a3396f0b_28 f = .opposed ↔ Opposed check_e7e4a3396f0b_28 f :=
  opposed_iff _ _
example : probes check_e7e4a3396f0b_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十六条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_76a43f957cc2_36 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_76a43f957cc2_36 (f : Key → Fact) :
    evaluate check_76a43f957cc2_36 f = .opposed ↔ Opposed check_76a43f957cc2_36 f :=
  opposed_iff _ _
example : probes check_76a43f957cc2_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会报告。
条件义务
-/
def check_76a43f957cc2_59 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会报告"
theorem rule_76a43f957cc2_59 (f : Key → Fact) :
    evaluate check_76a43f957cc2_59 f = .opposed ↔ Opposed check_76a43f957cc2_59 f :=
  opposed_iff _ _
example : probes check_76a43f957cc2_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第六十一条（节选）　制定和修改后的法规实施满一年的，市人民政府应当向常务委员会报告法规实施情况。
条件义务
-/
def check_76a43f957cc2_61 : Clause := .duty "制定和修改后的法规实施满一年的" "市人民政府" "向常务委员会报告法规实施情况"
theorem rule_76a43f957cc2_61 (f : Key → Fact) :
    evaluate check_76a43f957cc2_61 f = .opposed ↔ Opposed check_76a43f957cc2_61 f :=
  opposed_iff _ _
example : probes check_76a43f957cc2_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第四十条（节选）　拒不履行处罚决定情节严重的，应当将其作为行为人个人信用信息予以记录。
条件义务
-/
def check_de46115e1705_40 : Clause := .duty "拒不履行处罚决定情节严重的" "" "将其作为行为人个人信用信息予以记录"
theorem rule_de46115e1705_40 (f : Key → Fact) :
    evaluate check_de46115e1705_40 f = .opposed ↔ Opposed check_de46115e1705_40 f :=
  opposed_iff _ _
example : probes check_de46115e1705_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十条（节选）　对不符合国土空间用途管制要求的，市、区人民政府自然资源和城乡建设主管部门不得办理规划许可。
条件禁止
-/
def check_eec162da5149_10 : Clause := .ban "对不符合国土空间用途管制要求的" "市、区人民政府自然资源和城乡建设主管部门" "办理规划许可"
theorem rule_eec162da5149_10 (f : Key → Fact) :
    evaluate check_eec162da5149_10 f = .opposed ↔ Opposed check_eec162da5149_10 f :=
  opposed_iff _ _
example : probes check_eec162da5149_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十九条（节选）　市、区人民政府应当依法划定本行政区域内沮漳河流域河道管理范围，并向社会公布。
并列义务
-/
def check_eec162da5149_19 : Clause := .both "市、区人民政府" "依法划定本行政区域内沮漳河流域河道管理范围" "向社会公布"
theorem rule_eec162da5149_19 (f : Key → Fact) :
    evaluate check_eec162da5149_19 f = .opposed ↔ Opposed check_eec162da5149_19 f :=
  opposed_iff _ _
example : probes check_eec162da5149_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第十五条（节选）　革命遗存建（构）筑物主体灭失的，县级人民政府应当设置石碑、标志牌等特殊纪念标识予以保护。
条件义务
-/
def check_cf7f1cc76ff7_15 : Clause := .duty "革命遗存建（构）筑物主体灭失的" "县级人民政府" "设置石碑、标志牌等特殊纪念标识予以保护"
theorem rule_cf7f1cc76ff7_15 (f : Key → Fact) :
    evaluate check_cf7f1cc76ff7_15 f = .opposed ↔ Opposed check_cf7f1cc76ff7_15 f :=
  opposed_iff _ _
example : probes check_cf7f1cc76ff7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第二十二条（节选）　非国有革命遗存产权所有人自愿修缮的，市、县两级人民政府应当从保护经费中给予补助。
条件义务
-/
def check_cf7f1cc76ff7_22 : Clause := .duty "非国有革命遗存产权所有人自愿修缮的" "市、县两级人民政府" "从保护经费中给予补助"
theorem rule_cf7f1cc76ff7_22 (f : Key → Fact) :
    evaluate check_cf7f1cc76ff7_22 f = .opposed ↔ Opposed check_cf7f1cc76ff7_22 f :=
  opposed_iff _ _
example : probes check_cf7f1cc76ff7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第二十五条（节选）　农村地区确需在庭院等位置充电的，应当确保安全。
条件义务
-/
def check_158a42322335_25 : Clause := .duty "农村地区确需在庭院等位置充电的" "" "确保安全"
theorem rule_158a42322335_25 (f : Key → Fact) :
    evaluate check_158a42322335_25 f = .opposed ↔ Opposed check_158a42322335_25 f :=
  opposed_iff _ _
example : probes check_158a42322335_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第十四条（节选）　已经建成的，应当依法拆除。
条件义务
-/
def check_da85bf6c716e_14 : Clause := .duty "已经建成的" "" "依法拆除"
theorem rule_da85bf6c716e_14 (f : Key → Fact) :
    evaluate check_da85bf6c716e_14 f = .opposed ↔ Opposed check_da85bf6c716e_14 f :=
  opposed_iff _ _
example : probes check_da85bf6c716e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
