import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第五十二条（节选）　违反本条例第三十九条第（五）项规定，在历史城区、历史文化街区、历史地段、历史建筑保护范围内燃放孔明灯等产生或者使用明火且不可控制的空中漂移物的，由城市管理执法主管部门处一百元罚款。
同版引项前件
-/
def check_9134ee6f3886_52 : Rule :=
  ⟨⟨"9134ee6f3886", 39, 0, 5⟩, "在历史城区、历史文化街区、历史地段、历史建筑保护范围内燃放孔明灯等产生或者使用明火且不可控制的空中漂移物的，由城市管理执法主管部门处一百元罚款"⟩
theorem rule_9134ee6f3886_52 (e : Evidence) :
    review check_9134ee6f3886_52 e = .triggerMatched ↔
      e.basis = check_9134ee6f3886_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9134ee6f3886_52.remainder = .yes :=
  trigger_iff check_9134ee6f3886_52 e
example : tests check_9134ee6f3886_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第五十一条（节选）　违反本条例第二十一条规定，在柳江干流和主要支流岸线外侧五百米内新建、改建、扩建重污染设施和项目的，由市、县（区）人民政府依法责令关闭或者拆除。
同版引条前件
-/
def check_ced97e37df00_51 : Rule :=
  ⟨⟨"ced97e37df00", 21, 0, 0⟩, "在柳江干流和主要支流岸线外侧五百米内新建、改建、扩建重污染设施和项目的，由市、县（区）人民政府依法责令关闭或者拆除"⟩
theorem rule_ced97e37df00_51 (e : Evidence) :
    review check_ced97e37df00_51 e = .triggerMatched ↔
      e.basis = check_ced97e37df00_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ced97e37df00_51.remainder = .yes :=
  trigger_iff check_ced97e37df00_51 e
example : tests check_ced97e37df00_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
