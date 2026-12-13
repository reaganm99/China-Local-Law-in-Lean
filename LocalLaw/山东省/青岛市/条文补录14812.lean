import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第四条（节选）　市、区（市）人民政府价格主管部门负责本行政区域内的价格工作。
机构身份与职责记录
-/
def check_236e3f1c5b66_4 : Rule :=
  ⟨"市、区（市）人民政府价格主管部门", "本行政区域内的价格工作", .responsible⟩
theorem rule_236e3f1c5b66_4 (e : Evidence) :
    review check_236e3f1c5b66_4 e = finding check_236e3f1c5b66_4.role true ↔ e.sameCase = true ∧
    e.identity check_236e3f1c5b66_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_236e3f1c5b66_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_236e3f1c5b66_4.office check_236e3f1c5b66_4.remit = .yes :=
  seen_iff check_236e3f1c5b66_4 e
example : tests check_236e3f1c5b66_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十一条（节选）　价格主管部门可以根据单位和个人的申请，对相关商品和服务价格进行价格认定。
机构身份与可选事项记录
-/
def check_236e3f1c5b66_11 : Rule :=
  ⟨"价格主管部门", "根据单位和个人的申请，对相关商品和服务价格进行价格认定", .permission⟩
theorem rule_236e3f1c5b66_11 (e : Evidence) :
    review check_236e3f1c5b66_11 e = finding check_236e3f1c5b66_11.role true ↔ e.sameCase = true ∧
    e.identity check_236e3f1c5b66_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_236e3f1c5b66_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_236e3f1c5b66_11.office check_236e3f1c5b66_11.remit = .yes :=
  seen_iff check_236e3f1c5b66_11 e
example : tests check_236e3f1c5b66_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十四条（节选）　市、区（市）人民政府应当组织推动老年宜居社区建设，扶持与老年人日常生活密切相关的公共服务设施和老年人家庭设施的无障碍改造。
机构身份与应办事项记录
-/
def check_ad080f2d3d6f_14 : Rule :=
  ⟨"市、区（市）人民政府", "组织推动老年宜居社区建设，扶持与老年人日常生活密切相关的公共服务设施和老年人家庭设施的无障碍改造", .duty⟩
theorem rule_ad080f2d3d6f_14 (e : Evidence) :
    review check_ad080f2d3d6f_14 e = finding check_ad080f2d3d6f_14.role true ↔ e.sameCase = true ∧
    e.identity check_ad080f2d3d6f_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad080f2d3d6f_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad080f2d3d6f_14.office check_ad080f2d3d6f_14.remit = .yes :=
  seen_iff check_ad080f2d3d6f_14 e
example : tests check_ad080f2d3d6f_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第四条（节选）　各部门、各单位应当根据有关规定，加强应缴公物管理，建立健全应缴公物处理的有关制度。
机构身份与应办事项记录
-/
def check_d24206c59446_4 : Rule :=
  ⟨"各部门、各单位", "根据有关规定，加强应缴公物管理，建立健全应缴公物处理的有关制度", .duty⟩
theorem rule_d24206c59446_4 (e : Evidence) :
    review check_d24206c59446_4 e = finding check_d24206c59446_4.role true ↔ e.sameCase = true ∧
    e.identity check_d24206c59446_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d24206c59446_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d24206c59446_4.office check_d24206c59446_4.remit = .yes :=
  seen_iff check_d24206c59446_4 e
example : tests check_d24206c59446_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十八条（节选）　市、区（市）人民政府和有关单位应当对优秀志愿服务组织、志愿者和支持志愿服务有突出贡献的组织、个人给予表彰。
机构身份与应办事项记录
-/
def check_7c01f934b1eb_28 : Rule :=
  ⟨"市、区（市）人民政府和有关单位", "对优秀志愿服务组织、志愿者和支持志愿服务有突出贡献的组织、个人给予表彰", .duty⟩
theorem rule_7c01f934b1eb_28 (e : Evidence) :
    review check_7c01f934b1eb_28 e = finding check_7c01f934b1eb_28.role true ↔ e.sameCase = true ∧
    e.identity check_7c01f934b1eb_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c01f934b1eb_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c01f934b1eb_28.office check_7c01f934b1eb_28.remit = .yes :=
  seen_iff check_7c01f934b1eb_28 e
example : tests check_7c01f934b1eb_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
