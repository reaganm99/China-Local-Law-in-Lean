import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第二条（节选）　本市行政区域内中小学校、幼儿园规划建设适用本条例。
地域与主事项核对
-/
def check_937947e8bcaf_2 : Rule := ⟨"本市行政区域内", "中小学校、幼儿园规划建设", none⟩
theorem rule_937947e8bcaf_2 (e : Evidence) :
    matched (review check_937947e8bcaf_2 e) ↔ (e check_937947e8bcaf_2).withinArea "本市行政区域内" = .yes ∧
      (e check_937947e8bcaf_2).excluded = .no ∧
      ((e check_937947e8bcaf_2).primary "中小学校、幼儿园规划建设" = .yes ∨ extensionFact check_937947e8bcaf_2 (e check_937947e8bcaf_2) = .yes) :=
  review_iff check_937947e8bcaf_2 e
example : tests check_937947e8bcaf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第二条（节选）　本条例适用于本市行政区域内大气污染防治及其监督管理。
地域和管理活动扩展核对
-/
def check_b0b99f4349c8_2 : Rule := ⟨"本市行政区域内", "大气污染防治", (some "及其监督管理")⟩
theorem rule_b0b99f4349c8_2 (e : Evidence) :
    matched (review check_b0b99f4349c8_2 e) ↔ (e check_b0b99f4349c8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b0b99f4349c8_2).excluded = .no ∧
      ((e check_b0b99f4349c8_2).primary "大气污染防治" = .yes ∨ extensionFact check_b0b99f4349c8_2 (e check_b0b99f4349c8_2) = .yes) :=
  review_iff check_b0b99f4349c8_2 e
example : tests check_b0b99f4349c8_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二条（节选）　本条例适用于本市行政区域内的河道、湖泊、水库库区、人工水道。
地域与主事项核对
-/
def check_18b4a453138b_2 : Rule := ⟨"本市行政区域内", "的河道、湖泊、水库库区、人工水道", none⟩
theorem rule_18b4a453138b_2 (e : Evidence) :
    matched (review check_18b4a453138b_2 e) ↔ (e check_18b4a453138b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_18b4a453138b_2).excluded = .no ∧
      ((e check_18b4a453138b_2).primary "的河道、湖泊、水库库区、人工水道" = .yes ∨ extensionFact check_18b4a453138b_2 (e check_18b4a453138b_2) = .yes) :=
  review_iff check_18b4a453138b_2 e
example : tests check_18b4a453138b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第二条（节选）　本市行政区域内的禁牧休牧及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_8d38ffc76a67_2 : Rule := ⟨"本市行政区域内", "的禁牧休牧", (some "及相关管理活动")⟩
theorem rule_8d38ffc76a67_2 (e : Evidence) :
    matched (review check_8d38ffc76a67_2 e) ↔ (e check_8d38ffc76a67_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8d38ffc76a67_2).excluded = .no ∧
      ((e check_8d38ffc76a67_2).primary "的禁牧休牧" = .yes ∨ extensionFact check_8d38ffc76a67_2 (e check_8d38ffc76a67_2) = .yes) :=
  review_iff check_8d38ffc76a67_2 e
example : tests check_8d38ffc76a67_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
