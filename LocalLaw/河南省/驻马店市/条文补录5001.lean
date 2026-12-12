import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第二条（节选）　本市行政区域内中小学校幼儿园集中用餐的食品安全及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_1074fba9df06_2 : Rule := ⟨"本市行政区域内", "中小学校幼儿园集中用餐的食品安全", (some "及其监督管理活动")⟩
theorem rule_1074fba9df06_2 (e : Evidence) :
    matched (review check_1074fba9df06_2 e) ↔ (e check_1074fba9df06_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1074fba9df06_2).excluded = .no ∧
      ((e check_1074fba9df06_2).primary "中小学校幼儿园集中用餐的食品安全" = .yes ∨ extensionFact check_1074fba9df06_2 (e check_1074fba9df06_2) = .yes) :=
  review_iff check_1074fba9df06_2 e
example : tests check_1074fba9df06_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二条（节选）　本市行政区域内的城市供水、用水及相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_065526bfbc6a_2 : Rule := ⟨"本市行政区域内", "的城市供水、用水", (some "及相关管理活动")⟩
theorem rule_065526bfbc6a_2 (e : Evidence) :
    matched (review check_065526bfbc6a_2 e) ↔ (e check_065526bfbc6a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_065526bfbc6a_2).excluded = .no ∧
      ((e check_065526bfbc6a_2).primary "的城市供水、用水" = .yes ∨ extensionFact check_065526bfbc6a_2 (e check_065526bfbc6a_2) = .yes) :=
  review_iff check_065526bfbc6a_2 e
example : tests check_065526bfbc6a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_814908832c88_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_814908832c88_2 (e : Evidence) :
    matched (review check_814908832c88_2 e) ↔ (e check_814908832c88_2).withinArea "本市行政区域内" = .yes ∧
      (e check_814908832c88_2).excluded = .no ∧
      ((e check_814908832c88_2).primary "的大气污染防治" = .yes ∨ extensionFact check_814908832c88_2 (e check_814908832c88_2) = .yes) :=
  review_iff check_814908832c88_2 e
example : tests check_814908832c88_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第二条（节选）　本条例适用于本市行政区域内相对高度二十米以上的自然山体的保护管理、科学利用、修复治理等活动。
地域与主事项核对
-/
def check_5feb71f4ca71_2 : Rule := ⟨"本市行政区域内", "相对高度二十米以上的自然山体的保护管理、科学利用、修复治理等活动", none⟩
theorem rule_5feb71f4ca71_2 (e : Evidence) :
    matched (review check_5feb71f4ca71_2 e) ↔ (e check_5feb71f4ca71_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5feb71f4ca71_2).excluded = .no ∧
      ((e check_5feb71f4ca71_2).primary "相对高度二十米以上的自然山体的保护管理、科学利用、修复治理等活动" = .yes ∨ extensionFact check_5feb71f4ca71_2 (e check_5feb71f4ca71_2) = .yes) :=
  review_iff check_5feb71f4ca71_2 e
example : tests check_5feb71f4ca71_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第二条（节选）　本市行政区域内市政设施的规划、建设、养护、维修等管理活动，适用本条例。
地域与主事项核对
-/
def check_6bfc63f50cca_2 : Rule := ⟨"本市行政区域内", "市政设施的规划、建设、养护、维修等管理活动", none⟩
theorem rule_6bfc63f50cca_2 (e : Evidence) :
    matched (review check_6bfc63f50cca_2 e) ↔ (e check_6bfc63f50cca_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6bfc63f50cca_2).excluded = .no ∧
      ((e check_6bfc63f50cca_2).primary "市政设施的规划、建设、养护、维修等管理活动" = .yes ∨ extensionFact check_6bfc63f50cca_2 (e check_6bfc63f50cca_2) = .yes) :=
  review_iff check_6bfc63f50cca_2 e
example : tests check_6bfc63f50cca_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《驻马店市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
原文节选
第二条（节选）　本市行政区域内的文明行为促进工作，适用本条例。
地域与主事项核对
-/
def check_106b3a7d4343_2 : Rule := ⟨"本市行政区域内", "的文明行为促进工作", none⟩
theorem rule_106b3a7d4343_2 (e : Evidence) :
    matched (review check_106b3a7d4343_2 e) ↔ (e check_106b3a7d4343_2).withinArea "本市行政区域内" = .yes ∧
      (e check_106b3a7d4343_2).excluded = .no ∧
      ((e check_106b3a7d4343_2).primary "的文明行为促进工作" = .yes ∨ extensionFact check_106b3a7d4343_2 (e check_106b3a7d4343_2) = .yes) :=
  review_iff check_106b3a7d4343_2 e
example : tests check_106b3a7d4343_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
