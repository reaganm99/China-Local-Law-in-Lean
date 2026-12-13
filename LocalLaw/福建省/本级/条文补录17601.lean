import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第九条（节选）　县级以上人民政府卫生行政部门具体负责在城镇推行社区卫生服务，在居民区内健全卫生服务网点，配备全科医生，开展疾病预防、常见病与多发病的诊治，老年人和残疾人的保健等工作。
同一办理主体的机构身份与职责记录
-/
def check_476a402fd75c_9 : Rule :=
  ⟨"县级以上人民政府卫生行政部门", "在城镇推行社区卫生服务，在居民区内健全卫生服务网点，配备全科医生，开展疾病预防、常见病与多发病的诊治，老年人和残疾人的保健等工作", .responsible⟩
theorem rule_476a402fd75c_9 (e : Evidence) :
    review check_476a402fd75c_9 e = finding check_476a402fd75c_9.role true ↔ e.sameCase = true ∧
    e.identity check_476a402fd75c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_476a402fd75c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_476a402fd75c_9.office check_476a402fd75c_9.remit = .yes :=
  seen_iff check_476a402fd75c_9 e
example : tests check_476a402fd75c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第五条（节选）　县级以上地方人民政府负责管理地震工作的部门或者机构、发展和改革、住房和城乡建设、自然资源、应急管理、教育、卫生健康、公安以及其他有关部门，按照职责分工，各负其责，密切配合，共同做好本行政区域的防震减灾工作。
同一办理主体的机构身份与职责记录
-/
def check_184ed64d7549_5 : Rule :=
  ⟨"县级以上地方人民政府", "管理地震工作的部门或者机构、发展和改革、住房和城乡建设、自然资源、应急管理、教育、卫生健康、公安以及其他有关部门，按照职责分工，各负其责，密切配合，共同做好本行政区域的防震减灾工作", .responsible⟩
theorem rule_184ed64d7549_5 (e : Evidence) :
    review check_184ed64d7549_5 e = finding check_184ed64d7549_5.role true ↔ e.sameCase = true ∧
    e.identity check_184ed64d7549_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_184ed64d7549_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_184ed64d7549_5.office check_184ed64d7549_5.remit = .yes :=
  seen_iff check_184ed64d7549_5 e
example : tests check_184ed64d7549_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
