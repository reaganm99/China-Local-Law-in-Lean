import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十六条（节选）　（三）公安机关、交通运输、公路管理等主管部门保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，对积水、积雪、结冰路面实施巡查和交通引导，根据天气和路面状况依法实施交通管制；
明示公职主体的承办范围
-/
def check_1c19816269e7_16 : Rule :=
  ⟨"（三）公安机关、交通运输、公路管理等主管部门", "保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，对积水、积雪、结冰路面实施巡查和交通引导，根据天气和路面状况依法实施交通管制", .responsible⟩
def applies_1c19816269e7_16 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_1c19816269e7_16 e == .carriedOut
theorem rule_1c19816269e7_16 (s : String → Bool) (e : Evidence) :
    applies_1c19816269e7_16 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（三）公安机关、交通运输、公路管理等主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，对积水、积雪、结冰路面实施巡查和交通引导，根据天气和路面状况依法实施交通管制" = .yes ∧ e.conditions = .yes ∧ e.action "（三）公安机关、交通运输、公路管理等主管部门" "保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，对积水、积雪、结冰路面实施巡查和交通引导，根据天气和路面状况依法实施交通管制" = .yes := by
  unfold applies_1c19816269e7_16
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_1c19816269e7_16 e
example : tests check_1c19816269e7_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_1c19816269e7_16 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
