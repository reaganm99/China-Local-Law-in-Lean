import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理。
地域和管理活动扩展核对
-/
def check_d287388a737c_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理")⟩
theorem rule_d287388a737c_2 (e : Evidence) :
    matched (review check_d287388a737c_2 e) ↔ (e check_d287388a737c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d287388a737c_2).excluded = .no ∧
      ((e check_d287388a737c_2).primary "的大气污染防治" = .yes ∨ extensionFact check_d287388a737c_2 (e check_d287388a737c_2) = .yes) :=
  review_iff check_d287388a737c_2 e
example : tests check_d287388a737c_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二条（节选）　本市行政区域内居家社区养老服务及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_c46b76b7736f_2 : Rule := ⟨"本市行政区域内", "居家社区养老服务", (some "及其监督管理活动")⟩
theorem rule_c46b76b7736f_2 (e : Evidence) :
    matched (review check_c46b76b7736f_2 e) ↔ (e check_c46b76b7736f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c46b76b7736f_2).excluded = .no ∧
      ((e check_c46b76b7736f_2).primary "居家社区养老服务" = .yes ∨ extensionFact check_c46b76b7736f_2 (e check_c46b76b7736f_2) = .yes) :=
  review_iff check_c46b76b7736f_2 e
example : tests check_c46b76b7736f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二条（节选）　本市行政区域内的文明行为促进及其相关工作，适用本条例。
地域与主事项核对
-/
def check_eb4b1286092b_2 : Rule := ⟨"本市行政区域内", "的文明行为促进及其相关工作", none⟩
theorem rule_eb4b1286092b_2 (e : Evidence) :
    matched (review check_eb4b1286092b_2 e) ↔ (e check_eb4b1286092b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_eb4b1286092b_2).excluded = .no ∧
      ((e check_eb4b1286092b_2).primary "的文明行为促进及其相关工作" = .yes ∨ extensionFact check_eb4b1286092b_2 (e check_eb4b1286092b_2) = .yes) :=
  review_iff check_eb4b1286092b_2 e
example : tests check_eb4b1286092b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第二条（节选）　本市行政区域内电梯的生产（设计、制造、安装、修理、改造）、使用、维护保养、检验、检测、应急处置和电梯安全的监督管理，适用本条例。
地域与主事项核对
-/
def check_088736a29cc9_2 : Rule := ⟨"本市行政区域内", "电梯的生产（设计、制造、安装、修理、改造）、使用、维护保养、检验、检测、应急处置和电梯安全的监督管理", none⟩
theorem rule_088736a29cc9_2 (e : Evidence) :
    matched (review check_088736a29cc9_2 e) ↔ (e check_088736a29cc9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_088736a29cc9_2).excluded = .no ∧
      ((e check_088736a29cc9_2).primary "电梯的生产（设计、制造、安装、修理、改造）、使用、维护保养、检验、检测、应急处置和电梯安全的监督管理" = .yes ∨ extensionFact check_088736a29cc9_2 (e check_088736a29cc9_2) = .yes) :=
  review_iff check_088736a29cc9_2 e
example : tests check_088736a29cc9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第二条（节选）　本市行政区域内贾鲁河流域水生态保护、水灾害防治、高质量发展、区域协同等活动，适用本条例。
地域与主事项核对
-/
def check_d6b620e80e3c_2 : Rule := ⟨"本市行政区域内", "贾鲁河流域水生态保护、水灾害防治、高质量发展、区域协同等活动", none⟩
theorem rule_d6b620e80e3c_2 (e : Evidence) :
    matched (review check_d6b620e80e3c_2 e) ↔ (e check_d6b620e80e3c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d6b620e80e3c_2).excluded = .no ∧
      ((e check_d6b620e80e3c_2).primary "贾鲁河流域水生态保护、水灾害防治、高质量发展、区域协同等活动" = .yes ∨ extensionFact check_d6b620e80e3c_2 (e check_d6b620e80e3c_2) = .yes) :=
  review_iff check_d6b620e80e3c_2 e
example : tests check_d6b620e80e3c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
