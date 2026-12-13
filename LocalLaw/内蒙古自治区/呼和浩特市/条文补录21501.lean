import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十四条（节选）　常务委员会通过的决议、决定，经自治区人民代表大会常务委员会批准的地方性法规，分别交由市人民政府、市监察委员会、市中级人民法院、市人民检察院等国家机关组织实施，并向市人民代表大会常务委员会报告实施情况。
指定承办关系与权限
-/
def check_1e6d29cf4ee6_34 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院等国家机关", "分别交", .responsible⟩
def applies_1e6d29cf4ee6_34 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会通过的决议、决定，经自治区人民代表大会常务委员会批准的地方性法规" && review check_1e6d29cf4ee6_34 e == .carriedOut
theorem rule_1e6d29cf4ee6_34 (s : String → Bool) (e : Evidence) :
    applies_1e6d29cf4ee6_34 s e = true ↔ s "常务委员会通过的决议、决定，经自治区人民代表大会常务委员会批准的地方性法规" = true ∧
    e.sameCase = true ∧ e.identity "市人民政府、市监察委员会、市中级人民法院、市人民检察院等国家机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "分别交" = .yes ∧ e.conditions = .yes ∧ e.action "市人民政府、市监察委员会、市中级人民法院、市人民检察院等国家机关" "分别交" = .yes := by
  unfold applies_1e6d29cf4ee6_34
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1e6d29cf4ee6_34 e
example : tests check_1e6d29cf4ee6_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1e6d29cf4ee6_34 (fun _ => false) e = false := rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十五条（节选）　常务委员会主任主持常务委员会的工作，副主任、秘书长协助主任工作。
协同办理与事项范围
-/
def check_1e6d29cf4ee6_35 : Rule :=
  ⟨"副主任、秘书长", "协助主任工作", .responsible⟩
def applies_1e6d29cf4ee6_35 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会主任主持常务委员会的工作" && review check_1e6d29cf4ee6_35 e == .carriedOut
theorem rule_1e6d29cf4ee6_35 (s : String → Bool) (e : Evidence) :
    applies_1e6d29cf4ee6_35 s e = true ↔ s "常务委员会主任主持常务委员会的工作" = true ∧
    e.sameCase = true ∧ e.identity "副主任、秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助主任工作" = .yes ∧ e.conditions = .yes ∧ e.action "副主任、秘书长" "协助主任工作" = .yes := by
  unfold applies_1e6d29cf4ee6_35
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1e6d29cf4ee6_35 e
example : tests check_1e6d29cf4ee6_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1e6d29cf4ee6_35 (fun _ => false) e = false := rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十九条（节选）　常务委员会秘书长负责处理常务委员会机关的日常工作，副秘书长协助秘书长工作。
职责分配中的具体承办事项
-/
def check_1e6d29cf4ee6_39 : Rule :=
  ⟨"常务委员会秘书长", "负责处理常务委员会机关的日常工作", .responsible⟩
def applies_1e6d29cf4ee6_39 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1e6d29cf4ee6_39 e == .carriedOut
theorem rule_1e6d29cf4ee6_39 (s : String → Bool) (e : Evidence) :
    applies_1e6d29cf4ee6_39 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责处理常务委员会机关的日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会秘书长" "负责处理常务委员会机关的日常工作" = .yes := by
  unfold applies_1e6d29cf4ee6_39
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1e6d29cf4ee6_39 e
example : tests check_1e6d29cf4ee6_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1e6d29cf4ee6_39 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
