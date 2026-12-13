import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第五条（节选）　省和太湖流域市、县（市、区）人民政府设立的太湖水污染防治委员会，负责协调、解决本行政区域内有关太湖水污染防治的重大问题，监督、检查有关部门和下级人民政府履行太湖水污染防治职责、开展太湖水污染防治工作的情况，并行使本级人民政府授予的其他职权。
职责分配中的具体承办事项
-/
def check_f5c26ac4078e_5 : Rule :=
  ⟨"监督、检查有关部门和下级人民政府", "履行太湖水污染防治职责、开展太湖水污染防治工作的情况", .responsible⟩
def applies_f5c26ac4078e_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "省和太湖流域市、县（市、区）人民政府设立的太湖水污染防治委员会，负责协调、解决本行政区域内有关太湖水污染防治的重大问题" && review check_f5c26ac4078e_5 e == .carriedOut
theorem rule_f5c26ac4078e_5 (s : String → Bool) (e : Evidence) :
    applies_f5c26ac4078e_5 s e = true ↔ s "省和太湖流域市、县（市、区）人民政府设立的太湖水污染防治委员会，负责协调、解决本行政区域内有关太湖水污染防治的重大问题" = true ∧
    e.sameCase = true ∧ e.identity "监督、检查有关部门和下级人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "履行太湖水污染防治职责、开展太湖水污染防治工作的情况" = .yes ∧ e.conditions = .yes ∧ e.action "监督、检查有关部门和下级人民政府" "履行太湖水污染防治职责、开展太湖水污染防治工作的情况" = .yes := by
  unfold applies_f5c26ac4078e_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f5c26ac4078e_5 e
example : tests check_f5c26ac4078e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f5c26ac4078e_5 (fun _ => false) e = false := rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十一条（节选）　场圃、厂矿、企业、事业单位和部队兴建的水利工程，必须按照所在地区防洪排涝和工程管理的要求，由兴建单位负责管理、维修和养护。
职责分配中的具体承办事项
-/
def check_09d692cefa33_11 : Rule :=
  ⟨"兴建单位", "负责管理、维修和养护", .responsible⟩
def applies_09d692cefa33_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "场圃、厂矿、企业、事业单位和部队兴建的水利工程，必须按照所在地区防洪排涝和工程管理的要求" && review check_09d692cefa33_11 e == .carriedOut
theorem rule_09d692cefa33_11 (s : String → Bool) (e : Evidence) :
    applies_09d692cefa33_11 s e = true ↔ s "场圃、厂矿、企业、事业单位和部队兴建的水利工程，必须按照所在地区防洪排涝和工程管理的要求" = true ∧
    e.sameCase = true ∧ e.identity "兴建单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责管理、维修和养护" = .yes ∧ e.conditions = .yes ∧ e.action "兴建单位" "负责管理、维修和养护" = .yes := by
  unfold applies_09d692cefa33_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_09d692cefa33_11 e
example : tests check_09d692cefa33_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_09d692cefa33_11 (fun _ => false) e = false := rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第八条（节选）　县级以上地方人民政府科学技术行政部门（以下简称科学技术行政部门）负责本地区科学技术进步工作的统筹协调、服务保障和管理监督，其他有关部门和单位按照各自职责做好有关科学技术进步工作。
职责分配中的具体承办事项
-/
def check_1ee820d50066_8 : Rule :=
  ⟨"县级以上地方人民政府科学技术行政部门（以下简称科学技术行政部门）", "负责本地区科学技术进步工作的统筹协调、服务保障和管理监督", .responsible⟩
def applies_1ee820d50066_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1ee820d50066_8 e == .carriedOut
theorem rule_1ee820d50066_8 (s : String → Bool) (e : Evidence) :
    applies_1ee820d50066_8 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上地方人民政府科学技术行政部门（以下简称科学技术行政部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本地区科学技术进步工作的统筹协调、服务保障和管理监督" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上地方人民政府科学技术行政部门（以下简称科学技术行政部门）" "负责本地区科学技术进步工作的统筹协调、服务保障和管理监督" = .yes := by
  unfold applies_1ee820d50066_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1ee820d50066_8 e
example : tests check_1ee820d50066_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1ee820d50066_8 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
