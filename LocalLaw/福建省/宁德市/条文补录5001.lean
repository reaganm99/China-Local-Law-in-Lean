import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二条（节选）　本市行政区域内噪声污染的防治，适用本条例。
地域与主事项核对
-/
def check_b1ed619d3fc4_2 : Rule := ⟨"本市行政区域内", "噪声污染的防治", none⟩
theorem rule_b1ed619d3fc4_2 (e : Evidence) :
    matched (review check_b1ed619d3fc4_2 e) ↔ (e check_b1ed619d3fc4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b1ed619d3fc4_2).excluded = .no ∧
      ((e check_b1ed619d3fc4_2).primary "噪声污染的防治" = .yes ∨ extensionFact check_b1ed619d3fc4_2 (e check_b1ed619d3fc4_2) = .yes) :=
  review_iff check_b1ed619d3fc4_2 e
example : tests check_b1ed619d3fc4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第二条（节选）　本市行政区域内木拱廊桥的认定、保护、管理和利用，以及木拱桥传统营造技艺的保护、传承和发展适用本条例。
地域与主事项核对
-/
def check_1f7454a102f4_2 : Rule := ⟨"本市行政区域内", "木拱廊桥的认定、保护、管理和利用，以及木拱桥传统营造技艺的保护、传承和发展", none⟩
theorem rule_1f7454a102f4_2 (e : Evidence) :
    matched (review check_1f7454a102f4_2 e) ↔ (e check_1f7454a102f4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1f7454a102f4_2).excluded = .no ∧
      ((e check_1f7454a102f4_2).primary "木拱廊桥的认定、保护、管理和利用，以及木拱桥传统营造技艺的保护、传承和发展" = .yes ∨ extensionFact check_1f7454a102f4_2 (e check_1f7454a102f4_2) = .yes) :=
  review_iff check_1f7454a102f4_2 e
example : tests check_1f7454a102f4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第二条（节选）　本市行政区域内的矛盾纠纷多元化解工作适用本条例。
地域与主事项核对
-/
def check_cc412dd96e5b_2 : Rule := ⟨"本市行政区域内", "的矛盾纠纷多元化解工作", none⟩
theorem rule_cc412dd96e5b_2 (e : Evidence) :
    matched (review check_cc412dd96e5b_2 e) ↔ (e check_cc412dd96e5b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cc412dd96e5b_2).excluded = .no ∧
      ((e check_cc412dd96e5b_2).primary "的矛盾纠纷多元化解工作" = .yes ∨ extensionFact check_cc412dd96e5b_2 (e check_cc412dd96e5b_2) = .yes) :=
  review_iff check_cc412dd96e5b_2 e
example : tests check_cc412dd96e5b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二条（节选）　本市行政区域内红色文化遗存的调查、认定、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_1ba834c66766_2 : Rule := ⟨"本市行政区域内", "红色文化遗存的调查、认定、保护、管理和利用", none⟩
theorem rule_1ba834c66766_2 (e : Evidence) :
    matched (review check_1ba834c66766_2 e) ↔ (e check_1ba834c66766_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1ba834c66766_2).excluded = .no ∧
      ((e check_1ba834c66766_2).primary "红色文化遗存的调查、认定、保护、管理和利用" = .yes ∨ extensionFact check_1ba834c66766_2 (e check_1ba834c66766_2) = .yes) :=
  review_iff check_1ba834c66766_2 e
example : tests check_1ba834c66766_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二条（节选）　本条例适用于本市行政区域内饮用水水源地的保护及其相关的监督管理活动。
地域与主事项核对
-/
def check_d7fa16089cf9_2 : Rule := ⟨"本市行政区域内", "饮用水水源地的保护及其相关的监督管理活动", none⟩
theorem rule_d7fa16089cf9_2 (e : Evidence) :
    matched (review check_d7fa16089cf9_2 e) ↔ (e check_d7fa16089cf9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d7fa16089cf9_2).excluded = .no ∧
      ((e check_d7fa16089cf9_2).primary "饮用水水源地的保护及其相关的监督管理活动" = .yes ∨ extensionFact check_d7fa16089cf9_2 (e check_d7fa16089cf9_2) = .yes) :=
  review_iff check_d7fa16089cf9_2 e
example : tests check_d7fa16089cf9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
