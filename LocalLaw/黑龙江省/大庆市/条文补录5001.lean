import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第二条（节选）　本条例适用于本市行政区域内安肇新河流域地表水体的污染防治。
地域与主事项核对
-/
def check_f29a83a2fd30_2 : Rule := ⟨"本市行政区域内", "安肇新河流域地表水体的污染防治", none⟩
theorem rule_f29a83a2fd30_2 (e : Evidence) :
    matched (review check_f29a83a2fd30_2 e) ↔ (e check_f29a83a2fd30_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f29a83a2fd30_2).excluded = .no ∧
      ((e check_f29a83a2fd30_2).primary "安肇新河流域地表水体的污染防治" = .yes ∨ extensionFact check_f29a83a2fd30_2 (e check_f29a83a2fd30_2) = .yes) :=
  review_iff check_f29a83a2fd30_2 e
example : tests check_f29a83a2fd30_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二条（节选）　本市行政区域内残疾人的社会保险、社会救助、社会福利、社会优待、社会关爱和互助等工作，适用本条例。
地域与主事项核对
-/
def check_4df25df5a7c3_2 : Rule := ⟨"本市行政区域内", "残疾人的社会保险、社会救助、社会福利、社会优待、社会关爱和互助等工作", none⟩
theorem rule_4df25df5a7c3_2 (e : Evidence) :
    matched (review check_4df25df5a7c3_2 e) ↔ (e check_4df25df5a7c3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4df25df5a7c3_2).excluded = .no ∧
      ((e check_4df25df5a7c3_2).primary "残疾人的社会保险、社会救助、社会福利、社会优待、社会关爱和互助等工作" = .yes ∨ extensionFact check_4df25df5a7c3_2 (e check_4df25df5a7c3_2) = .yes) :=
  review_iff check_4df25df5a7c3_2 e
example : tests check_4df25df5a7c3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
