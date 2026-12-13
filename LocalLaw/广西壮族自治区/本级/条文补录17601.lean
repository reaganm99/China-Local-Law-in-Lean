import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第二十九条（节选）　铁路运输企业负责铁路沿线站点、铁路货场以及铁路沿线封闭设施以内区域的保洁工作；
同一办理主体的机构身份与职责记录
-/
def check_72bb4eca39cd_29 : Rule :=
  ⟨"铁路运输企业", "铁路沿线站点、铁路货场以及铁路沿线封闭设施以内区域的保洁工作", .responsible⟩
theorem rule_72bb4eca39cd_29 (e : Evidence) :
    review check_72bb4eca39cd_29 e = finding check_72bb4eca39cd_29.role true ↔ e.sameCase = true ∧
    e.identity check_72bb4eca39cd_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_72bb4eca39cd_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_72bb4eca39cd_29.office check_72bb4eca39cd_29.remit = .yes :=
  seen_iff check_72bb4eca39cd_29 e
example : tests check_72bb4eca39cd_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十八条（节选）　无线电管理部门负责保障消防无线通信专频专用；
同一办理主体的机构身份与职责记录
-/
def check_c72ecc48ed37_18 : Rule :=
  ⟨"无线电管理部门", "保障消防无线通信专频专用", .responsible⟩
theorem rule_c72ecc48ed37_18 (e : Evidence) :
    review check_c72ecc48ed37_18 e = finding check_c72ecc48ed37_18.role true ↔ e.sameCase = true ∧
    e.identity check_c72ecc48ed37_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c72ecc48ed37_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c72ecc48ed37_18.office check_c72ecc48ed37_18.remit = .yes :=
  seen_iff check_c72ecc48ed37_18 e
example : tests check_c72ecc48ed37_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十九条（节选）　公安等有关部门应当加强娱乐场所和特种行业的管理，依法打击卖淫嫖娼、赌博、贩毒、吸毒等违法犯罪行为，对治安问题突出的娱乐场所、特种行业及时依法整顿治理。
同一办理主体的机构身份与应办事项记录
-/
def check_64d571494e35_19 : Rule :=
  ⟨"公安等有关部门", "加强娱乐场所和特种行业的管理，依法打击卖淫嫖娼、赌博、贩毒、吸毒等违法犯罪行为，对治安问题突出的娱乐场所、特种行业及时依法整顿治理", .duty⟩
theorem rule_64d571494e35_19 (e : Evidence) :
    review check_64d571494e35_19 e = finding check_64d571494e35_19.role true ↔ e.sameCase = true ∧
    e.identity check_64d571494e35_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_64d571494e35_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_64d571494e35_19.office check_64d571494e35_19.remit = .yes :=
  seen_iff check_64d571494e35_19 e
example : tests check_64d571494e35_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第七条（节选）　禁毒委员会负责组织、协调、指导本行政区域内的禁毒工作，研究制定禁毒工作规划、计划和工作措施，协调解决禁毒工作中的重大问题，督促落实禁毒工作责任。
同一办理主体的机构身份与职责记录
-/
def check_fc4f32a08667_7 : Rule :=
  ⟨"禁毒委员会", "组织、协调、指导本行政区域内的禁毒工作，研究制定禁毒工作规划、计划和工作措施，协调解决禁毒工作中的重大问题，督促落实禁毒工作责任", .responsible⟩
theorem rule_fc4f32a08667_7 (e : Evidence) :
    review check_fc4f32a08667_7 e = finding check_fc4f32a08667_7.role true ↔ e.sameCase = true ∧
    e.identity check_fc4f32a08667_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc4f32a08667_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc4f32a08667_7.office check_fc4f32a08667_7.remit = .yes :=
  seen_iff check_fc4f32a08667_7 e
example : tests check_fc4f32a08667_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
