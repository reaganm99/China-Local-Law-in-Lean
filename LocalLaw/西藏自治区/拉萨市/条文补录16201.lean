import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第五条（节选）　财政部门负责保障养犬管理工作所需经费，并将该项目经费列入部门年度预算。
分句明示机构与承办事项
-/
def check_d62ee5de5ed7_5 : Rule :=
  ⟨"财政部门", "负责保障养犬管理工作所需经费，并将该项目经费列入部门年度预算", .responsible⟩
theorem rule_d62ee5de5ed7_5 (e : Evidence) :
    review check_d62ee5de5ed7_5 e = finding check_d62ee5de5ed7_5.role true ↔ e.sameCase = true ∧
    e.identity check_d62ee5de5ed7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d62ee5de5ed7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d62ee5de5ed7_5.office check_d62ee5de5ed7_5.remit = .yes :=
  seen_iff check_d62ee5de5ed7_5 e
example : tests check_d62ee5de5ed7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第九条（节选）　村民委员会、居民委员会协助乡镇人民政府、街道办事处开展网格化服务管理工作，组织动员村民、居民参与网格化服务管理工作。
分句明示机构与承办事项
-/
def check_03d3aea62d63_9 : Rule :=
  ⟨"村民委员会、居民委员会", "协助乡镇人民政府、街道办事处开展网格化服务管理工作，组织动员村民、居民参与网格化服务管理工作", .responsible⟩
theorem rule_03d3aea62d63_9 (e : Evidence) :
    review check_03d3aea62d63_9 e = finding check_03d3aea62d63_9.role true ↔ e.sameCase = true ∧
    e.identity check_03d3aea62d63_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03d3aea62d63_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03d3aea62d63_9.office check_03d3aea62d63_9.remit = .yes :=
  seen_iff check_03d3aea62d63_9 e
example : tests check_03d3aea62d63_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
