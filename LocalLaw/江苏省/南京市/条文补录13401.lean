import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第三条（节选）　市、区人民政府和江北新区管理机构负责本行政区域内的地下文物保护工作，将其纳入国民经济和社会发展规划，及时协调解决地下文物保护工作中的重大事项，保护经费列入本级财政预算，专款专用。
机构身份与职责记录
-/
def check_e5fb432bb24b_3 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "本行政区域内的地下文物保护工作，将其纳入国民经济和社会发展规划，及时协调解决地下文物保护工作中的重大事项，保护经费列入本级财政预算，专款专用", .responsible⟩
theorem rule_e5fb432bb24b_3 (e : Evidence) :
    review check_e5fb432bb24b_3 e = finding check_e5fb432bb24b_3.role true ↔ e.sameCase = true ∧
    e.identity check_e5fb432bb24b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e5fb432bb24b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e5fb432bb24b_3.office check_e5fb432bb24b_3.remit = .yes :=
  seen_iff check_e5fb432bb24b_3 e
example : tests check_e5fb432bb24b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第七条（节选）　街道办事处、镇人民政府负责组织落实辖区内城市治理的具体工作，指导、督促社区（居民委员会、村民委员会）和相关单位开展城市治理相关工作。
机构身份与职责记录
-/
def check_d8a6dd6de064_7 : Rule :=
  ⟨"街道办事处、镇人民政府", "组织落实辖区内城市治理的具体工作，指导、督促社区（居民委员会、村民委员会）和相关单位开展城市治理相关工作", .responsible⟩
theorem rule_d8a6dd6de064_7 (e : Evidence) :
    review check_d8a6dd6de064_7 e = finding check_d8a6dd6de064_7.role true ↔ e.sameCase = true ∧
    e.identity check_d8a6dd6de064_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d8a6dd6de064_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d8a6dd6de064_7.office check_d8a6dd6de064_7.remit = .yes :=
  seen_iff check_d8a6dd6de064_7 e
example : tests check_d8a6dd6de064_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第四十四条（节选）　相关行政主管部门应当根据社会信用管理相关法律、法规，将个人或者单位违反生活垃圾管理规定的信息归集到本市公共信用信息平台，并依法对失信主体采取惩戒措施。
机构身份与应办事项记录
-/
def check_ed9d801dc2e4_44 : Rule :=
  ⟨"相关行政主管部门", "根据社会信用管理相关法律、法规，将个人或者单位违反生活垃圾管理规定的信息归集到本市公共信用信息平台，并依法对失信主体采取惩戒措施", .duty⟩
theorem rule_ed9d801dc2e4_44 (e : Evidence) :
    review check_ed9d801dc2e4_44 e = finding check_ed9d801dc2e4_44.role true ↔ e.sameCase = true ∧
    e.identity check_ed9d801dc2e4_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed9d801dc2e4_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed9d801dc2e4_44.office check_ed9d801dc2e4_44.remit = .yes :=
  seen_iff check_ed9d801dc2e4_44 e
example : tests check_ed9d801dc2e4_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
