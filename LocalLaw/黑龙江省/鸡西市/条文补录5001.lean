import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第二条（节选）　本市行政区域内城市二次供水规划、建设、使用、维护及相关监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_8bd34c755d81_2 : Rule := ⟨"本市行政区域内", "城市二次供水规划、建设、使用、维护", (some "及相关监督管理活动")⟩
theorem rule_8bd34c755d81_2 (e : Evidence) :
    matched (review check_8bd34c755d81_2 e) ↔ (e check_8bd34c755d81_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8bd34c755d81_2).excluded = .no ∧
      ((e check_8bd34c755d81_2).primary "城市二次供水规划、建设、使用、维护" = .yes ∨ extensionFact check_8bd34c755d81_2 (e check_8bd34c755d81_2) = .yes) :=
  review_iff check_8bd34c755d81_2 e
example : tests check_8bd34c755d81_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第二条（节选）　本市行政区域内的祭祀以及制造、销售、使用祭祀用品等活动适用本条例。
地域与主事项核对
-/
def check_9d5192c0df9d_2 : Rule := ⟨"本市行政区域内", "的祭祀以及制造、销售、使用祭祀用品等活动", none⟩
theorem rule_9d5192c0df9d_2 (e : Evidence) :
    matched (review check_9d5192c0df9d_2 e) ↔ (e check_9d5192c0df9d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9d5192c0df9d_2).excluded = .no ∧
      ((e check_9d5192c0df9d_2).primary "的祭祀以及制造、销售、使用祭祀用品等活动" = .yes ∨ extensionFact check_9d5192c0df9d_2 (e check_9d5192c0df9d_2) = .yes) :=
  review_iff check_9d5192c0df9d_2 e
example : tests check_9d5192c0df9d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第二条（节选）　本市行政区域内煤矸石污染环境防治和综合利用适用本条例。
地域与主事项核对
-/
def check_4ebd1e790f6a_2 : Rule := ⟨"本市行政区域内", "煤矸石污染环境防治和综合利用", none⟩
theorem rule_4ebd1e790f6a_2 (e : Evidence) :
    matched (review check_4ebd1e790f6a_2 e) ↔ (e check_4ebd1e790f6a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4ebd1e790f6a_2).excluded = .no ∧
      ((e check_4ebd1e790f6a_2).primary "煤矸石污染环境防治和综合利用" = .yes ∨ extensionFact check_4ebd1e790f6a_2 (e check_4ebd1e790f6a_2) = .yes) :=
  review_iff check_4ebd1e790f6a_2 e
example : tests check_4ebd1e790f6a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
