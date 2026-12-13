import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十七条（节选）　省人民政府发展改革、财政主管部门应当及时向省人民代表大会财政经济委员会汇报计划、省本级预算调整方案和提供有关材料，并就调整事由进行说明。
机构身份与应办事项记录
-/
def check_c00bf9c04d49_37 : Rule :=
  ⟨"省人民政府发展改革、财政主管部门", "及时向省人民代表大会财政经济委员会汇报计划、省本级预算调整方案和提供有关材料，并就调整事由进行说明", .duty⟩
theorem rule_c00bf9c04d49_37 (e : Evidence) :
    review check_c00bf9c04d49_37 e = finding check_c00bf9c04d49_37.role true ↔ e.sameCase = true ∧
    e.identity check_c00bf9c04d49_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c00bf9c04d49_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c00bf9c04d49_37.office check_c00bf9c04d49_37.remit = .yes :=
  seen_iff check_c00bf9c04d49_37 e
example : tests check_c00bf9c04d49_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第十六条（节选）　各单位应当按照国家有关会计档案管理的规定，建立会计档案的立卷、归档、保管、查阅和销毁等管理制度，保证会计档案妥善保管、有序存放、方便查阅，防止毁损、散失和泄密。
机构身份与应办事项记录
-/
def check_306f0468118d_16 : Rule :=
  ⟨"各单位", "按照国家有关会计档案管理的规定，建立会计档案的立卷、归档、保管、查阅和销毁等管理制度，保证会计档案妥善保管、有序存放、方便查阅，防止毁损、散失和泄密", .duty⟩
theorem rule_306f0468118d_16 (e : Evidence) :
    review check_306f0468118d_16 e = finding check_306f0468118d_16.role true ↔ e.sameCase = true ∧
    e.identity check_306f0468118d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_306f0468118d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_306f0468118d_16.office check_306f0468118d_16.remit = .yes :=
  seen_iff check_306f0468118d_16 e
example : tests check_306f0468118d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内市场调节价格的监督管理工作。
机构身份与职责记录
-/
def check_c771d5297f5d_5 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "本行政区域内市场调节价格的监督管理工作", .responsible⟩
theorem rule_c771d5297f5d_5 (e : Evidence) :
    review check_c771d5297f5d_5 e = finding check_c771d5297f5d_5.role true ↔ e.sameCase = true ∧
    e.identity check_c771d5297f5d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c771d5297f5d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c771d5297f5d_5.office check_c771d5297f5d_5.remit = .yes :=
  seen_iff check_c771d5297f5d_5 e
example : tests check_c771d5297f5d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内无障碍环境建设协同推进工作，对无障碍设施工程建设活动进行监督管理。
机构身份与职责记录
-/
def check_5a223fca4f85_5 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "本行政区域内无障碍环境建设协同推进工作，对无障碍设施工程建设活动进行监督管理", .responsible⟩
theorem rule_5a223fca4f85_5 (e : Evidence) :
    review check_5a223fca4f85_5 e = finding check_5a223fca4f85_5.role true ↔ e.sameCase = true ∧
    e.identity check_5a223fca4f85_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a223fca4f85_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a223fca4f85_5.office check_5a223fca4f85_5.remit = .yes :=
  seen_iff check_5a223fca4f85_5 e
example : tests check_5a223fca4f85_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
