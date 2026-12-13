import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十九条（节选）　城市道路与铁路平交道口的养护、维修管理，道口上铁路两股钢轨之间及钢轨以外二米以内的铺面部分由铁路部门负责，道口铺面以外的道路部分由城市道路管理行政部门及有关产权单位负责，保证道口路面平坦畅通。
指定事项与负责主体
-/
def check_2a502540e6cd_19 : Rule :=
  ⟨"铁路部门", "城市道路与铁路平交道口的养护、维修管理，道口上铁路两股钢轨之间及钢轨以外二米以内的铺面部分", .responsible⟩
def applies_2a502540e6cd_19 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "城市道路与铁路平交道口的养护、维修管理，道口上铁路两股钢轨之间及钢轨以外二米以内的铺面部分" && review check_2a502540e6cd_19 e == .carriedOut
theorem rule_2a502540e6cd_19 (s : String → Bool) (e : Evidence) :
    applies_2a502540e6cd_19 s e = true ↔ s "城市道路与铁路平交道口的养护、维修管理，道口上铁路两股钢轨之间及钢轨以外二米以内的铺面部分" = true ∧
    e.sameCase = true ∧ e.identity "铁路部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "城市道路与铁路平交道口的养护、维修管理，道口上铁路两股钢轨之间及钢轨以外二米以内的铺面部分" = .yes ∧ e.conditions = .yes ∧ e.action "铁路部门" "城市道路与铁路平交道口的养护、维修管理，道口上铁路两股钢轨之间及钢轨以外二米以内的铺面部分" = .yes := by
  unfold applies_2a502540e6cd_19
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_2a502540e6cd_19 e
example : tests check_2a502540e6cd_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_2a502540e6cd_19 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
