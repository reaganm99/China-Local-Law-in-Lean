import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第二条（节选）　本市行政区域内秸秆露天焚烧管理和综合利用工作适用本条例。
地域与主事项核对
-/
def check_c3614a2155ae_2 : Rule := ⟨"本市行政区域内", "秸秆露天焚烧管理和综合利用工作", none⟩
theorem rule_c3614a2155ae_2 (e : Evidence) :
    matched (review check_c3614a2155ae_2 e) ↔ (e check_c3614a2155ae_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c3614a2155ae_2).excluded = .no ∧
      ((e check_c3614a2155ae_2).primary "秸秆露天焚烧管理和综合利用工作" = .yes ∨ extensionFact check_c3614a2155ae_2 (e check_c3614a2155ae_2) = .yes) :=
  review_iff check_c3614a2155ae_2 e
example : tests check_c3614a2155ae_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、保存、传承、利用适用本条例。
地域与主事项核对
-/
def check_f014826b5d4c_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护、保存、传承、利用", none⟩
theorem rule_f014826b5d4c_2 (e : Evidence) :
    matched (review check_f014826b5d4c_2 e) ↔ (e check_f014826b5d4c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f014826b5d4c_2).excluded = .no ∧
      ((e check_f014826b5d4c_2).primary "非物质文化遗产的保护、保存、传承、利用" = .yes ∨ extensionFact check_f014826b5d4c_2 (e check_f014826b5d4c_2) = .yes) :=
  review_iff check_f014826b5d4c_2 e
example : tests check_f014826b5d4c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
