import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二十一条（节选）　居民区和道路两侧建筑物门牌号的编排，由建设单位或者自建房屋产权人向所在地公安机关提出申请，由公安机关负责编排和审定。
指定办理主体与事项
-/
def check_38bfce2b8504_21 : Rule :=
  ⟨"公安机关", "负责编排和审定", .responsible⟩
def applies_38bfce2b8504_21 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "居民区和道路两侧建筑物门牌号的编排，由建设单位或者自建房屋产权人向所在地公安机关提出申请" && review check_38bfce2b8504_21 e == .carriedOut
theorem rule_38bfce2b8504_21 (s : String → Bool) (e : Evidence) :
    applies_38bfce2b8504_21 s e = true ↔ s "居民区和道路两侧建筑物门牌号的编排，由建设单位或者自建房屋产权人向所在地公安机关提出申请" = true ∧
    e.sameCase = true ∧ e.identity "公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责编排和审定" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关" "负责编排和审定" = .yes := by
  unfold applies_38bfce2b8504_21
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_38bfce2b8504_21 e
example : tests check_38bfce2b8504_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_38bfce2b8504_21 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
