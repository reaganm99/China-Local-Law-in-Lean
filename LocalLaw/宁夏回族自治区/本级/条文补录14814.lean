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
第三十八条（节选）　违反本条例第十五条规定的，监督检查部门应当责令其停止违法行为，消除影响，并根据情节处以五千元至五万元的罚款。
同版引条前件
-/
def check_3d6bc906a97c_38 : Rule :=
  ⟨⟨"3d6bc906a97c", 15, 0, 0⟩, "监督检查部门应当责令其停止违法行为，消除影响，并根据情节处以五千元至五万元的罚款"⟩
theorem rule_3d6bc906a97c_38 (e : Evidence) :
    review check_3d6bc906a97c_38 e = .triggerMatched ↔
      e.basis = check_3d6bc906a97c_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d6bc906a97c_38.remainder = .yes :=
  trigger_iff check_3d6bc906a97c_38 e
example : tests check_3d6bc906a97c_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十三条（节选）　违反本条例第二十一条规定的，自治区或者设区的市监督检查部门应当责令停止违法行为，可根据情节处以五万元至二十万元的罚款。
同版引条前件
-/
def check_3d6bc906a97c_43 : Rule :=
  ⟨⟨"3d6bc906a97c", 21, 0, 0⟩, "自治区或者设区的市监督检查部门应当责令停止违法行为，可根据情节处以五万元至二十万元的罚款"⟩
theorem rule_3d6bc906a97c_43 (e : Evidence) :
    review check_3d6bc906a97c_43 e = .triggerMatched ↔
      e.basis = check_3d6bc906a97c_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d6bc906a97c_43.remainder = .yes :=
  trigger_iff check_3d6bc906a97c_43 e
example : tests check_3d6bc906a97c_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十五条（节选）　违反本条例第二十三条规定的，监督检查部门应当责令停止违法行为，可根据情节处以二万元至二十万元的罚款。
同版引条前件
-/
def check_3d6bc906a97c_45 : Rule :=
  ⟨⟨"3d6bc906a97c", 23, 0, 0⟩, "监督检查部门应当责令停止违法行为，可根据情节处以二万元至二十万元的罚款"⟩
theorem rule_3d6bc906a97c_45 (e : Evidence) :
    review check_3d6bc906a97c_45 e = .triggerMatched ↔
      e.basis = check_3d6bc906a97c_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3d6bc906a97c_45.remainder = .yes :=
  trigger_iff check_3d6bc906a97c_45 e
example : tests check_3d6bc906a97c_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十条（节选）　违反本条例第十条规定的，将未经验收或者验收不合格的水工程投入使用的，由县级以上人民政府水行政主管部门责令停止使用，并责令原建设单位采取补救措施，限期验收，对建设单位处以工程合同款百分之二以上百分之四以下罚款。
同版引条前件
-/
def check_1c7120a31bcb_40 : Rule :=
  ⟨⟨"1c7120a31bcb", 10, 0, 0⟩, "将未经验收或者验收不合格的水工程投入使用的，由县级以上人民政府水行政主管部门责令停止使用，并责令原建设单位采取补救措施，限期验收，对建设单位处以工程合同款百分之二以上百分之四以下罚款"⟩
theorem rule_1c7120a31bcb_40 (e : Evidence) :
    review check_1c7120a31bcb_40 e = .triggerMatched ↔
      e.basis = check_1c7120a31bcb_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1c7120a31bcb_40.remainder = .yes :=
  trigger_iff check_1c7120a31bcb_40 e
example : tests check_1c7120a31bcb_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
