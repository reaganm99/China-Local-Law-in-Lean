import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二条（节选）　本市行政区域内实行城市化管理区域的市容和环境卫生管理活动，适用本条例。
地域与主事项核对
-/
def check_9c84fe52b9f0_2 : Rule := ⟨"本市行政区域内", "实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_9c84fe52b9f0_2 (e : Evidence) :
    matched (review check_9c84fe52b9f0_2 e) ↔ (e check_9c84fe52b9f0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9c84fe52b9f0_2).excluded = .no ∧
      ((e check_9c84fe52b9f0_2).primary "实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_9c84fe52b9f0_2 (e check_9c84fe52b9f0_2) = .yes) :=
  review_iff check_9c84fe52b9f0_2 e
example : tests check_9c84fe52b9f0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第二条（节选）　本市行政区域内的政务服务工作，适用本条例。
地域与主事项核对
-/
def check_d835a1b409e5_2 : Rule := ⟨"本市行政区域内", "的政务服务工作", none⟩
theorem rule_d835a1b409e5_2 (e : Evidence) :
    matched (review check_d835a1b409e5_2 e) ↔ (e check_d835a1b409e5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d835a1b409e5_2).excluded = .no ∧
      ((e check_d835a1b409e5_2).primary "的政务服务工作" = .yes ∨ extensionFact check_d835a1b409e5_2 (e check_d835a1b409e5_2) = .yes) :=
  review_iff check_d835a1b409e5_2 e
example : tests check_d835a1b409e5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第二条（节选）　本市行政区域内餐厨垃圾的产生、投放、收集、运输、处理及其相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_e2ec6d5a174b_2 : Rule := ⟨"本市行政区域内", "餐厨垃圾的产生、投放、收集、运输、处理", (some "及其相关监督管理活动")⟩
theorem rule_e2ec6d5a174b_2 (e : Evidence) :
    matched (review check_e2ec6d5a174b_2 e) ↔ (e check_e2ec6d5a174b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e2ec6d5a174b_2).excluded = .no ∧
      ((e check_e2ec6d5a174b_2).primary "餐厨垃圾的产生、投放、收集、运输、处理" = .yes ∨ extensionFact check_e2ec6d5a174b_2 (e check_e2ec6d5a174b_2) = .yes) :=
  review_iff check_e2ec6d5a174b_2 e
example : tests check_e2ec6d5a174b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
