import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第四十八条（节选）　违反本办法第三十五条规定的，由市、县（市）市容环境卫生行政管理部门责令其停止违法行为，并处以三万元的罚款。
同版引条前件
-/
def check_010ccf4d1ae8_48 : Rule :=
  ⟨⟨"010ccf4d1ae8", 35, 0, 0⟩, "由市、县（市）市容环境卫生行政管理部门责令其停止违法行为，并处以三万元的罚款"⟩
theorem rule_010ccf4d1ae8_48 (e : Evidence) :
    review check_010ccf4d1ae8_48 e = .triggerMatched ↔
      e.basis = check_010ccf4d1ae8_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_010ccf4d1ae8_48.remainder = .yes :=
  trigger_iff check_010ccf4d1ae8_48 e
example : tests check_010ccf4d1ae8_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十二条（节选）　违反本条例第十五条规定，损害市容和环境卫生的，依照国务院《城市市容和环境卫生管理条例》《长沙市城市市容和环境卫生管理办法》等规定进行处理。
同版引条前件
-/
def check_e183ce488332_32 : Rule :=
  ⟨⟨"e183ce488332", 15, 0, 0⟩, "损害市容和环境卫生的，依照国务院《城市市容和环境卫生管理条例》《长沙市城市市容和环境卫生管理办法》等规定进行处理"⟩
theorem rule_e183ce488332_32 (e : Evidence) :
    review check_e183ce488332_32 e = .triggerMatched ↔
      e.basis = check_e183ce488332_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e183ce488332_32.remainder = .yes :=
  trigger_iff check_e183ce488332_32 e
example : tests check_e183ce488332_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第二十五条（节选）　违反本条例第十一条第（一）项规定，新建、扩建与供水设施和保护水源无关的建设项目的，由浏阳市人民政府或者长沙市人民政府依法责令停业或者关闭。
同版引项前件
-/
def check_d35091af297d_25 : Rule :=
  ⟨⟨"d35091af297d", 11, 0, 1⟩, "新建、扩建与供水设施和保护水源无关的建设项目的，由浏阳市人民政府或者长沙市人民政府依法责令停业或者关闭"⟩
theorem rule_d35091af297d_25 (e : Evidence) :
    review check_d35091af297d_25 e = .triggerMatched ↔
      e.basis = check_d35091af297d_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d35091af297d_25.remainder = .yes :=
  trigger_iff check_d35091af297d_25 e
example : tests check_d35091af297d_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
