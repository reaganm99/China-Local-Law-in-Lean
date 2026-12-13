import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市人民代表大会及其常务委员会建立协同立法工作机制，协同制定地方性法规、法规性决定，在本行政区域或者有关区域内实施。
机构身份与可选事项记录
-/
def check_03071e0ac407_73 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "根据区域协调发展的需要，与其他设区的市人民代表大会及其常务委员会建立协同立法工作机制，协同制定地方性法规、法规性决定，在本行政区域或者有关区域内实施", .permission⟩
theorem rule_03071e0ac407_73 (e : Evidence) :
    review check_03071e0ac407_73 e = finding check_03071e0ac407_73.role true ↔ e.sameCase = true ∧
    e.identity check_03071e0ac407_73.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03071e0ac407_73.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03071e0ac407_73.office check_03071e0ac407_73.remit = .yes :=
  seen_iff check_03071e0ac407_73 e
example : tests check_03071e0ac407_73 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十七条（节选）　市、县（区）人民政府应当开发和培育工艺美术产品市场，发展“互联网+”网络贸易体系，推介本市工艺美术产品。
机构身份与应办事项记录
-/
def check_bf899bf67042_17 : Rule :=
  ⟨"市、县（区）人民政府", "开发和培育工艺美术产品市场，发展“互联网+”网络贸易体系，推介本市工艺美术产品", .duty⟩
theorem rule_bf899bf67042_17 (e : Evidence) :
    review check_bf899bf67042_17 e = finding check_bf899bf67042_17.role true ↔ e.sameCase = true ∧
    e.identity check_bf899bf67042_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf899bf67042_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf899bf67042_17.office check_bf899bf67042_17.remit = .yes :=
  seen_iff check_bf899bf67042_17 e
example : tests check_bf899bf67042_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
