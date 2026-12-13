import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第二十二条（节选）　违反本条例第十四条规定的，分别由城市规划、建设、环境保护、工商行政管理等主管部门依照有关法律、法规处罚。
同版引条前件
-/
def check_86ca08137400_22 : Rule :=
  ⟨⟨"86ca08137400", 14, 0, 0⟩, "分别由城市规划、建设、环境保护、工商行政管理等主管部门依照有关法律、法规处罚"⟩
theorem rule_86ca08137400_22 (e : Evidence) :
    review check_86ca08137400_22 e = .triggerMatched ↔
      e.basis = check_86ca08137400_22.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_86ca08137400_22.remainder = .yes :=
  trigger_iff check_86ca08137400_22 e
example : tests check_86ca08137400_22 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第三十七条（节选）　违反本条例第二十条规定，在临时占用湿地上修建永久性建筑物，或者临时占用湿地期满后没有恢复湿地面积和生态条件的，由有关部门依照土地管理、水资源管理、河道管理、湖泊保护、森林等法律、法规的规定处罚。
同版引条前件
-/
def check_e1a12cb1528a_37 : Rule :=
  ⟨⟨"e1a12cb1528a", 20, 0, 0⟩, "在临时占用湿地上修建永久性建筑物，或者临时占用湿地期满后没有恢复湿地面积和生态条件的，由有关部门依照土地管理、水资源管理、河道管理、湖泊保护、森林等法律、法规的规定处罚"⟩
theorem rule_e1a12cb1528a_37 (e : Evidence) :
    review check_e1a12cb1528a_37 e = .triggerMatched ↔
      e.basis = check_e1a12cb1528a_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e1a12cb1528a_37.remainder = .yes :=
  trigger_iff check_e1a12cb1528a_37 e
example : tests check_e1a12cb1528a_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
