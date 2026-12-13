import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第五条（节选）　安全生产分管负责人协助本单位主要负责人履行安全生产管理职责；
协同办理与事项范围
-/
def check_3dc590c7f321_5 : Rule :=
  ⟨"安全生产分管负责人", "协助本单位主要负责人履行安全生产管理职责", .responsible⟩
def applies_3dc590c7f321_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_3dc590c7f321_5 e == .carriedOut
theorem rule_3dc590c7f321_5 (s : String → Bool) (e : Evidence) :
    applies_3dc590c7f321_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "安全生产分管负责人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "协助本单位主要负责人履行安全生产管理职责" = .yes ∧ e.conditions = .yes ∧ e.action "安全生产分管负责人" "协助本单位主要负责人履行安全生产管理职责" = .yes := by
  unfold applies_3dc590c7f321_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3dc590c7f321_5 e
example : tests check_3dc590c7f321_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3dc590c7f321_5 (fun _ => false) e = false := rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第四条（节选）　县级以上人民政府确定的盐业主管机构（以下简称县级以上人民政府盐业主管机构）负责本行政区域内的加碘食盐生产供应的管理工作。
职责分配中的具体承办事项
-/
def check_b01f28c022a5_4 : Rule :=
  ⟨"县级以上人民政府确定的盐业主管机构（以下简称县级以上人民政府盐业主管机构）", "负责本行政区域内的加碘食盐生产供应的管理工作", .responsible⟩
def applies_b01f28c022a5_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_b01f28c022a5_4 e == .carriedOut
theorem rule_b01f28c022a5_4 (s : String → Bool) (e : Evidence) :
    applies_b01f28c022a5_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府确定的盐业主管机构（以下简称县级以上人民政府盐业主管机构）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内的加碘食盐生产供应的管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府确定的盐业主管机构（以下简称县级以上人民政府盐业主管机构）" "负责本行政区域内的加碘食盐生产供应的管理工作" = .yes := by
  unfold applies_b01f28c022a5_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b01f28c022a5_4 e
example : tests check_b01f28c022a5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b01f28c022a5_4 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
