import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第三十条（节选）　违反本条例第二十一条规定，损坏公园绿地树木花草和绿化设施，擅自迁移、砍伐树木，砍伐或者擅自迁移古树名木的，依照《广东省城市绿化条例》有关规定处理。
同版引条前件
-/
def check_556298360920_30 : Rule :=
  ⟨⟨"556298360920", 21, 0, 0⟩, "损坏公园绿地树木花草和绿化设施，擅自迁移、砍伐树木，砍伐或者擅自迁移古树名木的，依照《广东省城市绿化条例》有关规定处理"⟩
theorem rule_556298360920_30 (e : Evidence) :
    review check_556298360920_30 e = .triggerMatched ↔
      e.basis = check_556298360920_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_556298360920_30.remainder = .yes :=
  trigger_iff check_556298360920_30 e
example : tests check_556298360920_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第二十三条（节选）　违反本规定第九条规定，违法设置排污口的，由生态环境主管部门依据《中华人民共和国水污染防治法》、《中华人民共和国海洋环境保护法》有关规定处理。
同版引条前件
-/
def check_9c88f3b46281_23 : Rule :=
  ⟨⟨"9c88f3b46281", 9, 0, 0⟩, "违法设置排污口的，由生态环境主管部门依据《中华人民共和国水污染防治法》、《中华人民共和国海洋环境保护法》有关规定处理"⟩
theorem rule_9c88f3b46281_23 (e : Evidence) :
    review check_9c88f3b46281_23 e = .triggerMatched ↔
      e.basis = check_9c88f3b46281_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9c88f3b46281_23.remainder = .yes :=
  trigger_iff check_9c88f3b46281_23 e
example : tests check_9c88f3b46281_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
