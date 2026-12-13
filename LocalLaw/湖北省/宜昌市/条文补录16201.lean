import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第四条（节选）　重点管理区为本市城市建成区和实行城市化管理的区域以及所辖各县（自治县、不设区的市、市辖区）人民政府、宜昌高新技术产业开发区管理委员会划定并公布的其他区域。
分句明示机构与承办事项
-/
def check_6274aa828133_4 : Rule :=
  ⟨"重点管理区为本市城市建成区和实行城市化管理的区域以及所辖各县（自治县、不设区的市、市辖区）人民政府、宜昌高新技术产业开发区管理委员会", "划定并公布的其他区域", .responsible⟩
theorem rule_6274aa828133_4 (e : Evidence) :
    review check_6274aa828133_4 e = finding check_6274aa828133_4.role true ↔ e.sameCase = true ∧
    e.identity check_6274aa828133_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6274aa828133_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6274aa828133_4.office check_6274aa828133_4.remit = .yes :=
  seen_iff check_6274aa828133_4 e
example : tests check_6274aa828133_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第六条（节选）　城市管理执法部门负责日常巡查，及时捕捉和处置流浪犬只，配合公安机关查处违法违规养犬行为，依法查处相关破坏市容环境卫生行为。
分句明示机构与承办事项
-/
def check_6274aa828133_6 : Rule :=
  ⟨"城市管理执法部门", "负责日常巡查，及时捕捉和处置流浪犬只，配合公安机关查处违法违规养犬行为，依法查处相关破坏市容环境卫生行为", .responsible⟩
theorem rule_6274aa828133_6 (e : Evidence) :
    review check_6274aa828133_6 e = finding check_6274aa828133_6.role true ↔ e.sameCase = true ∧
    e.identity check_6274aa828133_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6274aa828133_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6274aa828133_6.office check_6274aa828133_6.remit = .yes :=
  seen_iff check_6274aa828133_6 e
example : tests check_6274aa828133_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
