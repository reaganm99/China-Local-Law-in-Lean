import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第二条（节选）　本市行政区域内华侨历史遗存的保护管理和传承利用，适用本条例。
地域与主事项核对
-/
def check_498a603c3610_2 : Rule := ⟨"本市行政区域内", "华侨历史遗存的保护管理和传承利用", none⟩
theorem rule_498a603c3610_2 (e : Evidence) :
    matched (review check_498a603c3610_2 e) ↔ (e check_498a603c3610_2).withinArea "本市行政区域内" = .yes ∧
      (e check_498a603c3610_2).excluded = .no ∧
      ((e check_498a603c3610_2).primary "华侨历史遗存的保护管理和传承利用" = .yes ∨ extensionFact check_498a603c3610_2 (e check_498a603c3610_2) = .yes) :=
  review_iff check_498a603c3610_2 e
example : tests check_498a603c3610_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区以及实行城市化管理的其他区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_b6387b71898a_2 : Rule := ⟨"本市行政区域内", "城市建成区以及实行城市化管理的其他区域的市容和环境卫生管理活动", none⟩
theorem rule_b6387b71898a_2 (e : Evidence) :
    matched (review check_b6387b71898a_2 e) ↔ (e check_b6387b71898a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b6387b71898a_2).excluded = .no ∧
      ((e check_b6387b71898a_2).primary "城市建成区以及实行城市化管理的其他区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_b6387b71898a_2 (e check_b6387b71898a_2) = .yes) :=
  review_iff check_b6387b71898a_2 e
example : tests check_b6387b71898a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第二条（节选）　本市行政区域内城市建成区以及实行城市化管理的其他区域的机动车停车场规划、建设、管理和机动车停放行为的管理活动，适用本条例。
地域与主事项核对
-/
def check_e27151783690_2 : Rule := ⟨"本市行政区域内", "城市建成区以及实行城市化管理的其他区域的机动车停车场规划、建设、管理和机动车停放行为的管理活动", none⟩
theorem rule_e27151783690_2 (e : Evidence) :
    matched (review check_e27151783690_2 e) ↔ (e check_e27151783690_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e27151783690_2).excluded = .no ∧
      ((e check_e27151783690_2).primary "城市建成区以及实行城市化管理的其他区域的机动车停车场规划、建设、管理和机动车停放行为的管理活动" = .yes ∨ extensionFact check_e27151783690_2 (e check_e27151783690_2) = .yes) :=
  review_iff check_e27151783690_2 e
example : tests check_e27151783690_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
