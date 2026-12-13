import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十二条（节选）　公共场所、单位和居民住宅区的管理者负责区域内电动自行车停放秩序和充电安全管理，及时劝阻和制止违规停放、充电的行为。
职责主体与前置条件
-/
def check_a5576143d476_32 : Rule :=
  ⟨"公共场所、单位和居民住宅区的管理者", "区域内电动自行车停放秩序和充电安全管理", .responsible⟩
def applies_a5576143d476_32 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a5576143d476_32 e == .carriedOut
theorem rule_a5576143d476_32 (s : String → Bool) (e : Evidence) :
    applies_a5576143d476_32 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公共场所、单位和居民住宅区的管理者" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "区域内电动自行车停放秩序和充电安全管理" = .yes ∧ e.conditions = .yes ∧ e.action "公共场所、单位和居民住宅区的管理者" "区域内电动自行车停放秩序和充电安全管理" = .yes := by
  unfold applies_a5576143d476_32
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a5576143d476_32 e
example : tests check_a5576143d476_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a5576143d476_32 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
