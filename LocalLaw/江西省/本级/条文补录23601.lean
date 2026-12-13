import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十五条（节选）　工商行政管理部门查处市场违法案件时，可依法调查经营活动、查阅有关经营凭证，采取扣留、查封违法商品等强制措施，对扣留、查封的商品，可依法销毁、拍卖或者作价处理。
明示公职主体的承办范围
-/
def check_7380a93e5b7d_25 : Rule :=
  ⟨"工商行政管理部门", "查处市场违法案件时，可依法调查经营活动、查阅有关经营凭证，采取扣留、查封违法商品等强制措施，对扣留、查封的商品，可依法销毁、拍卖或者作价处理", .responsible⟩
def applies_7380a93e5b7d_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_7380a93e5b7d_25 e == .carriedOut
theorem rule_7380a93e5b7d_25 (s : String → Bool) (e : Evidence) :
    applies_7380a93e5b7d_25 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "工商行政管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "查处市场违法案件时，可依法调查经营活动、查阅有关经营凭证，采取扣留、查封违法商品等强制措施，对扣留、查封的商品，可依法销毁、拍卖或者作价处理" = .yes ∧ e.conditions = .yes ∧ e.action "工商行政管理部门" "查处市场违法案件时，可依法调查经营活动、查阅有关经营凭证，采取扣留、查封违法商品等强制措施，对扣留、查封的商品，可依法销毁、拍卖或者作价处理" = .yes := by
  unfold applies_7380a93e5b7d_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_7380a93e5b7d_25 e
example : tests check_7380a93e5b7d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_7380a93e5b7d_25 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
