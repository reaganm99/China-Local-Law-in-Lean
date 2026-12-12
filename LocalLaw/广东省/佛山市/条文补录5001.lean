import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第二条（节选）　本条例适用于本市行政区域内排水及其设施的规划、建设、管理、维护与保护等活动。
地域与主事项核对
-/
def check_a285240b510d_2 : Rule := ⟨"本市行政区域内", "排水及其设施的规划、建设、管理、维护与保护等活动", none⟩
theorem rule_a285240b510d_2 (e : Evidence) :
    matched (review check_a285240b510d_2 e) ↔ (e check_a285240b510d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a285240b510d_2).excluded = .no ∧
      ((e check_a285240b510d_2).primary "排水及其设施的规划、建设、管理、维护与保护等活动" = .yes ∨ extensionFact check_a285240b510d_2 (e check_a285240b510d_2) = .yes) :=
  review_iff check_a285240b510d_2 e
example : tests check_a285240b510d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二条（节选）　本条例适用于本市行政区域内的河涌水污染防治。
地域与主事项核对
-/
def check_a0cb29cc9591_2 : Rule := ⟨"本市行政区域内", "的河涌水污染防治", none⟩
theorem rule_a0cb29cc9591_2 (e : Evidence) :
    matched (review check_a0cb29cc9591_2 e) ↔ (e check_a0cb29cc9591_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a0cb29cc9591_2).excluded = .no ∧
      ((e check_a0cb29cc9591_2).primary "的河涌水污染防治" = .yes ∨ extensionFact check_a0cb29cc9591_2 (e check_a0cb29cc9591_2) = .yes) :=
  review_iff check_a0cb29cc9591_2 e
example : tests check_a0cb29cc9591_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第二条（节选）　本市行政区域内矛盾纠纷和解、调解等多元化解活动适用本条例。
地域与主事项核对
-/
def check_2c8d2bc94a76_2 : Rule := ⟨"本市行政区域内", "矛盾纠纷和解、调解等多元化解活动", none⟩
theorem rule_2c8d2bc94a76_2 (e : Evidence) :
    matched (review check_2c8d2bc94a76_2 e) ↔ (e check_2c8d2bc94a76_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2c8d2bc94a76_2).excluded = .no ∧
      ((e check_2c8d2bc94a76_2).primary "矛盾纠纷和解、调解等多元化解活动" = .yes ∨ extensionFact check_2c8d2bc94a76_2 (e check_2c8d2bc94a76_2) = .yes) :=
  review_iff check_2c8d2bc94a76_2 e
example : tests check_2c8d2bc94a76_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
