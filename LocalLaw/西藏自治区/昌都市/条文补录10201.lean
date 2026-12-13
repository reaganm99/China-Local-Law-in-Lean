import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第六十四条（节选）　违反本条例第四十六条规定的，责令限期改正，逾期不改正的，对个人可处以城市生活垃圾处理费三倍以上且不超过一千元的罚款，对单位可处以城市生活垃圾处理费三倍以上且不超过三万元的罚款。
同版引条前件
-/
def check_aca150766727_64 : Rule :=
  ⟨⟨"aca150766727", 46, 0, 0⟩, "责令限期改正，逾期不改正的，对个人可处以城市生活垃圾处理费三倍以上且不超过一千元的罚款，对单位可处以城市生活垃圾处理费三倍以上且不超过三万元的罚款"⟩
theorem rule_aca150766727_64 (e : Evidence) :
    review check_aca150766727_64 e = .triggerMatched ↔
      e.basis = check_aca150766727_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_aca150766727_64.remainder = .yes :=
  trigger_iff check_aca150766727_64 e
example : tests check_aca150766727_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
