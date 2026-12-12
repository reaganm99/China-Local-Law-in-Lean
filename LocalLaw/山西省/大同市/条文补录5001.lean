import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第二条（节选）　本市行政区域内排水与污水处理及其相关监督管理工作适用本条例。
地域和管理活动扩展核对
-/
def check_81893798a640_2 : Rule := ⟨"本市行政区域内", "排水与污水处理", (some "及其相关监督管理工作")⟩
theorem rule_81893798a640_2 (e : Evidence) :
    matched (review check_81893798a640_2 e) ↔ (e check_81893798a640_2).withinArea "本市行政区域内" = .yes ∧
      (e check_81893798a640_2).excluded = .no ∧
      ((e check_81893798a640_2).primary "排水与污水处理" = .yes ∨ extensionFact check_81893798a640_2 (e check_81893798a640_2) = .yes) :=
  review_iff check_81893798a640_2 e
example : tests check_81893798a640_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第二条（节选）　本市行政区域内的中小学校、中等专业学校、中等职业学校、中等技术学校和特殊教育学校的学校环境保护工作，适用本条例。
地域与主事项核对
-/
def check_ad8cd816021b_2 : Rule := ⟨"本市行政区域内", "的中小学校、中等专业学校、中等职业学校、中等技术学校和特殊教育学校的学校环境保护工作", none⟩
theorem rule_ad8cd816021b_2 (e : Evidence) :
    matched (review check_ad8cd816021b_2 e) ↔ (e check_ad8cd816021b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ad8cd816021b_2).excluded = .no ∧
      ((e check_ad8cd816021b_2).primary "的中小学校、中等专业学校、中等职业学校、中等技术学校和特殊教育学校的学校环境保护工作" = .yes ∨ extensionFact check_ad8cd816021b_2 (e check_ad8cd816021b_2) = .yes) :=
  review_iff check_ad8cd816021b_2 e
example : tests check_ad8cd816021b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
