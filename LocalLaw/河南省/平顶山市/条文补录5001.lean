import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第二条（节选）　本市行政区域内的优化营商环境工作适用本条例。
地域与主事项核对
-/
def check_06d138934ef5_2 : Rule := ⟨"本市行政区域内", "的优化营商环境工作", none⟩
theorem rule_06d138934ef5_2 (e : Evidence) :
    matched (review check_06d138934ef5_2 e) ↔ (e check_06d138934ef5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_06d138934ef5_2).excluded = .no ∧
      ((e check_06d138934ef5_2).primary "的优化营商环境工作" = .yes ∨ extensionFact check_06d138934ef5_2 (e check_06d138934ef5_2) = .yes) :=
  review_iff check_06d138934ef5_2 e
example : tests check_06d138934ef5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二条（节选）　本条例适用于本市行政区域内实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_f98936faa82b_2 : Rule := ⟨"本市行政区域内", "实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_f98936faa82b_2 (e : Evidence) :
    matched (review check_f98936faa82b_2 e) ↔ (e check_f98936faa82b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f98936faa82b_2).excluded = .no ∧
      ((e check_f98936faa82b_2).primary "实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_f98936faa82b_2 (e check_f98936faa82b_2) = .yes) :=
  review_iff check_f98936faa82b_2 e
example : tests check_f98936faa82b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第二条（节选）　本条例适用于本市行政区域内建设工地扬尘污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_a44181cdb2bd_2 : Rule := ⟨"本市行政区域内", "建设工地扬尘污染防治", (some "及其监督管理活动")⟩
theorem rule_a44181cdb2bd_2 (e : Evidence) :
    matched (review check_a44181cdb2bd_2 e) ↔ (e check_a44181cdb2bd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a44181cdb2bd_2).excluded = .no ∧
      ((e check_a44181cdb2bd_2).primary "建设工地扬尘污染防治" = .yes ∨ extensionFact check_a44181cdb2bd_2 (e check_a44181cdb2bd_2) = .yes) :=
  review_iff check_a44181cdb2bd_2 e
example : tests check_a44181cdb2bd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二条（节选）　本条例适用于本市行政区域内河道的规划、治理与管理等活动。
地域与主事项核对
-/
def check_64c74ade5b74_2 : Rule := ⟨"本市行政区域内", "河道的规划、治理与管理等活动", none⟩
theorem rule_64c74ade5b74_2 (e : Evidence) :
    matched (review check_64c74ade5b74_2 e) ↔ (e check_64c74ade5b74_2).withinArea "本市行政区域内" = .yes ∧
      (e check_64c74ade5b74_2).excluded = .no ∧
      ((e check_64c74ade5b74_2).primary "河道的规划、治理与管理等活动" = .yes ∨ extensionFact check_64c74ade5b74_2 (e check_64c74ade5b74_2) = .yes) :=
  review_iff check_64c74ade5b74_2 e
example : tests check_64c74ade5b74_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
