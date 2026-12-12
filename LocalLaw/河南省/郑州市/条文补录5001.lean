import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二条（节选）　本市行政区域内的不动产登记服务及其相关活动，适用本条例。
地域与主事项核对
-/
def check_6aed884532a2_2 : Rule := ⟨"本市行政区域内", "的不动产登记服务及其相关活动", none⟩
theorem rule_6aed884532a2_2 (e : Evidence) :
    matched (review check_6aed884532a2_2 e) ↔ (e check_6aed884532a2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6aed884532a2_2).excluded = .no ∧
      ((e check_6aed884532a2_2).primary "的不动产登记服务及其相关活动" = .yes ∨ extensionFact check_6aed884532a2_2 (e check_6aed884532a2_2) = .yes) :=
  review_iff check_6aed884532a2_2 e
example : tests check_6aed884532a2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二条（节选）　本市行政区域内大气污染防治工作适用本条例。
地域与主事项核对
-/
def check_9879d3c21ec6_2 : Rule := ⟨"本市行政区域内", "大气污染防治工作", none⟩
theorem rule_9879d3c21ec6_2 (e : Evidence) :
    matched (review check_9879d3c21ec6_2 e) ↔ (e check_9879d3c21ec6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9879d3c21ec6_2).excluded = .no ∧
      ((e check_9879d3c21ec6_2).primary "大气污染防治工作" = .yes ∨ extensionFact check_9879d3c21ec6_2 (e check_9879d3c21ec6_2) = .yes) :=
  review_iff check_9879d3c21ec6_2 e
example : tests check_9879d3c21ec6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二条（节选）　本市行政区域内文明行为促进工作适用本条例。
地域与主事项核对
-/
def check_e743afd45c70_2 : Rule := ⟨"本市行政区域内", "文明行为促进工作", none⟩
theorem rule_e743afd45c70_2 (e : Evidence) :
    matched (review check_e743afd45c70_2 e) ↔ (e check_e743afd45c70_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e743afd45c70_2).excluded = .no ∧
      ((e check_e743afd45c70_2).primary "文明行为促进工作" = .yes ∨ extensionFact check_e743afd45c70_2 (e check_e743afd45c70_2) = .yes) :=
  review_iff check_e743afd45c70_2 e
example : tests check_e743afd45c70_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二条（节选）　本市行政区域内极端天气应对工作适用本条例。
地域与主事项核对
-/
def check_9eb365395497_2 : Rule := ⟨"本市行政区域内", "极端天气应对工作", none⟩
theorem rule_9eb365395497_2 (e : Evidence) :
    matched (review check_9eb365395497_2 e) ↔ (e check_9eb365395497_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9eb365395497_2).excluded = .no ∧
      ((e check_9eb365395497_2).primary "极端天气应对工作" = .yes ∨ extensionFact check_9eb365395497_2 (e check_9eb365395497_2) = .yes) :=
  review_iff check_9eb365395497_2 e
example : tests check_9eb365395497_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二条（节选）　本市行政区域内的消防工作适用本条例。
地域与主事项核对
-/
def check_7c90de807578_2 : Rule := ⟨"本市行政区域内", "的消防工作", none⟩
theorem rule_7c90de807578_2 (e : Evidence) :
    matched (review check_7c90de807578_2 e) ↔ (e check_7c90de807578_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7c90de807578_2).excluded = .no ∧
      ((e check_7c90de807578_2).primary "的消防工作" = .yes ∨ extensionFact check_7c90de807578_2 (e check_7c90de807578_2) = .yes) :=
  review_iff check_7c90de807578_2 e
example : tests check_7c90de807578_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第二条（节选）　本条例适用于本市行政区域内湿地的规划、建设、保护、利用和监督管理工作。
地域和管理活动扩展核对
-/
def check_2f7b9219ebfa_2 : Rule := ⟨"本市行政区域内", "湿地的规划、建设、保护、利用", (some "和监督管理工作")⟩
theorem rule_2f7b9219ebfa_2 (e : Evidence) :
    matched (review check_2f7b9219ebfa_2 e) ↔ (e check_2f7b9219ebfa_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2f7b9219ebfa_2).excluded = .no ∧
      ((e check_2f7b9219ebfa_2).primary "湿地的规划、建设、保护、利用" = .yes ∨ extensionFact check_2f7b9219ebfa_2 (e check_2f7b9219ebfa_2) = .yes) :=
  review_iff check_2f7b9219ebfa_2 e
example : tests check_2f7b9219ebfa_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三条（节选）　本市行政区域内生态林的规划、建设、保护和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_ffd240a1b87f_3 : Rule := ⟨"本市行政区域内", "生态林的规划、建设、保护", (some "和管理")⟩
theorem rule_ffd240a1b87f_3 (e : Evidence) :
    matched (review check_ffd240a1b87f_3 e) ↔ (e check_ffd240a1b87f_3).withinArea "本市行政区域内" = .yes ∧
      (e check_ffd240a1b87f_3).excluded = .no ∧
      ((e check_ffd240a1b87f_3).primary "生态林的规划、建设、保护" = .yes ∨ extensionFact check_ffd240a1b87f_3 (e check_ffd240a1b87f_3) = .yes) :=
  review_iff check_ffd240a1b87f_3 e
example : tests check_ffd240a1b87f_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
