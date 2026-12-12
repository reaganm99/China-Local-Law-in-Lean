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

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第七条（节选）　市人民政府、襄城区人民政府应当根据实际情况安排襄阳古城保护资金，并分别列入本级财政预算。
并列义务
-/
def check_afa446c5bbe6_7 : Clause := .both "市人民政府、襄城区人民政府" "根据实际情况安排襄阳古城保护资金" "分别列入本级财政预算"
theorem rule_afa446c5bbe6_7 (f : Key → Fact) :
    evaluate check_afa446c5bbe6_7 f = .opposed ↔ Opposed check_afa446c5bbe6_7 f :=
  opposed_iff _ _
example : probes check_afa446c5bbe6_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十条（节选）　对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的，应当向有关专门委员会或者常务委员会工作机构反馈。
条件义务
-/
def check_4fa823215d34_30 : Clause := .duty "对有关专门委员会或者常务委员会工作机构的重要意见没有采纳的" "" "向有关专门委员会或者常务委员会工作机构反馈"
theorem rule_4fa823215d34_30 (f : Key → Fact) :
    evaluate check_4fa823215d34_30 f = .opposed ↔ Opposed check_4fa823215d34_30 f :=
  opposed_iff _ _
example : probes check_4fa823215d34_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第五十一条（节选）　法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_4fa823215d34_51 : Clause := .duty "法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_4fa823215d34_51 (f : Key → Fact) :
    evaluate check_4fa823215d34_51 f = .opposed ↔ Opposed check_4fa823215d34_51 f :=
  opposed_iff _ _
example : probes check_4fa823215d34_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第五十二条（节选）　法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_4fa823215d34_52 : Clause := .duty "法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_4fa823215d34_52 (f : Key → Fact) :
    evaluate check_4fa823215d34_52 f = .opposed ↔ Opposed check_4fa823215d34_52 f :=
  opposed_iff _ _
example : probes check_4fa823215d34_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第五十四条（节选）　制定和修改后的法规实施满一年的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_4fa823215d34_54 : Clause := .duty "制定和修改后的法规实施满一年的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_4fa823215d34_54 (f : Key → Fact) :
    evaluate check_4fa823215d34_54 f = .opposed ↔ Opposed check_4fa823215d34_54 f :=
  opposed_iff _ _
example : probes check_4fa823215d34_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十一条（节选）　村（居）民会议或者村（居）民代表会议决定就生活垃圾治理向村（居）民、驻村单位与个人收费的，应当按要求缴纳相关费用。
条件义务
-/
def check_3b262f58a21a_11 : Clause := .duty "村（居）民会议或者村（居）民代表会议决定就生活垃圾治理向村（居）民、驻村单位与个人收费的" "" "按要求缴纳相关费用"
theorem rule_3b262f58a21a_11 (f : Key → Fact) :
    evaluate check_3b262f58a21a_11 f = .opposed ↔ Opposed check_3b262f58a21a_11 f :=
  opposed_iff _ _
example : probes check_3b262f58a21a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十七条（节选）　市城市管理部门应当会同市自然资源和城乡建设、生态环境等部门编制本市建筑垃圾消纳基础设施建设专项规划，并按照法定程序报市人民政府批准。
并列义务
-/
def check_98cb4917326c_17 : Clause := .both "市城市管理部门" "会同市自然资源和城乡建设、生态环境等部门编制本市建筑垃圾消纳基础设施建设专项规划" "按照法定程序报市人民政府批准"
theorem rule_98cb4917326c_17 (f : Key → Fact) :
    evaluate check_98cb4917326c_17 f = .opposed ↔ Opposed check_98cb4917326c_17 f :=
  opposed_iff _ _
example : probes check_98cb4917326c_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第十条（节选）　对不符合国土空间用途管制要求的，县级以上人民政府自然资源和城乡建设主管部门不得办理规划许可。
条件禁止
-/
def check_44290cc1c61a_10 : Clause := .ban "对不符合国土空间用途管制要求的" "县级以上人民政府自然资源和城乡建设主管部门" "办理规划许可"
theorem rule_44290cc1c61a_10 (f : Key → Fact) :
    evaluate check_44290cc1c61a_10 f = .opposed ↔ Opposed check_44290cc1c61a_10 f :=
  opposed_iff _ _
example : probes check_44290cc1c61a_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第十七条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用和办理工程竣工验收备案。
条件禁止
-/
def check_bc82e1c760da_17 : Clause := .ban "海绵城市设施未经验收或者验收不合格的" "" "交付使用和办理工程竣工验收备案"
theorem rule_bc82e1c760da_17 (f : Key → Fact) :
    evaluate check_bc82e1c760da_17 f = .opposed ↔ Opposed check_bc82e1c760da_17 f :=
  opposed_iff _ _
example : probes check_bc82e1c760da_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十条（节选）　因运行维护不当等原因造成海绵城市设施损坏或者无法发挥正常功能的，运行维护责任人应当及时予以恢复。
条件义务
-/
def check_bc82e1c760da_20 : Clause := .duty "因运行维护不当等原因造成海绵城市设施损坏或者无法发挥正常功能的" "运行维护责任人" "及时予以恢复"
theorem rule_bc82e1c760da_20 (f : Key → Fact) :
    evaluate check_bc82e1c760da_20 f = .opposed ↔ Opposed check_bc82e1c760da_20 f :=
  opposed_iff _ _
example : probes check_bc82e1c760da_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第二十二条（节选）　农村地区确需在庭院等位置充电的，应当确保安全。
条件义务
-/
def check_21b60e3b6c96_22 : Clause := .duty "农村地区确需在庭院等位置充电的" "" "确保安全"
theorem rule_21b60e3b6c96_22 (f : Key → Fact) :
    evaluate check_21b60e3b6c96_22 f = .opposed ↔ Opposed check_21b60e3b6c96_22 f :=
  opposed_iff _ _
example : probes check_21b60e3b6c96_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第五条（节选）　因国家重大战略调整、重大项目建设、上位规划调整或者行政区划调整等确需变更或者调整的，应当依照法定程序办理。
条件义务
-/
def check_af7edc5a3775_5 : Clause := .duty "因国家重大战略调整、重大项目建设、上位规划调整或者行政区划调整等确需变更或者调整的" "" "依照法定程序办理"
theorem rule_af7edc5a3775_5 (f : Key → Fact) :
    evaluate check_af7edc5a3775_5 f = .opposed ↔ Opposed check_af7edc5a3775_5 f :=
  opposed_iff _ _
example : probes check_af7edc5a3775_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
