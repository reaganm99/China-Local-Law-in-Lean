import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十四条（节选）　代表资格审查委员会对代表资格进行审查的结果，报告乡、镇人民代表大会主席团，并公布。
明示公共机构与工作事项核对
-/
def check_5b8472ceeae1_34 : Rule :=
  ⟨"代表资格审查委员会", "对代表资格进行审查的结果，报告乡、镇人民代表大会主席团，并公布", .responsible⟩
theorem rule_5b8472ceeae1_34 (e : Evidence) :
    review check_5b8472ceeae1_34 e = finding check_5b8472ceeae1_34.role true ↔ e.sameCase = true ∧
    e.identity check_5b8472ceeae1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b8472ceeae1_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b8472ceeae1_34.office check_5b8472ceeae1_34.remit = .yes :=
  seen_iff check_5b8472ceeae1_34 e
example : tests check_5b8472ceeae1_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第五条（节选）　市、县（区）公安、规划和自然资源、应急管理、生态环境等部门按照职责分工，协同做好河道管理工作。
明示公共机构与工作事项核对
-/
def check_3d83fec97de0_5 : Rule :=
  ⟨"市、县（区）公安、规划和自然资源、应急管理、生态环境等部门", "按照职责分工，协同做好河道管理工作", .responsible⟩
theorem rule_3d83fec97de0_5 (e : Evidence) :
    review check_3d83fec97de0_5 e = finding check_3d83fec97de0_5.role true ↔ e.sameCase = true ∧
    e.identity check_3d83fec97de0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d83fec97de0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d83fec97de0_5.office check_3d83fec97de0_5.remit = .yes :=
  seen_iff check_3d83fec97de0_5 e
example : tests check_3d83fec97de0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
