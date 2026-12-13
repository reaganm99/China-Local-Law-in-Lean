import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十一条（节选）　省人民政府和南繁所在地市、县、自治县人民政府应当加快推进南繁公共实验服务设施、执法管理基础设施、农田基础设施、水利设施等建设。
机构身份与应办事项记录
-/
def check_d9e6a14006ed_41 : Rule :=
  ⟨"省人民政府和南繁所在地市、县、自治县人民政府", "加快推进南繁公共实验服务设施、执法管理基础设施、农田基础设施、水利设施等建设", .duty⟩
theorem rule_d9e6a14006ed_41 (e : Evidence) :
    review check_d9e6a14006ed_41 e = finding check_d9e6a14006ed_41.role true ↔ e.sameCase = true ∧
    e.identity check_d9e6a14006ed_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9e6a14006ed_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9e6a14006ed_41.office check_d9e6a14006ed_41.remit = .yes :=
  seen_iff check_d9e6a14006ed_41 e
example : tests check_d9e6a14006ed_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十六条（节选）　本级人民政府、人民法院、人民检察院应当在收到审议意见之日起三个月内，将研究处理情况报告送交有关专门委员会或者人大常委会有关工作机构征求意见后，向人大常委会报告。
机构身份与应办事项记录
-/
def check_2bb9efee1002_46 : Rule :=
  ⟨"本级人民政府、人民法院、人民检察院", "在收到审议意见之日起三个月内，将研究处理情况报告送交有关专门委员会或者人大常委会有关工作机构征求意见后，向人大常委会报告", .duty⟩
theorem rule_2bb9efee1002_46 (e : Evidence) :
    review check_2bb9efee1002_46 e = finding check_2bb9efee1002_46.role true ↔ e.sameCase = true ∧
    e.identity check_2bb9efee1002_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bb9efee1002_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bb9efee1002_46.office check_2bb9efee1002_46.remit = .yes :=
  seen_iff check_2bb9efee1002_46 e
example : tests check_2bb9efee1002_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三十条（节选）　乡镇人民政府、街道办事处和单位负责征兵工作的部门成者专办人员，按照县级以上征兵办公室所确定的征兵数量，从体格检查、政治审查均合格的应征公民中，择优提出新兵预定人员名单，报县级以上征兵办公室审查批准。
机构身份与职责记录
-/
def check_01ae8465a5f7_30 : Rule :=
  ⟨"乡镇人民政府、街道办事处和单位", "征兵工作的部门成者专办人员，按照县级以上征兵办公室所确定的征兵数量，从体格检查、政治审查均合格的应征公民中，择优提出新兵预定人员名单，报县级以上征兵办公室审查批准", .responsible⟩
theorem rule_01ae8465a5f7_30 (e : Evidence) :
    review check_01ae8465a5f7_30 e = finding check_01ae8465a5f7_30.role true ↔ e.sameCase = true ∧
    e.identity check_01ae8465a5f7_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01ae8465a5f7_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01ae8465a5f7_30.office check_01ae8465a5f7_30.remit = .yes :=
  seen_iff check_01ae8465a5f7_30 e
example : tests check_01ae8465a5f7_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第十七条（节选）　省和市、县（区）、自治县人民政府应当加强查处违法建筑工作的绩效考评，对下级人民政府不履行查处违法建筑属地管理职责或者组织查处违法建筑不力的进行督办督察，并对政府主要负责人予以问责。
机构身份与应办事项记录
-/
def check_6d3e15d1f6f2_17 : Rule :=
  ⟨"省和市、县（区）、自治县人民政府", "加强查处违法建筑工作的绩效考评，对下级人民政府不履行查处违法建筑属地管理职责或者组织查处违法建筑不力的进行督办督察，并对政府主要负责人予以问责", .duty⟩
theorem rule_6d3e15d1f6f2_17 (e : Evidence) :
    review check_6d3e15d1f6f2_17 e = finding check_6d3e15d1f6f2_17.role true ↔ e.sameCase = true ∧
    e.identity check_6d3e15d1f6f2_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6d3e15d1f6f2_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6d3e15d1f6f2_17.office check_6d3e15d1f6f2_17.remit = .yes :=
  seen_iff check_6d3e15d1f6f2_17 e
example : tests check_6d3e15d1f6f2_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
