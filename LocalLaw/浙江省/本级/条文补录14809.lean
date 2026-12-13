import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十四条（节选）　县（市、区）人民政府应当组织建立秸秆收集、贮存、运输、处置和综合利用服务体系，采取财政补贴、技术指导等措施，支持农村集体经济组织、农民专业合作经济组织、企业等开展秸秆收集、贮存、运输、处置和综合利用服务。
机构身份与应办事项记录
-/
def check_54f0da2e9810_44 : Rule :=
  ⟨"县（市、区）人民政府", "组织建立秸秆收集、贮存、运输、处置和综合利用服务体系，采取财政补贴、技术指导等措施，支持农村集体经济组织、农民专业合作经济组织、企业等开展秸秆收集、贮存、运输、处置和综合利用服务", .duty⟩
theorem rule_54f0da2e9810_44 (e : Evidence) :
    review check_54f0da2e9810_44 e = finding check_54f0da2e9810_44.role true ↔ e.sameCase = true ∧
    e.identity check_54f0da2e9810_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54f0da2e9810_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54f0da2e9810_44.office check_54f0da2e9810_44.remit = .yes :=
  seen_iff check_54f0da2e9810_44 e
example : tests check_54f0da2e9810_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十六条（节选）　设区的市人民政府可以根据指导目录，结合本地区实际情况细化分类类别。
机构身份与可选事项记录
-/
def check_8356279fe0f8_26 : Rule :=
  ⟨"设区的市人民政府", "根据指导目录，结合本地区实际情况细化分类类别", .permission⟩
theorem rule_8356279fe0f8_26 (e : Evidence) :
    review check_8356279fe0f8_26 e = finding check_8356279fe0f8_26.role true ↔ e.sameCase = true ∧
    e.identity check_8356279fe0f8_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8356279fe0f8_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8356279fe0f8_26.office check_8356279fe0f8_26.remit = .yes :=
  seen_iff check_8356279fe0f8_26 e
example : tests check_8356279fe0f8_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
