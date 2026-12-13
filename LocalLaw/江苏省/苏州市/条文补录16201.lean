import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第四条（节选）　县级市（区）公路管理机构履行县道的监督管理职责。
分句明示机构与承办事项
-/
def check_730129860432_4 : Rule :=
  ⟨"县级市（区）公路管理机构", "履行县道的监督管理职责", .responsible⟩
theorem rule_730129860432_4 (e : Evidence) :
    review check_730129860432_4 e = finding check_730129860432_4.role true ↔ e.sameCase = true ∧
    e.identity check_730129860432_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_730129860432_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_730129860432_4.office check_730129860432_4.remit = .yes :=
  seen_iff check_730129860432_4 e
example : tests check_730129860432_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第五条（节选）　城市管理部门负责对街面流动售犬和养犬影响市容、污染环境行为的查处。
分句明示机构与承办事项
-/
def check_62377885dc7e_5 : Rule :=
  ⟨"城市管理部门", "负责对街面流动售犬和养犬影响市容、污染环境行为的查处", .responsible⟩
theorem rule_62377885dc7e_5 (e : Evidence) :
    review check_62377885dc7e_5 e = finding check_62377885dc7e_5.role true ↔ e.sameCase = true ∧
    e.identity check_62377885dc7e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62377885dc7e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62377885dc7e_5.office check_62377885dc7e_5.remit = .yes :=
  seen_iff check_62377885dc7e_5 e
example : tests check_62377885dc7e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第六条（节选）　镇人民政府、街道办事处协助地名主管部门做好地名管理工作。
分句明示机构与承办事项
-/
def check_6990b51241d3_6 : Rule :=
  ⟨"镇人民政府、街道办事处", "协助地名主管部门做好地名管理工作", .responsible⟩
theorem rule_6990b51241d3_6 (e : Evidence) :
    review check_6990b51241d3_6 e = finding check_6990b51241d3_6.role true ↔ e.sameCase = true ∧
    e.identity check_6990b51241d3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6990b51241d3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6990b51241d3_6.office check_6990b51241d3_6.remit = .yes :=
  seen_iff check_6990b51241d3_6 e
example : tests check_6990b51241d3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第七条（节选）　教育督导机构在本级人民政府领导下，对本级人民政府有关部门、下级人民政府、本行政区域管辖的各级各类学校和其他教育机构，依法独立行使教育督导职能。
分句明示机构与承办事项
-/
def check_841d0bc83b42_7 : Rule :=
  ⟨"教育督导机构在本级人民政府", "领导下，对本级人民政府有关部门、下级人民政府、本行政区域管辖的各级各类学校和其他教育机构，依法独立行使教育督导职能", .responsible⟩
theorem rule_841d0bc83b42_7 (e : Evidence) :
    review check_841d0bc83b42_7 e = finding check_841d0bc83b42_7.role true ↔ e.sameCase = true ∧
    e.identity check_841d0bc83b42_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_841d0bc83b42_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_841d0bc83b42_7.office check_841d0bc83b42_7.remit = .yes :=
  seen_iff check_841d0bc83b42_7 e
example : tests check_841d0bc83b42_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第八条（节选）　居民委员会、村民委员会协助做好生活垃圾分类管理的宣传、指导工作，配合镇人民政府、街道办事处组织、动员、督促辖区内单位和个人开展生活垃圾分类投放工作。
分句明示机构与承办事项
-/
def check_bf401be61809_8 : Rule :=
  ⟨"居民委员会、村民委员会", "协助做好生活垃圾分类管理的宣传、指导工作，配合镇人民政府、街道办事处组织、动员、督促辖区内单位和个人开展生活垃圾分类投放工作", .responsible⟩
theorem rule_bf401be61809_8 (e : Evidence) :
    review check_bf401be61809_8 e = finding check_bf401be61809_8.role true ↔ e.sameCase = true ∧
    e.identity check_bf401be61809_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf401be61809_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf401be61809_8.office check_bf401be61809_8.remit = .yes :=
  seen_iff check_bf401be61809_8 e
example : tests check_bf401be61809_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
