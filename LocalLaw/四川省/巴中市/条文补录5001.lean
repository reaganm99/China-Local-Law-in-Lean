import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二条（节选）　本市行政区域内城市饮用水水源保护适用本条例。
地域与主事项核对
-/
def check_c5f5dd99b720_2 : Rule := ⟨"本市行政区域内", "城市饮用水水源保护", none⟩
theorem rule_c5f5dd99b720_2 (e : Evidence) :
    matched (review check_c5f5dd99b720_2 e) ↔ (e check_c5f5dd99b720_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c5f5dd99b720_2).excluded = .no ∧
      ((e check_c5f5dd99b720_2).primary "城市饮用水水源保护" = .yes ∨ extensionFact check_c5f5dd99b720_2 (e check_c5f5dd99b720_2) = .yes) :=
  review_iff check_c5f5dd99b720_2 e
example : tests check_c5f5dd99b720_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二条（节选）　本市行政区域内的石窟及其附属文物、遗迹遗物的保护、管理、研究和利用适用本条例。
地域与主事项核对
-/
def check_8a715ae5fc2c_2 : Rule := ⟨"本市行政区域内", "的石窟及其附属文物、遗迹遗物的保护、管理、研究和利用", none⟩
theorem rule_8a715ae5fc2c_2 (e : Evidence) :
    matched (review check_8a715ae5fc2c_2 e) ↔ (e check_8a715ae5fc2c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8a715ae5fc2c_2).excluded = .no ∧
      ((e check_8a715ae5fc2c_2).primary "的石窟及其附属文物、遗迹遗物的保护、管理、研究和利用" = .yes ∨ extensionFact check_8a715ae5fc2c_2 (e check_8a715ae5fc2c_2) = .yes) :=
  review_iff check_8a715ae5fc2c_2 e
example : tests check_8a715ae5fc2c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
