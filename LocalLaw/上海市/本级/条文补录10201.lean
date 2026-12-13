import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十八条（节选）　违反本条例第九条第二款规定，对未提供专利检索报告的项目给予立项、认定或者授奖的，由其所在单位或者上级主管部门对直接责任人员依法给予行政处分。
同版引款前件
-/
def check_2bfa62861a85_28 : Rule :=
  ⟨⟨"2bfa62861a85", 9, 2, 0⟩, "对未提供专利检索报告的项目给予立项、认定或者授奖的，由其所在单位或者上级主管部门对直接责任人员依法给予行政处分"⟩
theorem rule_2bfa62861a85_28 (e : Evidence) :
    review check_2bfa62861a85_28 e = .triggerMatched ↔
      e.basis = check_2bfa62861a85_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2bfa62861a85_28.remainder = .yes :=
  trigger_iff check_2bfa62861a85_28 e
example : tests check_2bfa62861a85_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十一条（节选）　违反本条例第六十条规定，不按规定交纳车辆通行费的，公路经营企业有权拒绝其通行，并要求其补交应交纳的车辆通行费。
同版引条前件
-/
def check_a738fb39af4d_71 : Rule :=
  ⟨⟨"a738fb39af4d", 60, 0, 0⟩, "不按规定交纳车辆通行费的，公路经营企业有权拒绝其通行，并要求其补交应交纳的车辆通行费"⟩
theorem rule_a738fb39af4d_71 (e : Evidence) :
    review check_a738fb39af4d_71 e = .triggerMatched ↔
      e.basis = check_a738fb39af4d_71.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a738fb39af4d_71.remainder = .yes :=
  trigger_iff check_a738fb39af4d_71 e
example : tests check_a738fb39af4d_71 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第七十七条（节选）　违反本条例第二十三条第二款规定，列入淘汰名录的行业、工艺或者设备逾期未调整或者淘汰的，相关企业由市或者区经济信息化行政管理部门报请同级人民政府责令停业、关闭。
同版引款前件
-/
def check_8cf39f0bccc5_77 : Rule :=
  ⟨⟨"8cf39f0bccc5", 23, 2, 0⟩, "列入淘汰名录的行业、工艺或者设备逾期未调整或者淘汰的，相关企业由市或者区经济信息化行政管理部门报请同级人民政府责令停业、关闭"⟩
theorem rule_8cf39f0bccc5_77 (e : Evidence) :
    review check_8cf39f0bccc5_77 e = .triggerMatched ↔
      e.basis = check_8cf39f0bccc5_77.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8cf39f0bccc5_77.remainder = .yes :=
  trigger_iff check_8cf39f0bccc5_77 e
example : tests check_8cf39f0bccc5_77 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第八十九条（节选）　违反本条例第四十二条第三款规定，将维修后污染物排放仍超过规定排放标准的机动车交付使用的，由交通行政管理部门依照有关法律、法规处理。
同版引款前件
-/
def check_8cf39f0bccc5_89 : Rule :=
  ⟨⟨"8cf39f0bccc5", 42, 3, 0⟩, "将维修后污染物排放仍超过规定排放标准的机动车交付使用的，由交通行政管理部门依照有关法律、法规处理"⟩
theorem rule_8cf39f0bccc5_89 (e : Evidence) :
    review check_8cf39f0bccc5_89 e = .triggerMatched ↔
      e.basis = check_8cf39f0bccc5_89.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8cf39f0bccc5_89.remainder = .yes :=
  trigger_iff check_8cf39f0bccc5_89 e
example : tests check_8cf39f0bccc5_89 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十五条（节选）　违反本条例第二十条第一款规定的，由市卫生健康行政部门没收违法所得，并处违法所得三至五倍的罚款。
同版引款前件
-/
def check_ab8a3b0368e8_25 : Rule :=
  ⟨⟨"ab8a3b0368e8", 20, 1, 0⟩, "由市卫生健康行政部门没收违法所得，并处违法所得三至五倍的罚款"⟩
theorem rule_ab8a3b0368e8_25 (e : Evidence) :
    review check_ab8a3b0368e8_25 e = .triggerMatched ↔
      e.basis = check_ab8a3b0368e8_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ab8a3b0368e8_25.remainder = .yes :=
  trigger_iff check_ab8a3b0368e8_25 e
example : tests check_ab8a3b0368e8_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十八条（节选）　违反本条例第十条第二款规定，无正当理由调整职工一方协商代表工作岗位的，经协商代表本人提出，企业应当恢复其原工作岗位。
同版引款前件
-/
def check_1a6e6038a7bd_38 : Rule :=
  ⟨⟨"1a6e6038a7bd", 10, 2, 0⟩, "无正当理由调整职工一方协商代表工作岗位的，经协商代表本人提出，企业应当恢复其原工作岗位"⟩
theorem rule_1a6e6038a7bd_38 (e : Evidence) :
    review check_1a6e6038a7bd_38 e = .triggerMatched ↔
      e.basis = check_1a6e6038a7bd_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1a6e6038a7bd_38.remainder = .yes :=
  trigger_iff check_1a6e6038a7bd_38 e
example : tests check_1a6e6038a7bd_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
