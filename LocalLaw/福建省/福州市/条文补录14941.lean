import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三条（节选）　福州市人民政府负责组织长乐市人民政府和福州市城乡规划、建设、公安、环境保护、林业、水利、国土资源、安全生产等行政主管部门和其它有关部门按照各自职责，实施本条例。
明示公共机构与工作事项核对
-/
def check_e74110da441e_3 : Rule :=
  ⟨"福州市人民政府", "负责组织长乐市人民政府和福州市城乡规划、建设、公安、环境保护、林业、水利、国土资源、安全生产等行政主管部门和其它有关部门按照各自职责，实施本条例", .responsible⟩
theorem rule_e74110da441e_3 (e : Evidence) :
    review check_e74110da441e_3 e = finding check_e74110da441e_3.role true ↔ e.sameCase = true ∧
    e.identity check_e74110da441e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e74110da441e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e74110da441e_3.office check_e74110da441e_3.remit = .yes :=
  seen_iff check_e74110da441e_3 e
example : tests check_e74110da441e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
