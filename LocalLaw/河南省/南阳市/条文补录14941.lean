import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第四十条（节选）　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管理委员会根据市人民政府的授权，依照本条例做好中小学校、幼儿园的规划和建设工作。
明示公共机构与工作事项核对
-/
def check_190ef75e96d2_40 : Rule :=
  ⟨"城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管理委员会", "根据市人民政府的授权，依照本条例做好中小学校、幼儿园的规划和建设工作", .responsible⟩
theorem rule_190ef75e96d2_40 (e : Evidence) :
    review check_190ef75e96d2_40 e = finding check_190ef75e96d2_40.role true ↔ e.sameCase = true ∧
    e.identity check_190ef75e96d2_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_190ef75e96d2_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_190ef75e96d2_40.office check_190ef75e96d2_40.remit = .yes :=
  seen_iff check_190ef75e96d2_40 e
example : tests check_190ef75e96d2_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第四十六条（节选）　高新技术产业开发区管理委员会、城乡一体化示范区管理委员会、鸭河工区管理委员会和官庄工区管理委员会根据市人民政府的授权，依据本条例做好本辖区大气污染防治工作。
明示公共机构与工作事项核对
-/
def check_3c1549533e0f_46 : Rule :=
  ⟨"高新技术产业开发区管理委员会、城乡一体化示范区管理委员会、鸭河工区管理委员会和官庄工区管理委员会", "根据市人民政府的授权，依据本条例做好本辖区大气污染防治工作", .responsible⟩
theorem rule_3c1549533e0f_46 (e : Evidence) :
    review check_3c1549533e0f_46 e = finding check_3c1549533e0f_46.role true ↔ e.sameCase = true ∧
    e.identity check_3c1549533e0f_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c1549533e0f_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c1549533e0f_46.office check_3c1549533e0f_46.remit = .yes :=
  seen_iff check_3c1549533e0f_46 e
example : tests check_3c1549533e0f_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
