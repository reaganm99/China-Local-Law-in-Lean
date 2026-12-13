import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十七条（节选）　违反本条例第十五条第二款规定的，责令其限期完成，并处未完成绿化建设面积应投资额两倍的罚款。
同版引款前件
-/
def check_1639ddf492bc_27 : Rule :=
  ⟨⟨"1639ddf492bc", 15, 2, 0⟩, "责令其限期完成，并处未完成绿化建设面积应投资额两倍的罚款"⟩
theorem rule_1639ddf492bc_27 (e : Evidence) :
    review check_1639ddf492bc_27 e = .triggerMatched ↔
      e.basis = check_1639ddf492bc_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1639ddf492bc_27.remainder = .yes :=
  trigger_iff check_1639ddf492bc_27 e
example : tests check_1639ddf492bc_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二十九条（节选）　违反本条例第十八条规定的，责令其限期改正，并处所占绿化用地面积每平方米五至十元的罚款。
同版引条前件
-/
def check_1639ddf492bc_29 : Rule :=
  ⟨⟨"1639ddf492bc", 18, 0, 0⟩, "责令其限期改正，并处所占绿化用地面积每平方米五至十元的罚款"⟩
theorem rule_1639ddf492bc_29 (e : Evidence) :
    review check_1639ddf492bc_29 e = .triggerMatched ↔
      e.basis = check_1639ddf492bc_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1639ddf492bc_29.remainder = .yes :=
  trigger_iff check_1639ddf492bc_29 e
example : tests check_1639ddf492bc_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第三十三条（节选）　违反本条例第二十条规定，由市、县（区）人民政府相关部门依据职权，责令其纠正违法行为，赔偿损失，采取补救措施，并依照有关法律、法规的规定给予处罚。
同版引条前件
-/
def check_f146e5a771be_33 : Rule :=
  ⟨⟨"f146e5a771be", 20, 0, 0⟩, "由市、县（区）人民政府相关部门依据职权，责令其纠正违法行为，赔偿损失，采取补救措施，并依照有关法律、法规的规定给予处罚"⟩
theorem rule_f146e5a771be_33 (e : Evidence) :
    review check_f146e5a771be_33 e = .triggerMatched ↔
      e.basis = check_f146e5a771be_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f146e5a771be_33.remainder = .yes :=
  trigger_iff check_f146e5a771be_33 e
example : tests check_f146e5a771be_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
