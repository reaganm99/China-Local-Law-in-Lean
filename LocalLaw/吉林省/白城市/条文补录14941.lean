import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第七条（节选）　乡镇人民政府按照职责做好农村道路交通安全相关工作，开展安全隐患排查、整改，协助公安交管、应急管理、交通运输、农业农村、消防救援等相关部门和机构，处理发生在本辖区内的重特大道路交通事故。
明示公共机构与工作事项核对
-/
def check_909a72c6ec99_7 : Rule :=
  ⟨"乡镇人民政府", "按照职责做好农村道路交通安全相关工作，开展安全隐患排查、整改，协助公安交管、应急管理、交通运输、农业农村、消防救援等相关部门和机构，处理发生在本辖区内的重特大道路交通事故", .responsible⟩
theorem rule_909a72c6ec99_7 (e : Evidence) :
    review check_909a72c6ec99_7 e = finding check_909a72c6ec99_7.role true ↔ e.sameCase = true ∧
    e.identity check_909a72c6ec99_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_909a72c6ec99_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_909a72c6ec99_7.office check_909a72c6ec99_7.remit = .yes :=
  seen_iff check_909a72c6ec99_7 e
example : tests check_909a72c6ec99_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十条（节选）　市、县（市、区）人民政府草原主管部门根据草原资源调查结果、草原的质量，依据国家草原等级评定标准，对草原进行评等定级。
明示公共机构与工作事项核对
-/
def check_d2b66277f2e8_10 : Rule :=
  ⟨"市、县（市、区）人民政府草原主管部门", "根据草原资源调查结果、草原的质量，依据国家草原等级评定标准，对草原进行评等定级", .responsible⟩
theorem rule_d2b66277f2e8_10 (e : Evidence) :
    review check_d2b66277f2e8_10 e = finding check_d2b66277f2e8_10.role true ↔ e.sameCase = true ∧
    e.identity check_d2b66277f2e8_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2b66277f2e8_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2b66277f2e8_10.office check_d2b66277f2e8_10.remit = .yes :=
  seen_iff check_d2b66277f2e8_10 e
example : tests check_d2b66277f2e8_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
