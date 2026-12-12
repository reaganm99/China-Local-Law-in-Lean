import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第二条（节选）　本市行政区域内的物业服务及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_7aabbf2f887c_2 : Rule := ⟨"本市行政区域内", "的物业服务", (some "及其监督管理活动")⟩
theorem rule_7aabbf2f887c_2 (e : Evidence) :
    matched (review check_7aabbf2f887c_2 e) ↔ (e check_7aabbf2f887c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7aabbf2f887c_2).excluded = .no ∧
      ((e check_7aabbf2f887c_2).primary "的物业服务" = .yes ∨ extensionFact check_7aabbf2f887c_2 (e check_7aabbf2f887c_2) = .yes) :=
  review_iff check_7aabbf2f887c_2 e
example : tests check_7aabbf2f887c_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二条（节选）　本条例适用于本市行政区域内绿化的规划、建设、保护、管理等活动。
地域与主事项核对
-/
def check_8abb29f24d27_2 : Rule := ⟨"本市行政区域内", "绿化的规划、建设、保护、管理等活动", none⟩
theorem rule_8abb29f24d27_2 (e : Evidence) :
    matched (review check_8abb29f24d27_2 e) ↔ (e check_8abb29f24d27_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8abb29f24d27_2).excluded = .no ∧
      ((e check_8abb29f24d27_2).primary "绿化的规划、建设、保护、管理等活动" = .yes ∨ extensionFact check_8abb29f24d27_2 (e check_8abb29f24d27_2) = .yes) :=
  review_iff check_8abb29f24d27_2 e
example : tests check_8abb29f24d27_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
