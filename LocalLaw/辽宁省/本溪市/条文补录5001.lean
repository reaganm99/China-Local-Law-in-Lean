import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二条（节选）　本市行政区域内促进中小企业发展工作适用本条例。
地域与主事项核对
-/
def check_3f46e00aabba_2 : Rule := ⟨"本市行政区域内", "促进中小企业发展工作", none⟩
theorem rule_3f46e00aabba_2 (e : Evidence) :
    matched (review check_3f46e00aabba_2 e) ↔ (e check_3f46e00aabba_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3f46e00aabba_2).excluded = .no ∧
      ((e check_3f46e00aabba_2).primary "促进中小企业发展工作" = .yes ∨ extensionFact check_3f46e00aabba_2 (e check_3f46e00aabba_2) = .yes) :=
  review_iff check_3f46e00aabba_2 e
example : tests check_3f46e00aabba_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第二条（节选）　在本市行政区域内开展野生鱼类保护活动，适用本条例。
地域与主事项核对
-/
def check_cb6c914ff5f0_2 : Rule := ⟨"本市行政区域内", "开展野生鱼类保护活动", none⟩
theorem rule_cb6c914ff5f0_2 (e : Evidence) :
    matched (review check_cb6c914ff5f0_2 e) ↔ (e check_cb6c914ff5f0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cb6c914ff5f0_2).excluded = .no ∧
      ((e check_cb6c914ff5f0_2).primary "开展野生鱼类保护活动" = .yes ∨ extensionFact check_cb6c914ff5f0_2 (e check_cb6c914ff5f0_2) = .yes) :=
  review_iff check_cb6c914ff5f0_2 e
example : tests check_cb6c914ff5f0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
