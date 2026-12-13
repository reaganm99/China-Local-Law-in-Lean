import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十九条（节选）　常务委员会受理司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告。
职责分配中的具体承办事项
-/
def check_07c7abefa00e_19 : Rule :=
  ⟨"常务委员会", "受理司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告", .responsible⟩
def applies_07c7abefa00e_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_07c7abefa00e_19 e == .carriedOut
theorem rule_07c7abefa00e_19 (s : String → Bool) (e : Evidence) :
    applies_07c7abefa00e_19 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "受理司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会" "受理司法机关对省人民代表大会代表的拘留、逮捕或者刑事审判以及法律规定的其他限制人身自由措施的报告" = .yes := by
  unfold applies_07c7abefa00e_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_07c7abefa00e_19 e
example : tests check_07c7abefa00e_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_07c7abefa00e_19 (fun _ => false) e = false := rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十条（节选）　常务委员会秘书长负责处理常务委员会机关的日常工作。
职责分配中的具体承办事项
-/
def check_07c7abefa00e_30 : Rule :=
  ⟨"常务委员会秘书长", "负责处理常务委员会机关的日常工作", .responsible⟩
def applies_07c7abefa00e_30 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_07c7abefa00e_30 e == .carriedOut
theorem rule_07c7abefa00e_30 (s : String → Bool) (e : Evidence) :
    applies_07c7abefa00e_30 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会秘书长" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责处理常务委员会机关的日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会秘书长" "负责处理常务委员会机关的日常工作" = .yes := by
  unfold applies_07c7abefa00e_30
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_07c7abefa00e_30 e
example : tests check_07c7abefa00e_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_07c7abefa00e_30 (fun _ => false) e = false := rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第四十一条（节选）　本办法的具体应用问题由省农林厅负责解释。
职责分配中的具体承办事项
-/
def check_a0f29f0a6fec_41 : Rule :=
  ⟨"省农林厅", "负责解释", .responsible⟩
def applies_a0f29f0a6fec_41 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法的具体应用问题" && review check_a0f29f0a6fec_41 e == .carriedOut
theorem rule_a0f29f0a6fec_41 (s : String → Bool) (e : Evidence) :
    applies_a0f29f0a6fec_41 s e = true ↔ s "本办法的具体应用问题" = true ∧
    e.sameCase = true ∧ e.identity "省农林厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省农林厅" "负责解释" = .yes := by
  unfold applies_a0f29f0a6fec_41
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a0f29f0a6fec_41 e
example : tests check_a0f29f0a6fec_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a0f29f0a6fec_41 (fun _ => false) e = false := rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第三十三条（节选）　本办法的具体应用问题由省农林厅负责解释。
职责分配中的具体承办事项
-/
def check_af9bf155eacf_33 : Rule :=
  ⟨"省农林厅", "负责解释", .responsible⟩
def applies_af9bf155eacf_33 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法的具体应用问题" && review check_af9bf155eacf_33 e == .carriedOut
theorem rule_af9bf155eacf_33 (s : String → Bool) (e : Evidence) :
    applies_af9bf155eacf_33 s e = true ↔ s "本办法的具体应用问题" = true ∧
    e.sameCase = true ∧ e.identity "省农林厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省农林厅" "负责解释" = .yes := by
  unfold applies_af9bf155eacf_33
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af9bf155eacf_33 e
example : tests check_af9bf155eacf_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af9bf155eacf_33 (fun _ => false) e = false := rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十条（节选）　未成年人的父母或者其他监护人承担对未成年人实施家庭教育的主体责任，针对不同年龄段未成年人的身心发展特点，用正确思想、方法和行为教育未成年人养成良好思想、品行和习惯。
职责分配中的具体承办事项
-/
def check_640598eb8fb8_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "承担对未成年人实施家庭教育的主体责任", .responsible⟩
def applies_640598eb8fb8_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_640598eb8fb8_10 e == .carriedOut
theorem rule_640598eb8fb8_10 (s : String → Bool) (e : Evidence) :
    applies_640598eb8fb8_10 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "未成年人的父母或者其他监护人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "承担对未成年人实施家庭教育的主体责任" = .yes ∧ e.conditions = .yes ∧ e.action "未成年人的父母或者其他监护人" "承担对未成年人实施家庭教育的主体责任" = .yes := by
  unfold applies_640598eb8fb8_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_640598eb8fb8_10 e
example : tests check_640598eb8fb8_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_640598eb8fb8_10 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
