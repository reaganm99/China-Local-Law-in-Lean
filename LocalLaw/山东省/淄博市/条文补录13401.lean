import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十六条（节选）　农业农村、自然资源和规划、生态环境、文化和旅游部门应当结合乡村振兴战略，统筹乡村规划建设与生态环境保护，优化农业产业布局，发展生态农业、休闲农业、多样化种植养殖等乡村产业，培育乡村经济新业态。
机构身份与应办事项记录
-/
def check_4e77e667146b_26 : Rule :=
  ⟨"农业农村、自然资源和规划、生态环境、文化和旅游部门", "结合乡村振兴战略，统筹乡村规划建设与生态环境保护，优化农业产业布局，发展生态农业、休闲农业、多样化种植养殖等乡村产业，培育乡村经济新业态", .duty⟩
theorem rule_4e77e667146b_26 (e : Evidence) :
    review check_4e77e667146b_26 e = finding check_4e77e667146b_26.role true ↔ e.sameCase = true ∧
    e.identity check_4e77e667146b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4e77e667146b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4e77e667146b_26.office check_4e77e667146b_26.remit = .yes :=
  seen_iff check_4e77e667146b_26 e
example : tests check_4e77e667146b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第七条（节选）　镇人民政府、街道办事处负责组织实施本辖区内的居家养老服务工作，整合各类养老服务资源，促进服务需求和供给对接，加强养老服务设施运营管理，协助有关部门开展养老服务组织监督管理，指导村民委员会、居民委员会开展居家养老服务工作。
机构身份与职责记录
-/
def check_027ede070cb1_7 : Rule :=
  ⟨"镇人民政府、街道办事处", "组织实施本辖区内的居家养老服务工作，整合各类养老服务资源，促进服务需求和供给对接，加强养老服务设施运营管理，协助有关部门开展养老服务组织监督管理，指导村民委员会、居民委员会开展居家养老服务工作", .responsible⟩
theorem rule_027ede070cb1_7 (e : Evidence) :
    review check_027ede070cb1_7 e = finding check_027ede070cb1_7.role true ↔ e.sameCase = true ∧
    e.identity check_027ede070cb1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_027ede070cb1_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_027ede070cb1_7.office check_027ede070cb1_7.remit = .yes :=
  seen_iff check_027ede070cb1_7 e
example : tests check_027ede070cb1_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
