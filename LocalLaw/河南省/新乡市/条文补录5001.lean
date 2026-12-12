import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二条（节选）　本市行政区域内不可移动文物的保护、利用、管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_0b76e1a64b9a_2 : Rule := ⟨"本市行政区域内", "不可移动文物的保护、利用、管理及其相关活动", none⟩
theorem rule_0b76e1a64b9a_2 (e : Evidence) :
    matched (review check_0b76e1a64b9a_2 e) ↔ (e check_0b76e1a64b9a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0b76e1a64b9a_2).excluded = .no ∧
      ((e check_0b76e1a64b9a_2).primary "不可移动文物的保护、利用、管理及其相关活动" = .yes ∨ extensionFact check_0b76e1a64b9a_2 (e check_0b76e1a64b9a_2) = .yes) :=
  review_iff check_0b76e1a64b9a_2 e
example : tests check_0b76e1a64b9a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二条（节选）　本市行政区域内卫河流域的水生态保护和水灾害防治及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_83843349cb10_2 : Rule := ⟨"本市行政区域内", "卫河流域的水生态保护和水灾害防治及其监督管理等活动", none⟩
theorem rule_83843349cb10_2 (e : Evidence) :
    matched (review check_83843349cb10_2 e) ↔ (e check_83843349cb10_2).withinArea "本市行政区域内" = .yes ∧
      (e check_83843349cb10_2).excluded = .no ∧
      ((e check_83843349cb10_2).primary "卫河流域的水生态保护和水灾害防治及其监督管理等活动" = .yes ∨ extensionFact check_83843349cb10_2 (e check_83843349cb10_2) = .yes) :=
  review_iff check_83843349cb10_2 e
example : tests check_83843349cb10_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第二条（节选）　本市行政区域内古树名木的保护、管理适用本条例。
地域与主事项核对
-/
def check_41c80db29a2b_2 : Rule := ⟨"本市行政区域内", "古树名木的保护、管理", none⟩
theorem rule_41c80db29a2b_2 (e : Evidence) :
    matched (review check_41c80db29a2b_2 e) ↔ (e check_41c80db29a2b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_41c80db29a2b_2).excluded = .no ∧
      ((e check_41c80db29a2b_2).primary "古树名木的保护、管理" = .yes ∨ extensionFact check_41c80db29a2b_2 (e check_41c80db29a2b_2) = .yes) :=
  review_iff check_41c80db29a2b_2 e
example : tests check_41c80db29a2b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二条（节选）　本条例适用于本市行政区域内实行城市化管理区域的市容和环境卫生管理活动。
地域与主事项核对
-/
def check_c7acdcf67786_2 : Rule := ⟨"本市行政区域内", "实行城市化管理区域的市容和环境卫生管理活动", none⟩
theorem rule_c7acdcf67786_2 (e : Evidence) :
    matched (review check_c7acdcf67786_2 e) ↔ (e check_c7acdcf67786_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c7acdcf67786_2).excluded = .no ∧
      ((e check_c7acdcf67786_2).primary "实行城市化管理区域的市容和环境卫生管理活动" = .yes ∨ extensionFact check_c7acdcf67786_2 (e check_c7acdcf67786_2) = .yes) :=
  review_iff check_c7acdcf67786_2 e
example : tests check_c7acdcf67786_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_91996095d3f3_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_91996095d3f3_2 (e : Evidence) :
    matched (review check_91996095d3f3_2 e) ↔ (e check_91996095d3f3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_91996095d3f3_2).excluded = .no ∧
      ((e check_91996095d3f3_2).primary "的大气污染防治" = .yes ∨ extensionFact check_91996095d3f3_2 (e check_91996095d3f3_2) = .yes) :=
  review_iff check_91996095d3f3_2 e
example : tests check_91996095d3f3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二条（节选）　本市行政区域内的自然河道、人工水道、行洪区、蓄滞洪区的规划、保护、治理及其他相关管理活动，适用本条例。
地域与主事项核对
-/
def check_1804721f0bae_2 : Rule := ⟨"本市行政区域内", "的自然河道、人工水道、行洪区、蓄滞洪区的规划、保护、治理及其他相关管理活动", none⟩
theorem rule_1804721f0bae_2 (e : Evidence) :
    matched (review check_1804721f0bae_2 e) ↔ (e check_1804721f0bae_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1804721f0bae_2).excluded = .no ∧
      ((e check_1804721f0bae_2).primary "的自然河道、人工水道、行洪区、蓄滞洪区的规划、保护、治理及其他相关管理活动" = .yes ∨ extensionFact check_1804721f0bae_2 (e check_1804721f0bae_2) = .yes) :=
  review_iff check_1804721f0bae_2 e
example : tests check_1804721f0bae_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第二条（节选）　本市行政区域内社会治理网格化服务管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_b000c7a555cc_2 : Rule := ⟨"本市行政区域内", "社会治理网格化服务管理及其相关活动", none⟩
theorem rule_b000c7a555cc_2 (e : Evidence) :
    matched (review check_b000c7a555cc_2 e) ↔ (e check_b000c7a555cc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b000c7a555cc_2).excluded = .no ∧
      ((e check_b000c7a555cc_2).primary "社会治理网格化服务管理及其相关活动" = .yes ∨ extensionFact check_b000c7a555cc_2 (e check_b000c7a555cc_2) = .yes) :=
  review_iff check_b000c7a555cc_2 e
example : tests check_b000c7a555cc_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
