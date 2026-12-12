import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《自贡市井盐历史文化保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
原文节选
第二条（节选）　本市行政区域内井盐历史文化的保护、利用和监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_15d61d2c412f_2 : Rule := ⟨"本市行政区域内", "井盐历史文化的保护、利用", (some "和监督管理活动")⟩
theorem rule_15d61d2c412f_2 (e : Evidence) :
    matched (review check_15d61d2c412f_2 e) ↔ (e check_15d61d2c412f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_15d61d2c412f_2).excluded = .no ∧
      ((e check_15d61d2c412f_2).primary "井盐历史文化的保护、利用" = .yes ∨ extensionFact check_15d61d2c412f_2 (e check_15d61d2c412f_2) = .yes) :=
  review_iff check_15d61d2c412f_2 e
example : tests check_15d61d2c412f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《自贡市彩灯文化保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379
原文节选
第二条（节选）　本市行政区域内彩灯文化的保护、传承、创新、发展适用本条例。
地域与主事项核对
-/
def check_0c4a4018ba94_2 : Rule := ⟨"本市行政区域内", "彩灯文化的保护、传承、创新、发展", none⟩
theorem rule_0c4a4018ba94_2 (e : Evidence) :
    matched (review check_0c4a4018ba94_2 e) ↔ (e check_0c4a4018ba94_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c4a4018ba94_2).excluded = .no ∧
      ((e check_0c4a4018ba94_2).primary "彩灯文化的保护、传承、创新、发展" = .yes ∨ extensionFact check_0c4a4018ba94_2 (e check_0c4a4018ba94_2) = .yes) :=
  review_iff check_0c4a4018ba94_2 e
example : tests check_0c4a4018ba94_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第二条（节选）　本市行政区域内恐龙地质遗迹的保护、管理和利用等相关活动适用本条例。
地域与主事项核对
-/
def check_270f8c71081a_2 : Rule := ⟨"本市行政区域内", "恐龙地质遗迹的保护、管理和利用等相关活动", none⟩
theorem rule_270f8c71081a_2 (e : Evidence) :
    matched (review check_270f8c71081a_2 e) ↔ (e check_270f8c71081a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_270f8c71081a_2).excluded = .no ∧
      ((e check_270f8c71081a_2).primary "恐龙地质遗迹的保护、管理和利用等相关活动" = .yes ∨ extensionFact check_270f8c71081a_2 (e check_270f8c71081a_2) = .yes) :=
  review_iff check_270f8c71081a_2 e
example : tests check_270f8c71081a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
