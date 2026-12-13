import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第六条（节选）　牡丹江市、宁安市文化（文物）行政部门协助省文化（文物）行政部门做好渤海上京遗址保护的业务指导和监督工作。
分句明示机构与承办事项
-/
def check_65200513a5f1_6 : Rule :=
  ⟨"牡丹江市、宁安市文化（文物）行政部门", "协助省文化（文物）行政部门做好渤海上京遗址保护的业务指导和监督工作", .responsible⟩
theorem rule_65200513a5f1_6 (e : Evidence) :
    review check_65200513a5f1_6 e = finding check_65200513a5f1_6.role true ↔ e.sameCase = true ∧
    e.identity check_65200513a5f1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65200513a5f1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65200513a5f1_6.office check_65200513a5f1_6.remit = .yes :=
  seen_iff check_65200513a5f1_6 e
example : tests check_65200513a5f1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第二十条（节选）　县级以上地方总工会会同县级以上人民政府人力资源和社会保障、卫生健康、医疗保障等部门以及妇女组织建立女职工劳动保护联席会议制度，解决女职工劳动保护中的重大问题。
分句明示机构与承办事项
-/
def check_5fdd8cd342ff_20 : Rule :=
  ⟨"县级以上地方总工会", "会同县级以上人民政府人力资源和社会保障、卫生健康、医疗保障等部门以及妇女组织建立女职工劳动保护联席会议制度，解决女职工劳动保护中的重大问题", .responsible⟩
theorem rule_5fdd8cd342ff_20 (e : Evidence) :
    review check_5fdd8cd342ff_20 e = finding check_5fdd8cd342ff_20.role true ↔ e.sameCase = true ∧
    e.identity check_5fdd8cd342ff_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fdd8cd342ff_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fdd8cd342ff_20.office check_5fdd8cd342ff_20.remit = .yes :=
  seen_iff check_5fdd8cd342ff_20 e
example : tests check_5fdd8cd342ff_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第六条（节选）　县级以上林业主管部门负责本辖区森林防火的监督和管理工作，承担本级森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_ca5fde6b4452_6 : Rule :=
  ⟨"县级以上林业主管部门", "负责本辖区森林防火的监督和管理工作，承担本级森林防火指挥机构的日常工作", .responsible⟩
theorem rule_ca5fde6b4452_6 (e : Evidence) :
    review check_ca5fde6b4452_6 e = finding check_ca5fde6b4452_6.role true ↔ e.sameCase = true ∧
    e.identity check_ca5fde6b4452_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca5fde6b4452_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca5fde6b4452_6.office check_ca5fde6b4452_6.remit = .yes :=
  seen_iff check_ca5fde6b4452_6 e
example : tests check_ca5fde6b4452_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第七条（节选）　省水上搜救指挥中心负责统一组织、协调和指挥全省的水上搜寻救助工作。
分句明示机构与承办事项
-/
def check_918676760e8d_7 : Rule :=
  ⟨"省水上搜救指挥中心", "负责统一组织、协调和指挥全省的水上搜寻救助工作", .responsible⟩
theorem rule_918676760e8d_7 (e : Evidence) :
    review check_918676760e8d_7 e = finding check_918676760e8d_7.role true ↔ e.sameCase = true ∧
    e.identity check_918676760e8d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_918676760e8d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_918676760e8d_7.office check_918676760e8d_7.remit = .yes :=
  seen_iff check_918676760e8d_7 e
example : tests check_918676760e8d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
