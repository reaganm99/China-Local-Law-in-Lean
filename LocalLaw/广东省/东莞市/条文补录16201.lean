import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第五条（节选）　城市管理综合执法部门负责查处影响城市公共场所市容和环境卫生的违法养犬行为。
分句明示机构与承办事项
-/
def check_f7977615917f_5 : Rule :=
  ⟨"城市管理综合执法部门", "负责查处影响城市公共场所市容和环境卫生的违法养犬行为", .responsible⟩
theorem rule_f7977615917f_5 (e : Evidence) :
    review check_f7977615917f_5 e = finding check_f7977615917f_5.role true ↔ e.sameCase = true ∧
    e.identity check_f7977615917f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f7977615917f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f7977615917f_5.office check_f7977615917f_5.remit = .yes :=
  seen_iff check_f7977615917f_5 e
example : tests check_f7977615917f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十三条（节选）　海事管理机构负责对船舶及其有关作业污染饮用水源水质的活动实施监督管理。
分句明示机构与承办事项
-/
def check_9e981f3d65a4_13 : Rule :=
  ⟨"海事管理机构", "负责对船舶及其有关作业污染饮用水源水质的活动实施监督管理", .responsible⟩
theorem rule_9e981f3d65a4_13 (e : Evidence) :
    review check_9e981f3d65a4_13 e = finding check_9e981f3d65a4_13.role true ↔ e.sameCase = true ∧
    e.identity check_9e981f3d65a4_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e981f3d65a4_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e981f3d65a4_13.office check_9e981f3d65a4_13.remit = .yes :=
  seen_iff check_9e981f3d65a4_13 e
example : tests check_9e981f3d65a4_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第十五条（节选）　村民委员会、居民委员会协助饮用水源所在地镇人民政府（街道办事处）开展水源水质保护工作。
分句明示机构与承办事项
-/
def check_9e981f3d65a4_15 : Rule :=
  ⟨"村民委员会、居民委员会", "协助饮用水源所在地镇人民政府（街道办事处）开展水源水质保护工作", .responsible⟩
theorem rule_9e981f3d65a4_15 (e : Evidence) :
    review check_9e981f3d65a4_15 e = finding check_9e981f3d65a4_15.role true ↔ e.sameCase = true ∧
    e.identity check_9e981f3d65a4_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e981f3d65a4_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e981f3d65a4_15.office check_9e981f3d65a4_15.remit = .yes :=
  seen_iff check_9e981f3d65a4_15 e
example : tests check_9e981f3d65a4_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
