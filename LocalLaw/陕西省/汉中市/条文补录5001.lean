import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第二条（节选）　在本市行政区域内从事农村供水用水及其相关监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_30ee02ec2b22_2 : Rule := ⟨"本市行政区域内", "从事农村供水用水", (some "及其相关监督管理活动")⟩
theorem rule_30ee02ec2b22_2 (e : Evidence) :
    matched (review check_30ee02ec2b22_2 e) ↔ (e check_30ee02ec2b22_2).withinArea "本市行政区域内" = .yes ∧
      (e check_30ee02ec2b22_2).excluded = .no ∧
      ((e check_30ee02ec2b22_2).primary "从事农村供水用水" = .yes ∨ extensionFact check_30ee02ec2b22_2 (e check_30ee02ec2b22_2) = .yes) :=
  review_iff check_30ee02ec2b22_2 e
example : tests check_30ee02ec2b22_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二条（节选）　本市行政区域内陕南民歌的保护传承、创新发展、传播交流等适用本条例。
地域与主事项核对
-/
def check_9d6f774e93e3_2 : Rule := ⟨"本市行政区域内", "陕南民歌的保护传承、创新发展、传播交流等", none⟩
theorem rule_9d6f774e93e3_2 (e : Evidence) :
    matched (review check_9d6f774e93e3_2 e) ↔ (e check_9d6f774e93e3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9d6f774e93e3_2).excluded = .no ∧
      ((e check_9d6f774e93e3_2).primary "陕南民歌的保护传承、创新发展、传播交流等" = .yes ∨ extensionFact check_9d6f774e93e3_2 (e check_9d6f774e93e3_2) = .yes) :=
  review_iff check_9d6f774e93e3_2 e
example : tests check_9d6f774e93e3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第二条（节选）　本市行政区域内汉中藤编的保护传承、产业发展等适用本条例。
地域与主事项核对
-/
def check_b990a0f55b61_2 : Rule := ⟨"本市行政区域内", "汉中藤编的保护传承、产业发展等", none⟩
theorem rule_b990a0f55b61_2 (e : Evidence) :
    matched (review check_b990a0f55b61_2 e) ↔ (e check_b990a0f55b61_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b990a0f55b61_2).excluded = .no ∧
      ((e check_b990a0f55b61_2).primary "汉中藤编的保护传承、产业发展等" = .yes ∨ extensionFact check_b990a0f55b61_2 (e check_b990a0f55b61_2) = .yes) :=
  review_iff check_b990a0f55b61_2 e
example : tests check_b990a0f55b61_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
