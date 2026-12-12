import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二条（节选）　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_9dc1ad2a1490_2 : Rule := ⟨"本市行政区域内", "犬只的饲养、经营", (some "以及相关管理活动")⟩
theorem rule_9dc1ad2a1490_2 (e : Evidence) :
    matched (review check_9dc1ad2a1490_2 e) ↔ (e check_9dc1ad2a1490_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9dc1ad2a1490_2).excluded = .no ∧
      ((e check_9dc1ad2a1490_2).primary "犬只的饲养、经营" = .yes ∨ extensionFact check_9dc1ad2a1490_2 (e check_9dc1ad2a1490_2) = .yes) :=
  review_iff check_9dc1ad2a1490_2 e
example : tests check_9dc1ad2a1490_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二条（节选）　本市行政区域内城市照明的规划、建设、维护、运行和监督管理等活动适用本条例。
地域与主事项核对
-/
def check_d4a65dce4aa6_2 : Rule := ⟨"本市行政区域内", "城市照明的规划、建设、维护、运行和监督管理等活动", none⟩
theorem rule_d4a65dce4aa6_2 (e : Evidence) :
    matched (review check_d4a65dce4aa6_2 e) ↔ (e check_d4a65dce4aa6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d4a65dce4aa6_2).excluded = .no ∧
      ((e check_d4a65dce4aa6_2).primary "城市照明的规划、建设、维护、运行和监督管理等活动" = .yes ∨ extensionFact check_d4a65dce4aa6_2 (e check_d4a65dce4aa6_2) = .yes) :=
  review_iff check_d4a65dce4aa6_2 e
example : tests check_d4a65dce4aa6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
