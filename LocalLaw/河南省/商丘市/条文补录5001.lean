import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二条（节选）　本市行政区域内从事城市供水、用水及管理等相关活动，适用本条例。
地域与主事项核对
-/
def check_ec39fe8976c3_2 : Rule := ⟨"本市行政区域内", "从事城市供水、用水及管理等相关活动", none⟩
theorem rule_ec39fe8976c3_2 (e : Evidence) :
    matched (review check_ec39fe8976c3_2 e) ↔ (e check_ec39fe8976c3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ec39fe8976c3_2).excluded = .no ∧
      ((e check_ec39fe8976c3_2).primary "从事城市供水、用水及管理等相关活动" = .yes ∨ extensionFact check_ec39fe8976c3_2 (e check_ec39fe8976c3_2) = .yes) :=
  review_iff check_ec39fe8976c3_2 e
example : tests check_ec39fe8976c3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第二条（节选）　本条例适用于本市行政区域内城市规划区和县人民政府所在地镇规划区的扬尘污染防治与监督管理活动。
地域与主事项核对
-/
def check_331a29eef70e_2 : Rule := ⟨"本市行政区域内", "城市规划区和县人民政府所在地镇规划区的扬尘污染防治与监督管理活动", none⟩
theorem rule_331a29eef70e_2 (e : Evidence) :
    matched (review check_331a29eef70e_2 e) ↔ (e check_331a29eef70e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_331a29eef70e_2).excluded = .no ∧
      ((e check_331a29eef70e_2).primary "城市规划区和县人民政府所在地镇规划区的扬尘污染防治与监督管理活动" = .yes ∨ extensionFact check_331a29eef70e_2 (e check_331a29eef70e_2) = .yes) :=
  review_iff check_331a29eef70e_2 e
example : tests check_331a29eef70e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_441ce5c388cc_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_441ce5c388cc_2 (e : Evidence) :
    matched (review check_441ce5c388cc_2 e) ↔ (e check_441ce5c388cc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_441ce5c388cc_2).excluded = .no ∧
      ((e check_441ce5c388cc_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_441ce5c388cc_2 (e check_441ce5c388cc_2) = .yes) :=
  review_iff check_441ce5c388cc_2 e
example : tests check_441ce5c388cc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二条（节选）　本条例适用于本市行政区域内黄河故道湿地的保护、管理和利用等活动。
地域与主事项核对
-/
def check_7594c013bc0d_2 : Rule := ⟨"本市行政区域内", "黄河故道湿地的保护、管理和利用等活动", none⟩
theorem rule_7594c013bc0d_2 (e : Evidence) :
    matched (review check_7594c013bc0d_2 e) ↔ (e check_7594c013bc0d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7594c013bc0d_2).excluded = .no ∧
      ((e check_7594c013bc0d_2).primary "黄河故道湿地的保护、管理和利用等活动" = .yes ∨ extensionFact check_7594c013bc0d_2 (e check_7594c013bc0d_2) = .yes) :=
  review_iff check_7594c013bc0d_2 e
example : tests check_7594c013bc0d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
