import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第二十五条（节选）　违反本条例第十九条规定的，由当地宗教事务部门会同炳灵寺石窟保护管理机构批评教育、责令改正。
同版引条前件
-/
def check_7e3216d586dd_25 : Rule :=
  ⟨⟨"7e3216d586dd", 19, 0, 0⟩, "由当地宗教事务部门会同炳灵寺石窟保护管理机构批评教育、责令改正"⟩
theorem rule_7e3216d586dd_25 (e : Evidence) :
    review check_7e3216d586dd_25 e = .triggerMatched ↔
      e.basis = check_7e3216d586dd_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7e3216d586dd_25.remainder = .yes :=
  trigger_iff check_7e3216d586dd_25 e
example : tests check_7e3216d586dd_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第七十八条（节选）　违反本条例第五十三条的规定，高速公路经营管理单位在入口放行违法超限超载车辆驶入高速公路的，由交通运输主管部门没收放行车辆的全部通行费，并可以处每辆二千元的罚款。
同版引条前件
-/
def check_85b302223cfa_78 : Rule :=
  ⟨⟨"85b302223cfa", 53, 0, 0⟩, "高速公路经营管理单位在入口放行违法超限超载车辆驶入高速公路的，由交通运输主管部门没收放行车辆的全部通行费，并可以处每辆二千元的罚款"⟩
theorem rule_85b302223cfa_78 (e : Evidence) :
    review check_85b302223cfa_78 e = .triggerMatched ↔
      e.basis = check_85b302223cfa_78.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_85b302223cfa_78.remainder = .yes :=
  trigger_iff check_85b302223cfa_78 e
example : tests check_85b302223cfa_78 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第六十四条（节选）　违反本条例第十二条规定，擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，侵占、损害或者擅自拆除养老服务设施的，依照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规的规定予以处罚。
同版引条前件
-/
def check_cc23b9ca1c1b_64 : Rule :=
  ⟨⟨"cc23b9ca1c1b", 12, 0, 0⟩, "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，侵占、损害或者擅自拆除养老服务设施的，依照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律法规的规定予以处罚"⟩
theorem rule_cc23b9ca1c1b_64 (e : Evidence) :
    review check_cc23b9ca1c1b_64 e = .triggerMatched ↔
      e.basis = check_cc23b9ca1c1b_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cc23b9ca1c1b_64.remainder = .yes :=
  trigger_iff check_cc23b9ca1c1b_64 e
example : tests check_cc23b9ca1c1b_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第二十六条（节选）　违反本条例第十九条规定的，按照《森林防火条例》的有关规定处罚。
同版引条前件
-/
def check_1e1f4e18ed9e_26 : Rule :=
  ⟨⟨"1e1f4e18ed9e", 19, 0, 0⟩, "按照《森林防火条例》的有关规定处罚"⟩
theorem rule_1e1f4e18ed9e_26 (e : Evidence) :
    review check_1e1f4e18ed9e_26 e = .triggerMatched ↔
      e.basis = check_1e1f4e18ed9e_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1e1f4e18ed9e_26.remainder = .yes :=
  trigger_iff check_1e1f4e18ed9e_26 e
example : tests check_1e1f4e18ed9e_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
