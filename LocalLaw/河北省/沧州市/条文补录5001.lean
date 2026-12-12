import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二条（节选）　本市行政区域内大运河文化遗产的保护、管理和利用适用本规定。
地域与主事项核对
-/
def check_123e0dc55969_2 : Rule := ⟨"本市行政区域内", "大运河文化遗产的保护、管理和利用", none⟩
theorem rule_123e0dc55969_2 (e : Evidence) :
    matched (review check_123e0dc55969_2 e) ↔ (e check_123e0dc55969_2).withinArea "本市行政区域内" = .yes ∧
      (e check_123e0dc55969_2).excluded = .no ∧
      ((e check_123e0dc55969_2).primary "大运河文化遗产的保护、管理和利用" = .yes ∨ extensionFact check_123e0dc55969_2 (e check_123e0dc55969_2) = .yes) :=
  review_iff check_123e0dc55969_2 e
example : tests check_123e0dc55969_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第三条（节选）　本市行政区域内实行城市化管理区域的餐厨垃圾产生、投放、收集、运输、处置及相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_5d81d5b50af1_3 : Rule := ⟨"本市行政区域内", "实行城市化管理区域的餐厨垃圾产生、投放、收集、运输、处置", (some "及相关监督管理活动")⟩
theorem rule_5d81d5b50af1_3 (e : Evidence) :
    matched (review check_5d81d5b50af1_3 e) ↔ (e check_5d81d5b50af1_3).withinArea "本市行政区域内" = .yes ∧
      (e check_5d81d5b50af1_3).excluded = .no ∧
      ((e check_5d81d5b50af1_3).primary "实行城市化管理区域的餐厨垃圾产生、投放、收集、运输、处置" = .yes ∨ extensionFact check_5d81d5b50af1_3 (e check_5d81d5b50af1_3) = .yes) :=
  review_iff check_5d81d5b50af1_3 e
example : tests check_5d81d5b50af1_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
