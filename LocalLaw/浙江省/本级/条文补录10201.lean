import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十八条（节选）　违反本条例第八条第（三）项规定的，依照《产品质量法》关于销售失效、变质的产品的处罚规定处罚。
同版引项前件
-/
def check_1987789056d3_28 : Rule :=
  ⟨⟨"1987789056d3", 8, 0, 3⟩, "依照《产品质量法》关于销售失效、变质的产品的处罚规定处罚"⟩
theorem rule_1987789056d3_28 (e : Evidence) :
    review check_1987789056d3_28 e = .triggerMatched ↔
      e.basis = check_1987789056d3_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1987789056d3_28.remainder = .yes :=
  trigger_iff check_1987789056d3_28 e
example : tests check_1987789056d3_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十五条（节选）　违反本条例第十一条规定的，责令改正，没收违法的奖品或者赠品，并处奖品或者赠品货值金额百分之五十以下的罚款。
同版引条前件
-/
def check_1987789056d3_35 : Rule :=
  ⟨⟨"1987789056d3", 11, 0, 0⟩, "责令改正，没收违法的奖品或者赠品，并处奖品或者赠品货值金额百分之五十以下的罚款"⟩
theorem rule_1987789056d3_35 (e : Evidence) :
    review check_1987789056d3_35 e = .triggerMatched ↔
      e.basis = check_1987789056d3_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1987789056d3_35.remainder = .yes :=
  trigger_iff check_1987789056d3_35 e
example : tests check_1987789056d3_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第二十九条（节选）　违反本条例第十四条第三款规定的，由县级以上建设行政主管部门或者会同有关部门责令监理单位限期改正，没收违法所得，处合同约定的监理业务收费总额百分之二十五以上百分之五十以下的罚款，并可由有关部门按照规定权限责令停业整顿、降低资质等级或者吊销资质证书。
同版引款前件
-/
def check_7de2d199d388_29 : Rule :=
  ⟨⟨"7de2d199d388", 14, 3, 0⟩, "由县级以上建设行政主管部门或者会同有关部门责令监理单位限期改正，没收违法所得，处合同约定的监理业务收费总额百分之二十五以上百分之五十以下的罚款，并可由有关部门按照规定权限责令停业整顿、降低资质等级或者吊销资质证书"⟩
theorem rule_7de2d199d388_29 (e : Evidence) :
    review check_7de2d199d388_29 e = .triggerMatched ↔
      e.basis = check_7de2d199d388_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7de2d199d388_29.remainder = .yes :=
  trigger_iff check_7de2d199d388_29 e
example : tests check_7de2d199d388_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第六十条（节选）　违反本条例第五十四条规定的，分别由海关、省文物行政部门依法处理。
同版引条前件
-/
def check_50e39c7537f2_60 : Rule :=
  ⟨⟨"50e39c7537f2", 54, 0, 0⟩, "分别由海关、省文物行政部门依法处理"⟩
theorem rule_50e39c7537f2_60 (e : Evidence) :
    review check_50e39c7537f2_60 e = .triggerMatched ↔
      e.basis = check_50e39c7537f2_60.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_50e39c7537f2_60.remainder = .yes :=
  trigger_iff check_50e39c7537f2_60 e
example : tests check_50e39c7537f2_60 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十六条（节选）　违反本条例第二十八条第三款规定，企业提供的产品、服务不符合其公开标准的技术要求的，依照有关法律、法规的规定查处，并在标准化公共服务平台上公示。
同版引款前件
-/
def check_93dc882ded32_56 : Rule :=
  ⟨⟨"93dc882ded32", 28, 3, 0⟩, "企业提供的产品、服务不符合其公开标准的技术要求的，依照有关法律、法规的规定查处，并在标准化公共服务平台上公示"⟩
theorem rule_93dc882ded32_56 (e : Evidence) :
    review check_93dc882ded32_56 e = .triggerMatched ↔
      e.basis = check_93dc882ded32_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_93dc882ded32_56.remainder = .yes :=
  trigger_iff check_93dc882ded32_56 e
example : tests check_93dc882ded32_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
