import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第四十六条（节选）　违反本条例第十六条第二款规定，凡不符合市容管理标准的建（构）筑物或者设施，由规划行政主管部门会同市容和环境卫生主管部门，责令有关单位和个人限期改造或者拆除。
同版引款前件
-/
def check_c6fdfacb15a4_46 : Rule :=
  ⟨⟨"c6fdfacb15a4", 16, 2, 0⟩, "凡不符合市容管理标准的建（构）筑物或者设施，由规划行政主管部门会同市容和环境卫生主管部门，责令有关单位和个人限期改造或者拆除"⟩
theorem rule_c6fdfacb15a4_46 (e : Evidence) :
    review check_c6fdfacb15a4_46 e = .triggerMatched ↔
      e.basis = check_c6fdfacb15a4_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c6fdfacb15a4_46.remainder = .yes :=
  trigger_iff check_c6fdfacb15a4_46 e
example : tests check_c6fdfacb15a4_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三十五条（节选）　违反本条例第十三条规定的，由县级以上人民政府林业和草原主管部门或者其他有关部门依照有关法律、法规的规定处罚。
同版引条前件
-/
def check_f5e18b26812c_35 : Rule :=
  ⟨⟨"f5e18b26812c", 13, 0, 0⟩, "由县级以上人民政府林业和草原主管部门或者其他有关部门依照有关法律、法规的规定处罚"⟩
theorem rule_f5e18b26812c_35 (e : Evidence) :
    review check_f5e18b26812c_35 e = .triggerMatched ↔
      e.basis = check_f5e18b26812c_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f5e18b26812c_35.remainder = .yes :=
  trigger_iff check_f5e18b26812c_35 e
example : tests check_f5e18b26812c_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
