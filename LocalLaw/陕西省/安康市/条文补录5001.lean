import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二条（节选）　本市行政区域内12345热线的建设、运行、管理及其相关活动适用本条例。
地域与主事项核对
-/
def check_59eb8441898c_2 : Rule := ⟨"本市行政区域内", "12345热线的建设、运行、管理及其相关活动", none⟩
theorem rule_59eb8441898c_2 (e : Evidence) :
    matched (review check_59eb8441898c_2 e) ↔ (e check_59eb8441898c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_59eb8441898c_2).excluded = .no ∧
      ((e check_59eb8441898c_2).primary "12345热线的建设、运行、管理及其相关活动" = .yes ∨ extensionFact check_59eb8441898c_2 (e check_59eb8441898c_2) = .yes) :=
  review_iff check_59eb8441898c_2 e
example : tests check_59eb8441898c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二条（节选）　本条例适用于本市行政区域内河道（包括湖泊、人工水道、行洪区、蓄滞洪区）的整治、利用、保护及其相关的管理活动。
地域与主事项核对
-/
def check_37668a2b39dc_2 : Rule := ⟨"本市行政区域内", "河道（包括湖泊、人工水道、行洪区、蓄滞洪区）的整治、利用、保护及其相关的管理活动", none⟩
theorem rule_37668a2b39dc_2 (e : Evidence) :
    matched (review check_37668a2b39dc_2 e) ↔ (e check_37668a2b39dc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_37668a2b39dc_2).excluded = .no ∧
      ((e check_37668a2b39dc_2).primary "河道（包括湖泊、人工水道、行洪区、蓄滞洪区）的整治、利用、保护及其相关的管理活动" = .yes ∨ extensionFact check_37668a2b39dc_2 (e check_37668a2b39dc_2) = .yes) :=
  review_iff check_37668a2b39dc_2 e
example : tests check_37668a2b39dc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二条（节选）　本市行政区域内有关生态旅游的规划、开发、建设、经营、服务、管理等活动，适用本条例。
地域与主事项核对
-/
def check_4bfbf97d6eb8_2 : Rule := ⟨"本市行政区域内", "有关生态旅游的规划、开发、建设、经营、服务、管理等活动", none⟩
theorem rule_4bfbf97d6eb8_2 (e : Evidence) :
    matched (review check_4bfbf97d6eb8_2 e) ↔ (e check_4bfbf97d6eb8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4bfbf97d6eb8_2).excluded = .no ∧
      ((e check_4bfbf97d6eb8_2).primary "有关生态旅游的规划、开发、建设、经营、服务、管理等活动" = .yes ∨ extensionFact check_4bfbf97d6eb8_2 (e check_4bfbf97d6eb8_2) = .yes) :=
  review_iff check_4bfbf97d6eb8_2 e
example : tests check_4bfbf97d6eb8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第二条（节选）　本市行政区域内红色文化遗存的调查认定、保护管理、传承利用等活动，适用本条例。
地域与主事项核对
-/
def check_279066df337a_2 : Rule := ⟨"本市行政区域内", "红色文化遗存的调查认定、保护管理、传承利用等活动", none⟩
theorem rule_279066df337a_2 (e : Evidence) :
    matched (review check_279066df337a_2 e) ↔ (e check_279066df337a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_279066df337a_2).excluded = .no ∧
      ((e check_279066df337a_2).primary "红色文化遗存的调查认定、保护管理、传承利用等活动" = .yes ∨ extensionFact check_279066df337a_2 (e check_279066df337a_2) = .yes) :=
  review_iff check_279066df337a_2 e
example : tests check_279066df337a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第二条（节选）　本市行政区域内陕南民歌的保护传承、创新发展、传播交流等适用本条例。
地域与主事项核对
-/
def check_335dc8225a58_2 : Rule := ⟨"本市行政区域内", "陕南民歌的保护传承、创新发展、传播交流等", none⟩
theorem rule_335dc8225a58_2 (e : Evidence) :
    matched (review check_335dc8225a58_2 e) ↔ (e check_335dc8225a58_2).withinArea "本市行政区域内" = .yes ∧
      (e check_335dc8225a58_2).excluded = .no ∧
      ((e check_335dc8225a58_2).primary "陕南民歌的保护传承、创新发展、传播交流等" = .yes ∨ extensionFact check_335dc8225a58_2 (e check_335dc8225a58_2) = .yes) :=
  review_iff check_335dc8225a58_2 e
example : tests check_335dc8225a58_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
