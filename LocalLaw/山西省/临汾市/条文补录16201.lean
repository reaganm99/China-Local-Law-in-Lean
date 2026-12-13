import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第七条（节选）　县（市、区）人民政府规划和自然资源部门负责本行政区域内农村自建房屋乡村建设规划许可证核发工作。
分句明示机构与承办事项
-/
def check_78ea5423b7fe_7 : Rule :=
  ⟨"县（市、区）人民政府规划和自然资源部门", "负责本行政区域内农村自建房屋乡村建设规划许可证核发工作", .responsible⟩
theorem rule_78ea5423b7fe_7 (e : Evidence) :
    review check_78ea5423b7fe_7 e = finding check_78ea5423b7fe_7.role true ↔ e.sameCase = true ∧
    e.identity check_78ea5423b7fe_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_78ea5423b7fe_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_78ea5423b7fe_7.office check_78ea5423b7fe_7.remit = .yes :=
  seen_iff check_78ea5423b7fe_7 e
example : tests check_78ea5423b7fe_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第五条（节选）　公安机关负责养犬登记、查处犬只伤人等侵犯他人权益和影响社会治安的行为。
分句明示机构与承办事项
-/
def check_35e55a0b33be_5 : Rule :=
  ⟨"公安机关", "负责养犬登记、查处犬只伤人等侵犯他人权益和影响社会治安的行为", .responsible⟩
theorem rule_35e55a0b33be_5 (e : Evidence) :
    review check_35e55a0b33be_5 e = finding check_35e55a0b33be_5.role true ↔ e.sameCase = true ∧
    e.identity check_35e55a0b33be_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35e55a0b33be_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35e55a0b33be_5.office check_35e55a0b33be_5.remit = .yes :=
  seen_iff check_35e55a0b33be_5 e
example : tests check_35e55a0b33be_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第六条（节选）　市、区域内县级人民政府水行政、自然资源、生态环境、农业农村、工业信息化、住房和城乡建设、发展改革、财政、城市管理、应急管理等有关主管部门按照职责分工，负责晋西太德塬生态保护相关工作。
分句明示机构与承办事项
-/
def check_0653bb47e2a6_6 : Rule :=
  ⟨"市、区域内县级人民政府水行政、自然资源、生态环境、农业农村、工业信息化、住房和城乡建设、发展改革、财政、城市管理、应急管理等有关主管部门", "按照职责分工，负责晋西太德塬生态保护相关工作", .responsible⟩
theorem rule_0653bb47e2a6_6 (e : Evidence) :
    review check_0653bb47e2a6_6 e = finding check_0653bb47e2a6_6.role true ↔ e.sameCase = true ∧
    e.identity check_0653bb47e2a6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653bb47e2a6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653bb47e2a6_6.office check_0653bb47e2a6_6.remit = .yes :=
  seen_iff check_0653bb47e2a6_6 e
example : tests check_0653bb47e2a6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
