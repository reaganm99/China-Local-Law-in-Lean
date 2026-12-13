import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十七条（节选）　场圃、厂矿等企业事业单位、集体经济组织和部队兴建的水利工程，必须按照所在地区防洪排涝和工程管理要求，由兴建单位负责管理、维修和养护，并接受当地水行政主管部门的业务指导。
职责分配中的具体承办事项
-/
def check_f6f1d07f3e52_17 : Rule :=
  ⟨"兴建单位", "负责管理、维修和养护", .responsible⟩
def applies_f6f1d07f3e52_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "场圃、厂矿等企业事业单位、集体经济组织和部队兴建的水利工程，必须按照所在地区防洪排涝和工程管理要求" && review check_f6f1d07f3e52_17 e == .carriedOut
theorem rule_f6f1d07f3e52_17 (s : String → Bool) (e : Evidence) :
    applies_f6f1d07f3e52_17 s e = true ↔ s "场圃、厂矿等企业事业单位、集体经济组织和部队兴建的水利工程，必须按照所在地区防洪排涝和工程管理要求" = true ∧
    e.sameCase = true ∧ e.identity "兴建单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责管理、维修和养护" = .yes ∧ e.conditions = .yes ∧ e.action "兴建单位" "负责管理、维修和养护" = .yes := by
  unfold applies_f6f1d07f3e52_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f6f1d07f3e52_17 e
example : tests check_f6f1d07f3e52_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f6f1d07f3e52_17 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
