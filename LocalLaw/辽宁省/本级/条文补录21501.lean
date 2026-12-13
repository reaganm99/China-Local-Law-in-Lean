import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第四十条（节选）　本条例应用中的具体问题，由省农业厅负责解释。
职责分配中的具体承办事项
-/
def check_77494c24e603_40 : Rule :=
  ⟨"省农业厅", "负责解释", .responsible⟩
def applies_77494c24e603_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例应用中的具体问题" && review check_77494c24e603_40 e == .carriedOut
theorem rule_77494c24e603_40 (s : String → Bool) (e : Evidence) :
    applies_77494c24e603_40 s e = true ↔ s "本条例应用中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "省农业厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省农业厅" "负责解释" = .yes := by
  unfold applies_77494c24e603_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_77494c24e603_40 e
example : tests check_77494c24e603_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_77494c24e603_40 (fun _ => false) e = false := rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十七条（节选）　本办法实施中的具体问题由省民政厅负责解释。
职责分配中的具体承办事项
-/
def check_db8fea1af39f_27 : Rule :=
  ⟨"省民政厅", "负责解释", .responsible⟩
def applies_db8fea1af39f_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法实施中的具体问题" && review check_db8fea1af39f_27 e == .carriedOut
theorem rule_db8fea1af39f_27 (s : String → Bool) (e : Evidence) :
    applies_db8fea1af39f_27 s e = true ↔ s "本办法实施中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "省民政厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省民政厅" "负责解释" = .yes := by
  unfold applies_db8fea1af39f_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_db8fea1af39f_27 e
example : tests check_db8fea1af39f_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_db8fea1af39f_27 (fun _ => false) e = false := rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第四十条（节选）　本办法应用中的具体问题，由省水利厅负责解释。
职责分配中的具体承办事项
-/
def check_4f3523a4c652_40 : Rule :=
  ⟨"省水利厅", "负责解释", .responsible⟩
def applies_4f3523a4c652_40 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法应用中的具体问题" && review check_4f3523a4c652_40 e == .carriedOut
theorem rule_4f3523a4c652_40 (s : String → Bool) (e : Evidence) :
    applies_4f3523a4c652_40 s e = true ↔ s "本办法应用中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "省水利厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省水利厅" "负责解释" = .yes := by
  unfold applies_4f3523a4c652_40
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4f3523a4c652_40 e
example : tests check_4f3523a4c652_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4f3523a4c652_40 (fun _ => false) e = false := rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第四十一条（节选）　本办法应用中的具体问题，分别由省林业厅、省水产局负责解释。
职责分配中的具体承办事项
-/
def check_031e4642103b_41 : Rule :=
  ⟨"省林业厅、省水产局", "负责解释", .responsible⟩
def applies_031e4642103b_41 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法应用中的具体问题，分别" && review check_031e4642103b_41 e == .carriedOut
theorem rule_031e4642103b_41 (s : String → Bool) (e : Evidence) :
    applies_031e4642103b_41 s e = true ↔ s "本办法应用中的具体问题，分别" = true ∧
    e.sameCase = true ∧ e.identity "省林业厅、省水产局" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省林业厅、省水产局" "负责解释" = .yes := by
  unfold applies_031e4642103b_41
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_031e4642103b_41 e
example : tests check_031e4642103b_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_031e4642103b_41 (fun _ => false) e = false := rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第二十三条（节选）　本条例应用中的具体问题，由省物价局负责解释。
职责分配中的具体承办事项
-/
def check_a171c15d6162_23 : Rule :=
  ⟨"省物价局", "负责解释", .responsible⟩
def applies_a171c15d6162_23 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例应用中的具体问题" && review check_a171c15d6162_23 e == .carriedOut
theorem rule_a171c15d6162_23 (s : String → Bool) (e : Evidence) :
    applies_a171c15d6162_23 s e = true ↔ s "本条例应用中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "省物价局" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "省物价局" "负责解释" = .yes := by
  unfold applies_a171c15d6162_23
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a171c15d6162_23 e
example : tests check_a171c15d6162_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a171c15d6162_23 (fun _ => false) e = false := rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第五十三条（节选）　本条例应用中的具体问题由辽宁省海洋水产厅负责解释。
职责分配中的具体承办事项
-/
def check_4b4d8eff6f11_53 : Rule :=
  ⟨"辽宁省海洋水产厅", "负责解释", .responsible⟩
def applies_4b4d8eff6f11_53 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例应用中的具体问题" && review check_4b4d8eff6f11_53 e == .carriedOut
theorem rule_4b4d8eff6f11_53 (s : String → Bool) (e : Evidence) :
    applies_4b4d8eff6f11_53 s e = true ↔ s "本条例应用中的具体问题" = true ∧
    e.sameCase = true ∧ e.identity "辽宁省海洋水产厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "辽宁省海洋水产厅" "负责解释" = .yes := by
  unfold applies_4b4d8eff6f11_53
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4b4d8eff6f11_53 e
example : tests check_4b4d8eff6f11_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4b4d8eff6f11_53 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
