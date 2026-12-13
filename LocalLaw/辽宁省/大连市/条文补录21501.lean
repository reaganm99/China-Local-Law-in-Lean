import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十条（节选）　秘书处在秘书长领导下开展工作，副秘书长协助秘书长工作。
协同办理与事项范围
-/
def check_212099df0f53_20 : Rule :=
  ⟨"副秘书长", "协助秘书长工作", .responsible⟩
def applies_212099df0f53_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "秘书处在秘书长领导下开展工作" && review check_212099df0f53_20 e == .carriedOut
theorem rule_212099df0f53_20 (s : String → Bool) (e : Evidence) :
    applies_212099df0f53_20 s e = true ↔ s "秘书处在秘书长领导下开展工作" = true ∧
    e.sameCase = true ∧ e.identity "副秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助秘书长工作" = .yes ∧ e.conditions = .yes ∧ e.action "副秘书长" "协助秘书长工作" = .yes := by
  unfold applies_212099df0f53_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_212099df0f53_20 e
example : tests check_212099df0f53_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_212099df0f53_20 (fun _ => false) e = false := rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第五条（节选）　市及区（市）、县人民政府教育督导机构，代表本级人民政府履行教育督导职责，业务上接受上级教育督导机构的指导。
职责分配中的具体承办事项
-/
def check_d7e5847b1a5c_5 : Rule :=
  ⟨"代表本级人民政府", "履行教育督导职责", .responsible⟩
def applies_d7e5847b1a5c_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "市及区（市）、县人民政府教育督导机构" && review check_d7e5847b1a5c_5 e == .carriedOut
theorem rule_d7e5847b1a5c_5 (s : String → Bool) (e : Evidence) :
    applies_d7e5847b1a5c_5 s e = true ↔ s "市及区（市）、县人民政府教育督导机构" = true ∧
    e.sameCase = true ∧ e.identity "代表本级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行教育督导职责" = .yes ∧ e.conditions = .yes ∧ e.action "代表本级人民政府" "履行教育督导职责" = .yes := by
  unfold applies_d7e5847b1a5c_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d7e5847b1a5c_5 e
example : tests check_d7e5847b1a5c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d7e5847b1a5c_5 (fun _ => false) e = false := rfl

/- 《大连金石滩国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133
原文节选
第十条（节选）　管委会负责组织协调驻区公安、海警、综合执法、文化和旅游、市场监管、交通、海洋发展、海事等主管部门和机构，依法对度假区旅游市场和旅游服务质量进行监督检查。
职责分配中的具体承办事项
-/
def check_457948a6f076_10 : Rule :=
  ⟨"管委会", "负责组织协调驻区公安、海警、综合执法、文化和旅游、市场监管、交通、海洋发展、海事等主管部门和机构", .responsible⟩
def applies_457948a6f076_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_457948a6f076_10 e == .carriedOut
theorem rule_457948a6f076_10 (s : String → Bool) (e : Evidence) :
    applies_457948a6f076_10 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责组织协调驻区公安、海警、综合执法、文化和旅游、市场监管、交通、海洋发展、海事等主管部门和机构" = .yes ∧ e.conditions = .yes ∧ e.action "管委会" "负责组织协调驻区公安、海警、综合执法、文化和旅游、市场监管、交通、海洋发展、海事等主管部门和机构" = .yes := by
  unfold applies_457948a6f076_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_457948a6f076_10 e
example : tests check_457948a6f076_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_457948a6f076_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
