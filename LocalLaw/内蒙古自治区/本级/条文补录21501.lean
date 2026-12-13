import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十五条（节选）　常务委员会主任主持常务委员会的工作，副主任、秘书长协助主任工作。
协同办理与事项范围
-/
def check_3f6593e7d9cb_35 : Rule :=
  ⟨"副主任、秘书长", "协助主任工作", .responsible⟩
def applies_3f6593e7d9cb_35 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会主任主持常务委员会的工作" && review check_3f6593e7d9cb_35 e == .carriedOut
theorem rule_3f6593e7d9cb_35 (s : String → Bool) (e : Evidence) :
    applies_3f6593e7d9cb_35 s e = true ↔ s "常务委员会主任主持常务委员会的工作" = true ∧
    e.sameCase = true ∧ e.identity "副主任、秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助主任工作" = .yes ∧ e.conditions = .yes ∧ e.action "副主任、秘书长" "协助主任工作" = .yes := by
  unfold applies_3f6593e7d9cb_35
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3f6593e7d9cb_35 e
example : tests check_3f6593e7d9cb_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3f6593e7d9cb_35 (fun _ => false) e = false := rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十条（节选）　常务委员会秘书长负责处理常务委员会机关的日常工作。
职责分配中的具体承办事项
-/
def check_3f6593e7d9cb_40 : Rule :=
  ⟨"常务委员会秘书长", "负责处理常务委员会机关的日常工作", .responsible⟩
def applies_3f6593e7d9cb_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_3f6593e7d9cb_40 e == .carriedOut
theorem rule_3f6593e7d9cb_40 (s : String → Bool) (e : Evidence) :
    applies_3f6593e7d9cb_40 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责处理常务委员会机关的日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会秘书长" "负责处理常务委员会机关的日常工作" = .yes := by
  unfold applies_3f6593e7d9cb_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3f6593e7d9cb_40 e
example : tests check_3f6593e7d9cb_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3f6593e7d9cb_40 (fun _ => false) e = false := rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第四十六条（节选）　委员会由主任主持工作，副主任协助主任工作。
协同办理与事项范围
-/
def check_3f6593e7d9cb_46 : Rule :=
  ⟨"副主任", "协助主任工作", .responsible⟩
def applies_3f6593e7d9cb_46 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "委员会由主任主持工作" && review check_3f6593e7d9cb_46 e == .carriedOut
theorem rule_3f6593e7d9cb_46 (s : String → Bool) (e : Evidence) :
    applies_3f6593e7d9cb_46 s e = true ↔ s "委员会由主任主持工作" = true ∧
    e.sameCase = true ∧ e.identity "副主任" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助主任工作" = .yes ∧ e.conditions = .yes ∧ e.action "副主任" "协助主任工作" = .yes := by
  unfold applies_3f6593e7d9cb_46
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3f6593e7d9cb_46 e
example : tests check_3f6593e7d9cb_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3f6593e7d9cb_46 (fun _ => false) e = false := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十八条（节选）　常务委员会主任主持常务委员会的工作，副主任协助主任工作。
协同办理与事项范围
-/
def check_af4a7468d5b3_38 : Rule :=
  ⟨"副主任", "协助主任工作", .responsible⟩
def applies_af4a7468d5b3_38 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "常务委员会主任主持常务委员会的工作" && review check_af4a7468d5b3_38 e == .carriedOut
theorem rule_af4a7468d5b3_38 (s : String → Bool) (e : Evidence) :
    applies_af4a7468d5b3_38 s e = true ↔ s "常务委员会主任主持常务委员会的工作" = true ∧
    e.sameCase = true ∧ e.identity "副主任" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助主任工作" = .yes ∧ e.conditions = .yes ∧ e.action "副主任" "协助主任工作" = .yes := by
  unfold applies_af4a7468d5b3_38
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af4a7468d5b3_38 e
example : tests check_af4a7468d5b3_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af4a7468d5b3_38 (fun _ => false) e = false := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十五条（节选）　各工作委员会由主任主持工作，副主任协助主任工作。
协同办理与事项范围
-/
def check_af4a7468d5b3_45 : Rule :=
  ⟨"副主任", "协助主任工作", .responsible⟩
def applies_af4a7468d5b3_45 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "各工作委员会由主任主持工作" && review check_af4a7468d5b3_45 e == .carriedOut
theorem rule_af4a7468d5b3_45 (s : String → Bool) (e : Evidence) :
    applies_af4a7468d5b3_45 s e = true ↔ s "各工作委员会由主任主持工作" = true ∧
    e.sameCase = true ∧ e.identity "副主任" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助主任工作" = .yes ∧ e.conditions = .yes ∧ e.action "副主任" "协助主任工作" = .yes := by
  unfold applies_af4a7468d5b3_45
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af4a7468d5b3_45 e
example : tests check_af4a7468d5b3_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af4a7468d5b3_45 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
