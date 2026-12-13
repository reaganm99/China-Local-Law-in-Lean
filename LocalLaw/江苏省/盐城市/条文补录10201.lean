import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第五十一条（节选）　违反本条例第四十六条规定，旅游者在旅游过程中，对社会秩序和公共安全造成妨害的，依法追究其法律责任。
同版引条前件
-/
def check_823df23ae0bf_51 : Rule :=
  ⟨⟨"823df23ae0bf", 46, 0, 0⟩, "旅游者在旅游过程中，对社会秩序和公共安全造成妨害的，依法追究其法律责任"⟩
theorem rule_823df23ae0bf_51 (e : Evidence) :
    review check_823df23ae0bf_51 e = .triggerMatched ↔
      e.basis = check_823df23ae0bf_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_823df23ae0bf_51.remainder = .yes :=
  trigger_iff check_823df23ae0bf_51 e
example : tests check_823df23ae0bf_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第四十条（节选）　违反本条例第二十七条规定，在临时占用湿地上修建永久性建筑物，或者临时占用湿地期满后没有恢复湿地面积和生态条件的，由有关部门依照土地管理、水资源管理、河道管理、水库管理、湖泊保护、森林、海域使用管理等法律、法规的规定处罚。
同版引条前件
-/
def check_621d53efe274_40 : Rule :=
  ⟨⟨"621d53efe274", 27, 0, 0⟩, "在临时占用湿地上修建永久性建筑物，或者临时占用湿地期满后没有恢复湿地面积和生态条件的，由有关部门依照土地管理、水资源管理、河道管理、水库管理、湖泊保护、森林、海域使用管理等法律、法规的规定处罚"⟩
theorem rule_621d53efe274_40 (e : Evidence) :
    review check_621d53efe274_40 e = .triggerMatched ↔
      e.basis = check_621d53efe274_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_621d53efe274_40.remainder = .yes :=
  trigger_iff check_621d53efe274_40 e
example : tests check_621d53efe274_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
