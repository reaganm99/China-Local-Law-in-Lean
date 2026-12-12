import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二条（节选）　本市行政区域内历史文化名城的规划、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_c36883064121_2 : Rule := ⟨"本市行政区域内", "历史文化名城的规划、保护、管理和利用", none⟩
theorem rule_c36883064121_2 (e : Evidence) :
    matched (review check_c36883064121_2 e) ↔ (e check_c36883064121_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c36883064121_2).excluded = .no ∧
      ((e check_c36883064121_2).primary "历史文化名城的规划、保护、管理和利用" = .yes ∨ extensionFact check_c36883064121_2 (e check_c36883064121_2) = .yes) :=
  review_iff check_c36883064121_2 e
example : tests check_c36883064121_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第二条（节选）　本市行政区域内的古茶树保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_c1244ccf90f3_2 : Rule := ⟨"本市行政区域内", "的古茶树保护、管理和利用", none⟩
theorem rule_c1244ccf90f3_2 (e : Evidence) :
    matched (review check_c1244ccf90f3_2 e) ↔ (e check_c1244ccf90f3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c1244ccf90f3_2).excluded = .no ∧
      ((e check_c1244ccf90f3_2).primary "的古茶树保护、管理和利用" = .yes ∨ extensionFact check_c1244ccf90f3_2 (e check_c1244ccf90f3_2) = .yes) :=
  review_iff check_c1244ccf90f3_2 e
example : tests check_c1244ccf90f3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区以及其他由县（区）人民政府划定并公布实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_33d3ab6c70fc_2 : Rule := ⟨"本市行政区域内", "城市建成区以及其他由县（区）人民政府划定并公布实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_33d3ab6c70fc_2 (e : Evidence) :
    matched (review check_33d3ab6c70fc_2 e) ↔ (e check_33d3ab6c70fc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_33d3ab6c70fc_2).excluded = .no ∧
      ((e check_33d3ab6c70fc_2).primary "城市建成区以及其他由县（区）人民政府划定并公布实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_33d3ab6c70fc_2 (e check_33d3ab6c70fc_2) = .yes) :=
  review_iff check_33d3ab6c70fc_2 e
example : tests check_33d3ab6c70fc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第二条（节选）　本市行政区域内扬尘污染防治及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_d550d5eb17b2_2 : Rule := ⟨"本市行政区域内", "扬尘污染防治", (some "及其监督管理活动")⟩
theorem rule_d550d5eb17b2_2 (e : Evidence) :
    matched (review check_d550d5eb17b2_2 e) ↔ (e check_d550d5eb17b2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d550d5eb17b2_2).excluded = .no ∧
      ((e check_d550d5eb17b2_2).primary "扬尘污染防治" = .yes ∨ extensionFact check_d550d5eb17b2_2 (e check_d550d5eb17b2_2) = .yes) :=
  review_iff check_d550d5eb17b2_2 e
example : tests check_d550d5eb17b2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
