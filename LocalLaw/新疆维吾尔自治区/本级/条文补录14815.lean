import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四条（节选）　县（市）以上工商行政管理部门负责商品交易市场的监督管理，其派出机构根据自治区工商行政管理部门规定的权限负责商品交易市场有关的监督管理工作。
机构身份与职责记录
-/
def check_d1a373923578_4 : Rule :=
  ⟨"县（市）以上工商行政管理部门", "商品交易市场的监督管理，其派出机构根据自治区工商行政管理部门规定的权限负责商品交易市场有关的监督管理工作", .responsible⟩
theorem rule_d1a373923578_4 (e : Evidence) :
    review check_d1a373923578_4 e = finding check_d1a373923578_4.role true ↔ e.sameCase = true ∧
    e.identity check_d1a373923578_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1a373923578_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1a373923578_4.office check_d1a373923578_4.remit = .yes :=
  seen_iff check_d1a373923578_4 e
example : tests check_d1a373923578_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十七条（节选）　专业运输单位的法定代表人或者负责人负责本单位道路交通安全工作，应配备专、兼职交通安全工作机构或人员，切实履行道路交通安全责任制。
机构身份与职责记录
-/
def check_bed1f4886268_47 : Rule :=
  ⟨"专业运输单位的法定代表人或者负责人", "本单位道路交通安全工作，应配备专、兼职交通安全工作机构或人员，切实履行道路交通安全责任制", .responsible⟩
theorem rule_bed1f4886268_47 (e : Evidence) :
    review check_bed1f4886268_47 e = finding check_bed1f4886268_47.role true ↔ e.sameCase = true ∧
    e.identity check_bed1f4886268_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed1f4886268_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed1f4886268_47.office check_bed1f4886268_47.remit = .yes :=
  seen_iff check_bed1f4886268_47 e
example : tests check_bed1f4886268_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
