import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第五十条（节选）　市、县级市（区）人民政府及其有关部门应当根据优化营商环境需要，在研究改革方案或者改革措施时，同步考虑改革涉及的立法问题，及时提出制定或者修改、废止、解释有关地方性法规、规章、行政规范性文件的建议。
机构身份与应办事项记录
-/
def check_2395f509a9ed_50 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", "根据优化营商环境需要，在研究改革方案或者改革措施时，同步考虑改革涉及的立法问题，及时提出制定或者修改、废止、解释有关地方性法规、规章、行政规范性文件的建议", .duty⟩
theorem rule_2395f509a9ed_50 (e : Evidence) :
    review check_2395f509a9ed_50 e = finding check_2395f509a9ed_50.role true ↔ e.sameCase = true ∧
    e.identity check_2395f509a9ed_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2395f509a9ed_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2395f509a9ed_50.office check_2395f509a9ed_50.remit = .yes :=
  seen_iff check_2395f509a9ed_50 e
example : tests check_2395f509a9ed_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第十四条（节选）　市、县级市（区）人民政府应当推进公交专用道建设，逐步形成公交专用道网络体系，改善公共汽车客运通达性和便捷性。
机构身份与应办事项记录
-/
def check_b348a4d7de94_14 : Rule :=
  ⟨"市、县级市（区）人民政府", "推进公交专用道建设，逐步形成公交专用道网络体系，改善公共汽车客运通达性和便捷性", .duty⟩
theorem rule_b348a4d7de94_14 (e : Evidence) :
    review check_b348a4d7de94_14 e = finding check_b348a4d7de94_14.role true ↔ e.sameCase = true ∧
    e.identity check_b348a4d7de94_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b348a4d7de94_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b348a4d7de94_14.office check_b348a4d7de94_14.remit = .yes :=
  seen_iff check_b348a4d7de94_14 e
example : tests check_b348a4d7de94_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当推动长三角区域毗邻城市公共汽车客运一体化协同发展，建立全方位、多层次、常态化的交流协作机制，在优惠政策、补贴机制、场站规划、服务规范等方面统筹考虑，扩大受益覆盖面，优化公共汽车客运服务。
机构身份与应办事项记录
-/
def check_b348a4d7de94_22 : Rule :=
  ⟨"市、县级市（区）人民政府", "推动长三角区域毗邻城市公共汽车客运一体化协同发展，建立全方位、多层次、常态化的交流协作机制，在优惠政策、补贴机制、场站规划、服务规范等方面统筹考虑，扩大受益覆盖面，优化公共汽车客运服务", .duty⟩
theorem rule_b348a4d7de94_22 (e : Evidence) :
    review check_b348a4d7de94_22 e = finding check_b348a4d7de94_22.role true ↔ e.sameCase = true ∧
    e.identity check_b348a4d7de94_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b348a4d7de94_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b348a4d7de94_22.office check_b348a4d7de94_22.remit = .yes :=
  seen_iff check_b348a4d7de94_22 e
example : tests check_b348a4d7de94_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
