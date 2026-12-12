import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二条（节选）　本市行政区域内农村人居环境治理及其有关活动，适用本条例。
地域与主事项核对
-/
def check_2d4b794c1475_2 : Rule := ⟨"本市行政区域内", "农村人居环境治理及其有关活动", none⟩
theorem rule_2d4b794c1475_2 (e : Evidence) :
    matched (review check_2d4b794c1475_2 e) ↔ (e check_2d4b794c1475_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2d4b794c1475_2).excluded = .no ∧
      ((e check_2d4b794c1475_2).primary "农村人居环境治理及其有关活动" = .yes ∨ extensionFact check_2d4b794c1475_2 (e check_2d4b794c1475_2) = .yes) :=
  review_iff check_2d4b794c1475_2 e
example : tests check_2d4b794c1475_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第二条（节选）　本市行政区域内森林火灾的预防、扑救和灾后处置适用本条例。
地域与主事项核对
-/
def check_0fb1064fbee3_2 : Rule := ⟨"本市行政区域内", "森林火灾的预防、扑救和灾后处置", none⟩
theorem rule_0fb1064fbee3_2 (e : Evidence) :
    matched (review check_0fb1064fbee3_2 e) ↔ (e check_0fb1064fbee3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0fb1064fbee3_2).excluded = .no ∧
      ((e check_0fb1064fbee3_2).primary "森林火灾的预防、扑救和灾后处置" = .yes ∨ extensionFact check_0fb1064fbee3_2 (e check_0fb1064fbee3_2) = .yes) :=
  review_iff check_0fb1064fbee3_2 e
example : tests check_0fb1064fbee3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
