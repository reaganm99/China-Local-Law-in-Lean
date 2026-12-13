import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第五条（节选）　公安机关负责查处犬吠扰民、犬只伤人等侵犯他人权益和影响社会治安的行为。
分句明示机构与承办事项
-/
def check_a9d12d9a9870_5 : Rule :=
  ⟨"公安机关", "负责查处犬吠扰民、犬只伤人等侵犯他人权益和影响社会治安的行为", .responsible⟩
theorem rule_a9d12d9a9870_5 (e : Evidence) :
    review check_a9d12d9a9870_5 e = finding check_a9d12d9a9870_5.role true ↔ e.sameCase = true ∧
    e.identity check_a9d12d9a9870_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a9d12d9a9870_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a9d12d9a9870_5.office check_a9d12d9a9870_5.remit = .yes :=
  seen_iff check_a9d12d9a9870_5 e
example : tests check_a9d12d9a9870_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第四条（节选）　市、县(市、区)人民政府统一领导、协调本行政区域内食用农产品质量安全管理工作。
分句明示机构与承办事项
-/
def check_f6bc89bb9f93_4 : Rule :=
  ⟨"市、县(市、区)人民政府", "统一领导、协调本行政区域内食用农产品质量安全管理工作", .responsible⟩
theorem rule_f6bc89bb9f93_4 (e : Evidence) :
    review check_f6bc89bb9f93_4 e = finding check_f6bc89bb9f93_4.role true ↔ e.sameCase = true ∧
    e.identity check_f6bc89bb9f93_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6bc89bb9f93_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6bc89bb9f93_4.office check_f6bc89bb9f93_4.remit = .yes :=
  seen_iff check_f6bc89bb9f93_4 e
example : tests check_f6bc89bb9f93_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
