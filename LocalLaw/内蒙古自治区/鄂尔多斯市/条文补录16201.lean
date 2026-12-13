import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第四条（节选）　市、旗区人民政府负责本行政区域内的居民住宅区消防安全管理工作，将居民住宅区消防安全管理工作纳入本级国民经济和社会发展计划，保障消防安全工作与经济社会发展相适应，所需经费列入本级财政预算，督促本级人民政府有关部门和下级人民政府履行居民住宅区消防安全管理职责。
分句明示机构与承办事项
-/
def check_15495d608bd7_4 : Rule :=
  ⟨"市、旗区人民政府", "负责本行政区域内的居民住宅区消防安全管理工作，将居民住宅区消防安全管理工作纳入本级国民经济和社会发展计划，保障消防安全工作与经济社会发展相适应，所需经费列入本级财政预算，督促本级人民政府有关部门和下级人民政府履行居民住宅区消防安全管理职责", .responsible⟩
theorem rule_15495d608bd7_4 (e : Evidence) :
    review check_15495d608bd7_4 e = finding check_15495d608bd7_4.role true ↔ e.sameCase = true ∧
    e.identity check_15495d608bd7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_15495d608bd7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_15495d608bd7_4.office check_15495d608bd7_4.remit = .yes :=
  seen_iff check_15495d608bd7_4 e
example : tests check_15495d608bd7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第四十一条（节选）　市、旗区人民政府自然资源主管部门联合有关主管部门按照“双随机一公开”的方式，对已列入绿色矿山名录的矿山企业进行检查，检查结果向社会公告。
分句明示机构与承办事项
-/
def check_4a2dd4f781f3_41 : Rule :=
  ⟨"市、旗区人民政府自然资源主管部门联合有关主管部门", "按照“双随机一公开”的方式，对已列入绿色矿山名录的矿山企业进行检查，检查结果向社会公告", .responsible⟩
theorem rule_4a2dd4f781f3_41 (e : Evidence) :
    review check_4a2dd4f781f3_41 e = finding check_4a2dd4f781f3_41.role true ↔ e.sameCase = true ∧
    e.identity check_4a2dd4f781f3_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a2dd4f781f3_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a2dd4f781f3_41.office check_4a2dd4f781f3_41.remit = .yes :=
  seen_iff check_4a2dd4f781f3_41 e
example : tests check_4a2dd4f781f3_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
