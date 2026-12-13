import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十六条（节选）　高新技术产业开发区、城乡一体化示范区、官庄工区和卧龙综合保税区等管委会以及职教园区建设发展中心根据市人民政府的授权，依据本规定做好本辖区工业用地控制线的日常管理等相关工作。
分句明示机构与承办事项
-/
def check_e2f170ec8502_16 : Rule :=
  ⟨"高新技术产业开发区、城乡一体化示范区、官庄工区和卧龙综合保税区等管委会以及职教园区建设发展中心", "根据市人民政府的授权，依据本规定做好本辖区工业用地控制线的日常管理等相关工作", .responsible⟩
theorem rule_e2f170ec8502_16 (e : Evidence) :
    review check_e2f170ec8502_16 e = finding check_e2f170ec8502_16.role true ↔ e.sameCase = true ∧
    e.identity check_e2f170ec8502_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2f170ec8502_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2f170ec8502_16.office check_e2f170ec8502_16.remit = .yes :=
  seen_iff check_e2f170ec8502_16 e
example : tests check_e2f170ec8502_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第三十五条（节选）　高新技术产业开发区、城乡一体化示范区、官庄工区和卧龙综合保税区等管委会以及职教园区建设发展中心根据市人民政府的授权，依据本条例做好本辖区河湖保护与管理工作。
分句明示机构与承办事项
-/
def check_3ecf2e2ebba4_35 : Rule :=
  ⟨"高新技术产业开发区、城乡一体化示范区、官庄工区和卧龙综合保税区等管委会以及职教园区建设发展中心", "根据市人民政府的授权，依据本条例做好本辖区河湖保护与管理工作", .responsible⟩
theorem rule_3ecf2e2ebba4_35 (e : Evidence) :
    review check_3ecf2e2ebba4_35 e = finding check_3ecf2e2ebba4_35.role true ↔ e.sameCase = true ∧
    e.identity check_3ecf2e2ebba4_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ecf2e2ebba4_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ecf2e2ebba4_35.office check_3ecf2e2ebba4_35.remit = .yes :=
  seen_iff check_3ecf2e2ebba4_35 e
example : tests check_3ecf2e2ebba4_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第四十条（节选）　高新技术产业开发区、城乡一体化示范区、官庄工区和卧龙综合保税区等管委会以及职教园区建设发展中心根据市人民政府的授权，依据本条例做好本辖区电梯安全管理工作。
分句明示机构与承办事项
-/
def check_21708708c562_40 : Rule :=
  ⟨"高新技术产业开发区、城乡一体化示范区、官庄工区和卧龙综合保税区等管委会以及职教园区建设发展中心", "根据市人民政府的授权，依据本条例做好本辖区电梯安全管理工作", .responsible⟩
theorem rule_21708708c562_40 (e : Evidence) :
    review check_21708708c562_40 e = finding check_21708708c562_40.role true ↔ e.sameCase = true ∧
    e.identity check_21708708c562_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_21708708c562_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_21708708c562_40.office check_21708708c562_40.remit = .yes :=
  seen_iff check_21708708c562_40 e
example : tests check_21708708c562_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
