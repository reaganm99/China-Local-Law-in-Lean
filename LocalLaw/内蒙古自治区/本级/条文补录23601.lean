import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十五条（节选）　常务委员会撤销自治区人民政府的不适当的规章、决定和命令；
明示公职主体的承办范围
-/
def check_3f6593e7d9cb_15 : Rule :=
  ⟨"常务委员会", "撤销自治区人民政府的不适当的规章、决定和命令", .responsible⟩
def applies_3f6593e7d9cb_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_3f6593e7d9cb_15 e == .carriedOut
theorem rule_3f6593e7d9cb_15 (s : String → Bool) (e : Evidence) :
    applies_3f6593e7d9cb_15 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "撤销自治区人民政府的不适当的规章、决定和命令" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会" "撤销自治区人民政府的不适当的规章、决定和命令" = .yes := by
  unfold applies_3f6593e7d9cb_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3f6593e7d9cb_15 e
example : tests check_3f6593e7d9cb_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3f6593e7d9cb_15 (fun _ => false) e = false := rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十八条（节选）　常务委员会撤销苏木、乡、民族乡、镇人民代表大会的不适当的决议。
明示公职主体的承办范围
-/
def check_af4a7468d5b3_18 : Rule :=
  ⟨"常务委员会", "撤销苏木、乡、民族乡、镇人民代表大会的不适当的决议", .responsible⟩
def applies_af4a7468d5b3_18 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_af4a7468d5b3_18 e == .carriedOut
theorem rule_af4a7468d5b3_18 (s : String → Bool) (e : Evidence) :
    applies_af4a7468d5b3_18 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "常务委员会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "撤销苏木、乡、民族乡、镇人民代表大会的不适当的决议" = .yes ∧ e.conditions = .yes ∧ e.action "常务委员会" "撤销苏木、乡、民族乡、镇人民代表大会的不适当的决议" = .yes := by
  unfold applies_af4a7468d5b3_18
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af4a7468d5b3_18 e
example : tests check_af4a7468d5b3_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af4a7468d5b3_18 (fun _ => false) e = false := rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第十五条（节选）　邮政企业设置占地面积四平方米以内的邮筒（箱）、邮政报刊亭和其他邮政设施，经所在地人民政府批准，免缴城市道路占用费。
列明单位的具体履职事项
-/
def check_af706742a885_15 : Rule :=
  ⟨"邮政企业", "设置占地面积四平方米以内的邮筒（箱）、邮政报刊亭和其他邮政设施，经所在地人民政府批准，免缴城市道路占用费", .responsible⟩
def applies_af706742a885_15 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_af706742a885_15 e == .carriedOut
theorem rule_af706742a885_15 (s : String → Bool) (e : Evidence) :
    applies_af706742a885_15 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "邮政企业" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "设置占地面积四平方米以内的邮筒（箱）、邮政报刊亭和其他邮政设施，经所在地人民政府批准，免缴城市道路占用费" = .yes ∧ e.conditions = .yes ∧ e.action "邮政企业" "设置占地面积四平方米以内的邮筒（箱）、邮政报刊亭和其他邮政设施，经所在地人民政府批准，免缴城市道路占用费" = .yes := by
  unfold applies_af706742a885_15
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af706742a885_15 e
example : tests check_af706742a885_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af706742a885_15 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
