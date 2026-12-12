import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第二条（节选）　本市行政区域内优化营商环境工作，适用本条例。
地域与主事项核对
-/
def check_be9b4bb2d1ff_2 : Rule := ⟨"本市行政区域内", "优化营商环境工作", none⟩
theorem rule_be9b4bb2d1ff_2 (e : Evidence) :
    matched (review check_be9b4bb2d1ff_2 e) ↔ (e check_be9b4bb2d1ff_2).withinArea "本市行政区域内" = .yes ∧
      (e check_be9b4bb2d1ff_2).excluded = .no ∧
      ((e check_be9b4bb2d1ff_2).primary "优化营商环境工作" = .yes ∨ extensionFact check_be9b4bb2d1ff_2 (e check_be9b4bb2d1ff_2) = .yes) :=
  review_iff check_be9b4bb2d1ff_2 e
example : tests check_be9b4bb2d1ff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第二条（节选）　本市行政区域内气象灾害防御与气候资源利用活动，适用本条例。
地域与主事项核对
-/
def check_8191661c3847_2 : Rule := ⟨"本市行政区域内", "气象灾害防御与气候资源利用活动", none⟩
theorem rule_8191661c3847_2 (e : Evidence) :
    matched (review check_8191661c3847_2 e) ↔ (e check_8191661c3847_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8191661c3847_2).excluded = .no ∧
      ((e check_8191661c3847_2).primary "气象灾害防御与气候资源利用活动" = .yes ∨ extensionFact check_8191661c3847_2 (e check_8191661c3847_2) = .yes) :=
  review_iff check_8191661c3847_2 e
example : tests check_8191661c3847_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第二条（节选）　在本市行政区域内从事草原规划、保护、建设、利用、管理等活动，适用本条例。
地域与主事项核对
-/
def check_bdeef2c0502c_2 : Rule := ⟨"本市行政区域内", "从事草原规划、保护、建设、利用、管理等活动", none⟩
theorem rule_bdeef2c0502c_2 (e : Evidence) :
    matched (review check_bdeef2c0502c_2 e) ↔ (e check_bdeef2c0502c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bdeef2c0502c_2).excluded = .no ∧
      ((e check_bdeef2c0502c_2).primary "从事草原规划、保护、建设、利用、管理等活动" = .yes ∨ extensionFact check_bdeef2c0502c_2 (e check_bdeef2c0502c_2) = .yes) :=
  review_iff check_bdeef2c0502c_2 e
example : tests check_bdeef2c0502c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第二条（节选）　本市行政区域内辽代城址、塔、墓葬的保护和利用等活动，适用本条例。
地域与主事项核对
-/
def check_4552e5af0e39_2 : Rule := ⟨"本市行政区域内", "辽代城址、塔、墓葬的保护和利用等活动", none⟩
theorem rule_4552e5af0e39_2 (e : Evidence) :
    matched (review check_4552e5af0e39_2 e) ↔ (e check_4552e5af0e39_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4552e5af0e39_2).excluded = .no ∧
      ((e check_4552e5af0e39_2).primary "辽代城址、塔、墓葬的保护和利用等活动" = .yes ∨ extensionFact check_4552e5af0e39_2 (e check_4552e5af0e39_2) = .yes) :=
  review_iff check_4552e5af0e39_2 e
example : tests check_4552e5af0e39_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
