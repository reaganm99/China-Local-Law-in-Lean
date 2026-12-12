import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第二条（节选）　本市行政区域内的物业管理、使用及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_74c4a0b62f43_2 : Rule := ⟨"本市行政区域内", "的物业管理、使用", (some "及其监督管理")⟩
theorem rule_74c4a0b62f43_2 (e : Evidence) :
    matched (review check_74c4a0b62f43_2 e) ↔ (e check_74c4a0b62f43_2).withinArea "本市行政区域内" = .yes ∧
      (e check_74c4a0b62f43_2).excluded = .no ∧
      ((e check_74c4a0b62f43_2).primary "的物业管理、使用" = .yes ∨ extensionFact check_74c4a0b62f43_2 (e check_74c4a0b62f43_2) = .yes) :=
  review_iff check_74c4a0b62f43_2 e
example : tests check_74c4a0b62f43_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第二条（节选）　本市行政区域内网格化服务管理以及相关活动,适用本条例。
地域与主事项核对
-/
def check_17ccaf099dbb_2 : Rule := ⟨"本市行政区域内", "网格化服务管理以及相关活动,", none⟩
theorem rule_17ccaf099dbb_2 (e : Evidence) :
    matched (review check_17ccaf099dbb_2 e) ↔ (e check_17ccaf099dbb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_17ccaf099dbb_2).excluded = .no ∧
      ((e check_17ccaf099dbb_2).primary "网格化服务管理以及相关活动," = .yes ∨ extensionFact check_17ccaf099dbb_2 (e check_17ccaf099dbb_2) = .yes) :=
  review_iff check_17ccaf099dbb_2 e
example : tests check_17ccaf099dbb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
