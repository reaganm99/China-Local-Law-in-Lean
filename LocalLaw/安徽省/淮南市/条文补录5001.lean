import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第二条（节选）　本市行政区域内中小学校不动产的保护和管理适用本条例。
地域和管理活动扩展核对
-/
def check_e1c557807f48_2 : Rule := ⟨"本市行政区域内", "中小学校不动产的保护", (some "和管理")⟩
theorem rule_e1c557807f48_2 (e : Evidence) :
    matched (review check_e1c557807f48_2 e) ↔ (e check_e1c557807f48_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e1c557807f48_2).excluded = .no ∧
      ((e check_e1c557807f48_2).primary "中小学校不动产的保护" = .yes ∨ extensionFact check_e1c557807f48_2 (e check_e1c557807f48_2) = .yes) :=
  review_iff check_e1c557807f48_2 e
example : tests check_e1c557807f48_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
