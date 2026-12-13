import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十条（节选）　违反本条例第十八条规定的，监督检查部门应当责令停止违法行为，根据情节处以五千元至五万元的罚款。
同版引条前件
-/
def check_3d6bc906a97c_40 : Rule :=
  ⟨⟨"3d6bc906a97c", 18, 0, 0⟩, "监督检查部门应当责令停止违法行为，根据情节处以五千元至五万元的罚款"⟩
theorem rule_3d6bc906a97c_40 (e : Evidence) :
    review check_3d6bc906a97c_40 e = .triggerMatched ↔
      e.basis = check_3d6bc906a97c_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d6bc906a97c_40.remainder = .yes :=
  trigger_iff check_3d6bc906a97c_40 e
example : tests check_3d6bc906a97c_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十一条（节选）　违反本条例第十九条规定的，监督检查部门应当责令停止违法行为，并根据情节处以一千元至二万元的罚款。
同版引条前件
-/
def check_3d6bc906a97c_41 : Rule :=
  ⟨⟨"3d6bc906a97c", 19, 0, 0⟩, "监督检查部门应当责令停止违法行为，并根据情节处以一千元至二万元的罚款"⟩
theorem rule_3d6bc906a97c_41 (e : Evidence) :
    review check_3d6bc906a97c_41 e = .triggerMatched ↔
      e.basis = check_3d6bc906a97c_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d6bc906a97c_41.remainder = .yes :=
  trigger_iff check_3d6bc906a97c_41 e
example : tests check_3d6bc906a97c_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十二条（节选）　违反本条例第二十条规定的，监督检查部门应当责令停止违法行为，可根据情节处以一万元至十万元的罚款。
同版引条前件
-/
def check_3d6bc906a97c_42 : Rule :=
  ⟨⟨"3d6bc906a97c", 20, 0, 0⟩, "监督检查部门应当责令停止违法行为，可根据情节处以一万元至十万元的罚款"⟩
theorem rule_3d6bc906a97c_42 (e : Evidence) :
    review check_3d6bc906a97c_42 e = .triggerMatched ↔
      e.basis = check_3d6bc906a97c_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d6bc906a97c_42.remainder = .yes :=
  trigger_iff check_3d6bc906a97c_42 e
example : tests check_3d6bc906a97c_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第四十条（节选）　违反本条例第十七条第一款规定，除抚育更新性质的采伐外，批准采伐防风固沙林网、林带的，对直接负责的主管人员和其他直接责任人员，由相关有权机关依法给予处分。
同版引款前件
-/
def check_e821804081ee_40 : Rule :=
  ⟨⟨"e821804081ee", 17, 1, 0⟩, "除抚育更新性质的采伐外，批准采伐防风固沙林网、林带的，对直接负责的主管人员和其他直接责任人员，由相关有权机关依法给予处分"⟩
theorem rule_e821804081ee_40 (e : Evidence) :
    review check_e821804081ee_40 e = .triggerMatched ↔
      e.basis = check_e821804081ee_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e821804081ee_40.remainder = .yes :=
  trigger_iff check_e821804081ee_40 e
example : tests check_e821804081ee_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
