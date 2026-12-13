import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十四条（节选）　市、县（市、区）人民政府根据实际情况在本级财政预算中安排汉调二黄艺术保护传承发展专项资金，用于资源普查、创作展示、人才培养、品牌保护、理论研究、设施建设、宣传推广、交流合作等项目。
明示公共机构与工作事项核对
-/
def check_5b9ac36e4944_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "根据实际情况在本级财政预算中安排汉调二黄艺术保护传承发展专项资金，用于资源普查、创作展示、人才培养、品牌保护、理论研究、设施建设、宣传推广、交流合作等项目", .responsible⟩
theorem rule_5b9ac36e4944_14 (e : Evidence) :
    review check_5b9ac36e4944_14 e = finding check_5b9ac36e4944_14.role true ↔ e.sameCase = true ∧
    e.identity check_5b9ac36e4944_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b9ac36e4944_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b9ac36e4944_14.office check_5b9ac36e4944_14.remit = .yes :=
  seen_iff check_5b9ac36e4944_14 e
example : tests check_5b9ac36e4944_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第十八条（节选）　市、县（市、区）人民政府鼓励企业、高等学校、科研院所及其他组织和个人以符合生态保护的方式，按照市场配置原则利用硒资源，发展硒产业。
明示公共机构与工作事项核对
-/
def check_cb192b0190a6_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "鼓励企业、高等学校、科研院所及其他组织和个人以符合生态保护的方式，按照市场配置原则利用硒资源，发展硒产业", .responsible⟩
theorem rule_cb192b0190a6_18 (e : Evidence) :
    review check_cb192b0190a6_18 e = finding check_cb192b0190a6_18.role true ↔ e.sameCase = true ∧
    e.identity check_cb192b0190a6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb192b0190a6_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb192b0190a6_18.office check_cb192b0190a6_18.remit = .yes :=
  seen_iff check_cb192b0190a6_18 e
example : tests check_cb192b0190a6_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十四条（节选）　市、县（市、区）人民政府鼓励、支持在餐饮、旅游、康养、医疗保健、文艺创作、城市形象等方面培育、创新、发展硒文化，推动硒产业与地方特色文化融合发展。
明示公共机构与工作事项核对
-/
def check_cb192b0190a6_24 : Rule :=
  ⟨"市、县（市、区）人民政府", "鼓励、支持在餐饮、旅游、康养、医疗保健、文艺创作、城市形象等方面培育、创新、发展硒文化，推动硒产业与地方特色文化融合发展", .responsible⟩
theorem rule_cb192b0190a6_24 (e : Evidence) :
    review check_cb192b0190a6_24 e = finding check_cb192b0190a6_24.role true ↔ e.sameCase = true ∧
    e.identity check_cb192b0190a6_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cb192b0190a6_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cb192b0190a6_24.office check_cb192b0190a6_24.remit = .yes :=
  seen_iff check_cb192b0190a6_24 e
example : tests check_cb192b0190a6_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
