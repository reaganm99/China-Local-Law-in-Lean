import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十五条（节选）　违反本条例第二十六条第二款规定，不按约定自行拆除原有房屋并退还宅基地的，由有关部门依照《中华人民共和国土地管理法》第七十八条的规定进行处理。
同版引款前件
-/
def check_3b9c2e28eaf3_35 : Rule :=
  ⟨⟨"3b9c2e28eaf3", 26, 2, 0⟩, "不按约定自行拆除原有房屋并退还宅基地的，由有关部门依照《中华人民共和国土地管理法》第七十八条的规定进行处理"⟩
theorem rule_3b9c2e28eaf3_35 (e : Evidence) :
    review check_3b9c2e28eaf3_35 e = .triggerMatched ↔
      e.basis = check_3b9c2e28eaf3_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3b9c2e28eaf3_35.remainder = .yes :=
  trigger_iff check_3b9c2e28eaf3_35 e
example : tests check_3b9c2e28eaf3_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十九条（节选）　违反本条例第十七条第一款规定的，由南雄市人民政府有关行政主管部门依照《中华人民共和国城乡规划法》等有关法律法规规定处理。
同版引款前件
-/
def check_53ddcadd0308_29 : Rule :=
  ⟨⟨"53ddcadd0308", 17, 1, 0⟩, "由南雄市人民政府有关行政主管部门依照《中华人民共和国城乡规划法》等有关法律法规规定处理"⟩
theorem rule_53ddcadd0308_29 (e : Evidence) :
    review check_53ddcadd0308_29 e = .triggerMatched ↔
      e.basis = check_53ddcadd0308_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_53ddcadd0308_29.remainder = .yes :=
  trigger_iff check_53ddcadd0308_29 e
example : tests check_53ddcadd0308_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
