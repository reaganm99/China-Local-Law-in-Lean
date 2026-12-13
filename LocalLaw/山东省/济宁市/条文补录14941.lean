import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第五条（节选）　市、县（市、区）人民政府负责组织实施本条例，建立公安、城市管理、农业农村、市场监管、卫生健康等部门参加的养犬管理协调工作机制，组织、指导、监督和保障养犬管理工作，协调解决养犬管理工作中的重大问题。
明示公共机构与工作事项核对
-/
def check_1d38b14489e8_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "负责组织实施本条例，建立公安、城市管理、农业农村、市场监管、卫生健康等部门参加的养犬管理协调工作机制，组织、指导、监督和保障养犬管理工作，协调解决养犬管理工作中的重大问题", .responsible⟩
theorem rule_1d38b14489e8_5 (e : Evidence) :
    review check_1d38b14489e8_5 e = finding check_1d38b14489e8_5.role true ↔ e.sameCase = true ∧
    e.identity check_1d38b14489e8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d38b14489e8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d38b14489e8_5.office check_1d38b14489e8_5.remit = .yes :=
  seen_iff check_1d38b14489e8_5 e
example : tests check_1d38b14489e8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第六条（节选）　市、大运河沿线县（区）人民政府加强与周边大运河沿线相关市、县（市、区）人民政府的区域协作，统筹协调解决大运河文化遗产保护利用中的重大问题，深入挖掘大运河文化价值，推动文化遗产保护传承利用。
明示公共机构与工作事项核对
-/
def check_1f90e138c4ab_6 : Rule :=
  ⟨"市、大运河沿线县（区）人民政府", "加强与周边大运河沿线相关市、县（市、区）人民政府的区域协作，统筹协调解决大运河文化遗产保护利用中的重大问题，深入挖掘大运河文化价值，推动文化遗产保护传承利用", .responsible⟩
theorem rule_1f90e138c4ab_6 (e : Evidence) :
    review check_1f90e138c4ab_6 e = finding check_1f90e138c4ab_6.role true ↔ e.sameCase = true ∧
    e.identity check_1f90e138c4ab_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f90e138c4ab_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f90e138c4ab_6.office check_1f90e138c4ab_6.remit = .yes :=
  seen_iff check_1f90e138c4ab_6 e
example : tests check_1f90e138c4ab_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十条（节选）　市、县（市、区）人民政府加强与相邻市、县（市、区）人民政府水环境保护领域合作，开展跨界流域污染联防联控和跨界河流统一预警等工作。
明示公共机构与工作事项核对
-/
def check_037a28b8c8f0_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "加强与相邻市、县（市、区）人民政府水环境保护领域合作，开展跨界流域污染联防联控和跨界河流统一预警等工作", .responsible⟩
theorem rule_037a28b8c8f0_10 (e : Evidence) :
    review check_037a28b8c8f0_10 e = finding check_037a28b8c8f0_10.role true ↔ e.sameCase = true ∧
    e.identity check_037a28b8c8f0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_037a28b8c8f0_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_037a28b8c8f0_10.office check_037a28b8c8f0_10.remit = .yes :=
  seen_iff check_037a28b8c8f0_10 e
example : tests check_037a28b8c8f0_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
