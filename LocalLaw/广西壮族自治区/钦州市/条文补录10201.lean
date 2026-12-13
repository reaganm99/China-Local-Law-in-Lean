import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第三十条（节选）　违反本条例第二十一条的规定，收购无采矿许可证开采的坭兴陶土的，由市、县（区）人民政府工商行政管理部门按照管理权限没收收购的坭兴陶土和违法所得，可以并处违法所得一倍以下的罚款。
同版引条前件
-/
def check_5dae1cc927b7_30 : Rule :=
  ⟨⟨"5dae1cc927b7", 21, 0, 0⟩, "收购无采矿许可证开采的坭兴陶土的，由市、县（区）人民政府工商行政管理部门按照管理权限没收收购的坭兴陶土和违法所得，可以并处违法所得一倍以下的罚款"⟩
theorem rule_5dae1cc927b7_30 (e : Evidence) :
    review check_5dae1cc927b7_30 e = .triggerMatched ↔
      e.basis = check_5dae1cc927b7_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5dae1cc927b7_30.remainder = .yes :=
  trigger_iff check_5dae1cc927b7_30 e
example : tests check_5dae1cc927b7_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第三十一条（节选）　违反本条例第二十三条的规定，将采挖出的坭兴陶土用于填土或者随意丢弃的，由市、县（区）人民政府国土资源主管部门按照管理权限处损失价值一倍至三倍的罚款。
同版引条前件
-/
def check_5dae1cc927b7_31 : Rule :=
  ⟨⟨"5dae1cc927b7", 23, 0, 0⟩, "将采挖出的坭兴陶土用于填土或者随意丢弃的，由市、县（区）人民政府国土资源主管部门按照管理权限处损失价值一倍至三倍的罚款"⟩
theorem rule_5dae1cc927b7_31 (e : Evidence) :
    review check_5dae1cc927b7_31 e = .triggerMatched ↔
      e.basis = check_5dae1cc927b7_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5dae1cc927b7_31.remainder = .yes :=
  trigger_iff check_5dae1cc927b7_31 e
example : tests check_5dae1cc927b7_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
