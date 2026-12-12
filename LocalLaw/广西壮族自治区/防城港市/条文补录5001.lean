import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第二条（节选）　本市行政区域内公共汽车客运的规划、建设、运营、服务、管理等活动适用本条例。
地域与主事项核对
-/
def check_3ef4a50c3a1c_2 : Rule := ⟨"本市行政区域内", "公共汽车客运的规划、建设、运营、服务、管理等活动", none⟩
theorem rule_3ef4a50c3a1c_2 (e : Evidence) :
    matched (review check_3ef4a50c3a1c_2 e) ↔ (e check_3ef4a50c3a1c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3ef4a50c3a1c_2).excluded = .no ∧
      ((e check_3ef4a50c3a1c_2).primary "公共汽车客运的规划、建设、运营、服务、管理等活动" = .yes ∨ extensionFact check_3ef4a50c3a1c_2 (e check_3ef4a50c3a1c_2) = .yes) :=
  review_iff check_3ef4a50c3a1c_2 e
example : tests check_3ef4a50c3a1c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
