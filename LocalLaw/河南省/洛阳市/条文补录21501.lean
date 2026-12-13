import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十二条（节选）　居民热用户室外供热设施、室内共用供热设施的维护和运行管理由热经营企业负责；
指定承办关系与权限
-/
def check_1a591a385af0_32 : Rule :=
  ⟨"热经营企业", "居民热用户室外供热设施、室内共用供热设施的维护和运行管理", .responsible⟩
def applies_1a591a385af0_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1a591a385af0_32 e == .carriedOut
theorem rule_1a591a385af0_32 (s : String → Bool) (e : Evidence) :
    applies_1a591a385af0_32 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "热经营企业" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "居民热用户室外供热设施、室内共用供热设施的维护和运行管理" = .yes ∧ e.conditions = .yes ∧ e.action "热经营企业" "居民热用户室外供热设施、室内共用供热设施的维护和运行管理" = .yes := by
  unfold applies_1a591a385af0_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1a591a385af0_32 e
example : tests check_1a591a385af0_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1a591a385af0_32 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
