import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第四十九条（节选）　违反本条例第三十三条规定的，由自治州、县（市）人民政府林业和草原行政主管部门责令停止违法行为，对个人处五百元以上二千元以下罚款，对单位处一万元以上三万元以下罚款，造成损害的，依法赔偿损失。
同版引条前件
-/
def check_e735523eaed2_49 : Rule :=
  ⟨⟨"e735523eaed2", 33, 0, 0⟩, "由自治州、县（市）人民政府林业和草原行政主管部门责令停止违法行为，对个人处五百元以上二千元以下罚款，对单位处一万元以上三万元以下罚款，造成损害的，依法赔偿损失"⟩
theorem rule_e735523eaed2_49 (e : Evidence) :
    review check_e735523eaed2_49 e = .triggerMatched ↔
      e.basis = check_e735523eaed2_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e735523eaed2_49.remainder = .yes :=
  trigger_iff check_e735523eaed2_49 e
example : tests check_e735523eaed2_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
