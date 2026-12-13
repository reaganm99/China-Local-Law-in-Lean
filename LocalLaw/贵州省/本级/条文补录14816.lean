import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十九条（节选）　企业工会有权组织职工和职工代表大会代表对企业公开的事项进行监督，提出意见和建议，并及时反馈给企业事务公开主要责任人。
机构身份与权利行使记录
-/
def check_4217b32fbe9f_29 : Rule :=
  ⟨"企业工会", "组织职工和职工代表大会代表对企业公开的事项进行监督，提出意见和建议，并及时反馈给企业事务公开主要责任人", .entitlement⟩
theorem rule_4217b32fbe9f_29 (e : Evidence) :
    review check_4217b32fbe9f_29 e = finding check_4217b32fbe9f_29.role true ↔ e.sameCase = true ∧
    e.identity check_4217b32fbe9f_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4217b32fbe9f_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4217b32fbe9f_29.office check_4217b32fbe9f_29.remit = .yes :=
  seen_iff check_4217b32fbe9f_29 e
example : tests check_4217b32fbe9f_29 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第八条（节选）　县级以上人民政府及其有关部门可以结合实际情况，在法治框架内积极探索优化营商环境具体措施。
机构身份与可选事项记录
-/
def check_dfdc5c01499e_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "结合实际情况，在法治框架内积极探索优化营商环境具体措施", .permission⟩
theorem rule_dfdc5c01499e_8 (e : Evidence) :
    review check_dfdc5c01499e_8 e = finding check_dfdc5c01499e_8.role true ↔ e.sameCase = true ∧
    e.identity check_dfdc5c01499e_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dfdc5c01499e_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dfdc5c01499e_8.office check_dfdc5c01499e_8.remit = .yes :=
  seen_iff check_dfdc5c01499e_8 e
example : tests check_dfdc5c01499e_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十七条（节选）　公民、法人和其他组织可以依法参与和监督生态环境保护工作，通过电话、信函、传真、网络等方式向生态环境主管部门和其他负有生态环境保护监督管理职责的部门提出意见和建议。
机构身份与可选事项记录
-/
def check_99ecb89ee271_57 : Rule :=
  ⟨"公民、法人和其他组织", "依法参与和监督生态环境保护工作，通过电话、信函、传真、网络等方式向生态环境主管部门和其他负有生态环境保护监督管理职责的部门提出意见和建议", .permission⟩
theorem rule_99ecb89ee271_57 (e : Evidence) :
    review check_99ecb89ee271_57 e = finding check_99ecb89ee271_57.role true ↔ e.sameCase = true ∧
    e.identity check_99ecb89ee271_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99ecb89ee271_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99ecb89ee271_57.office check_99ecb89ee271_57.remit = .yes :=
  seen_iff check_99ecb89ee271_57 e
example : tests check_99ecb89ee271_57 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第四条（节选）　省人民政府交通运输主管部门负责全省高速公路管理工作并具体行使行政许可等有关行政管理职能，其所属的高速公路管理机构具体承担全省高速公路路政管理、联网收费管理和履行对高速公路经营服务活动的行业监督管理职责。
机构身份与职责记录
-/
def check_286b61528f3a_4 : Rule :=
  ⟨"省人民政府交通运输主管部门", "全省高速公路管理工作并具体行使行政许可等有关行政管理职能，其所属的高速公路管理机构具体承担全省高速公路路政管理、联网收费管理和履行对高速公路经营服务活动的行业监督管理职责", .responsible⟩
theorem rule_286b61528f3a_4 (e : Evidence) :
    review check_286b61528f3a_4 e = finding check_286b61528f3a_4.role true ↔ e.sameCase = true ∧
    e.identity check_286b61528f3a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_286b61528f3a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_286b61528f3a_4.office check_286b61528f3a_4.remit = .yes :=
  seen_iff check_286b61528f3a_4 e
example : tests check_286b61528f3a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
