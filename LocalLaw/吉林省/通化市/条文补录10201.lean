import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第七十五条（节选）　违反本条例第六十条第二款规定，挪用专项维修资金的，由市、县（市）人民政府物业主管部门依法追回挪用的专项维修资金，没收违法所得，可以并处挪用金额两倍以下的罚款。
同版引款前件
-/
def check_60b93c32470a_75 : Rule :=
  ⟨⟨"60b93c32470a", 60, 2, 0⟩, "挪用专项维修资金的，由市、县（市）人民政府物业主管部门依法追回挪用的专项维修资金，没收违法所得，可以并处挪用金额两倍以下的罚款"⟩
theorem rule_60b93c32470a_75 (e : Evidence) :
    review check_60b93c32470a_75 e = .triggerMatched ↔
      e.basis = check_60b93c32470a_75.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_60b93c32470a_75.remainder = .yes :=
  trigger_iff check_60b93c32470a_75 e
example : tests check_60b93c32470a_75 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第四十条（节选）　违反本条例第八条第二款规定，新建住宅小区的社区综合服务设施未按照建设工程规划许可证规定进行建设的，依据《通化市城乡规划管理条例》第四十四条处理。
同版引款前件
-/
def check_4c18786bd49a_40 : Rule :=
  ⟨⟨"4c18786bd49a", 8, 2, 0⟩, "新建住宅小区的社区综合服务设施未按照建设工程规划许可证规定进行建设的，依据《通化市城乡规划管理条例》第四十四条处理"⟩
theorem rule_4c18786bd49a_40 (e : Evidence) :
    review check_4c18786bd49a_40 e = .triggerMatched ↔
      e.basis = check_4c18786bd49a_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4c18786bd49a_40.remainder = .yes :=
  trigger_iff check_4c18786bd49a_40 e
example : tests check_4c18786bd49a_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
