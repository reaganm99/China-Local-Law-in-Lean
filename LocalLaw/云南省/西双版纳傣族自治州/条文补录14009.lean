import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第五条（节选）　各级人民政府应当建立政府投入、村集体经济支持、村（居）民自筹、产生者付费、社会资金参与的乡村清洁经费多元投入机制。
机构身份与应办事项记录
-/
def check_7444f6a4f3d9_5 : Rule :=
  ⟨"各级人民政府", "建立政府投入、村集体经济支持、村（居）民自筹、产生者付费、社会资金参与的乡村清洁经费多元投入机制", .duty⟩
theorem rule_7444f6a4f3d9_5 (e : Evidence) :
    review check_7444f6a4f3d9_5 e = finding check_7444f6a4f3d9_5.role true ↔ e.sameCase = true ∧
    e.identity check_7444f6a4f3d9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7444f6a4f3d9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7444f6a4f3d9_5.office check_7444f6a4f3d9_5.remit = .yes :=
  seen_iff check_7444f6a4f3d9_5 e
example : tests check_7444f6a4f3d9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第十九条（节选）　各级人民政府、街道办事处、农场社区管委会、村（居）民委员会及有关部门应当加强乡村清洁工作的宣传教育，增强村（居）民垃圾减量、分类、回收利用和无害化处理等意识，引导村（居）民主动参与乡村清洁活动，倡导绿色、低碳、环保的生活方式。
机构身份与应办事项记录
-/
def check_7444f6a4f3d9_19 : Rule :=
  ⟨"各级人民政府、街道办事处、农场社区管委会、村（居）民委员会及有关部门", "加强乡村清洁工作的宣传教育，增强村（居）民垃圾减量、分类、回收利用和无害化处理等意识，引导村（居）民主动参与乡村清洁活动，倡导绿色、低碳、环保的生活方式", .duty⟩
theorem rule_7444f6a4f3d9_19 (e : Evidence) :
    review check_7444f6a4f3d9_19 e = finding check_7444f6a4f3d9_19.role true ↔ e.sameCase = true ∧
    e.identity check_7444f6a4f3d9_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7444f6a4f3d9_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7444f6a4f3d9_19.office check_7444f6a4f3d9_19.remit = .yes :=
  seen_iff check_7444f6a4f3d9_19 e
example : tests check_7444f6a4f3d9_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
