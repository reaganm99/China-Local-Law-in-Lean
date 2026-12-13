import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十条（节选）　市、县（市、区）人民政府鼓励有条件的村将经营收入、土地流转、集体经营性建设用地出租出让等集体经济收益，通过法定程序，按照一定比例用于解决本村老年人的养老服务需求。
明示公共机构与工作事项核对
-/
def check_ea2533851d58_40 : Rule :=
  ⟨"市、县（市、区）人民政府", "鼓励有条件的村将经营收入、土地流转、集体经营性建设用地出租出让等集体经济收益，通过法定程序，按照一定比例用于解决本村老年人的养老服务需求", .responsible⟩
theorem rule_ea2533851d58_40 (e : Evidence) :
    review check_ea2533851d58_40 e = finding check_ea2533851d58_40.role true ↔ e.sameCase = true ∧
    e.identity check_ea2533851d58_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea2533851d58_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea2533851d58_40.office check_ea2533851d58_40.remit = .yes :=
  seen_iff check_ea2533851d58_40 e
example : tests check_ea2533851d58_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十二条（节选）　文物行政部门根据文物普查情况，会同国土资源、城乡规划、水利等部门，在埋藏文物丰富的区域依法划定地下（含水下）文物保护区，报本级人民政府核定公布。
明示公共机构与工作事项核对
-/
def check_493a620375db_12 : Rule :=
  ⟨"文物行政部门", "根据文物普查情况，会同国土资源、城乡规划、水利等部门，在埋藏文物丰富的区域依法划定地下（含水下）文物保护区，报本级人民政府核定公布", .responsible⟩
theorem rule_493a620375db_12 (e : Evidence) :
    review check_493a620375db_12 e = finding check_493a620375db_12.role true ↔ e.sameCase = true ∧
    e.identity check_493a620375db_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_493a620375db_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_493a620375db_12.office check_493a620375db_12.remit = .yes :=
  seen_iff check_493a620375db_12 e
example : tests check_493a620375db_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
