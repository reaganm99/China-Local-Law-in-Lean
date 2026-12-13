import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第三十一条（节选）　违反本条例第十四条第一款的规定，在重点历史文化街区核心保护范围内进行新建、扩建活动的，由市、县人民政府城乡规划主管部门依照《中华人民共和国城乡规划法》的规定予以处罚。
同版引款前件
-/
def check_8ac48433caf4_31 : Rule :=
  ⟨⟨"8ac48433caf4", 14, 1, 0⟩, "在重点历史文化街区核心保护范围内进行新建、扩建活动的，由市、县人民政府城乡规划主管部门依照《中华人民共和国城乡规划法》的规定予以处罚"⟩
theorem rule_8ac48433caf4_31 (e : Evidence) :
    review check_8ac48433caf4_31 e = .triggerMatched ↔
      e.basis = check_8ac48433caf4_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8ac48433caf4_31.remainder = .yes :=
  trigger_iff check_8ac48433caf4_31 e
example : tests check_8ac48433caf4_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第三十二条（节选）　违反本条例第十九条第二款的规定，未经批准擅自拆除重点历史文化街区核心保护范围内历史建筑以外的建筑的，由市、县人民政府城乡规划主管部门依照《历史文化名城名镇名村保护条例》的规定予以处罚。
同版引款前件
-/
def check_8ac48433caf4_32 : Rule :=
  ⟨⟨"8ac48433caf4", 19, 2, 0⟩, "未经批准擅自拆除重点历史文化街区核心保护范围内历史建筑以外的建筑的，由市、县人民政府城乡规划主管部门依照《历史文化名城名镇名村保护条例》的规定予以处罚"⟩
theorem rule_8ac48433caf4_32 (e : Evidence) :
    review check_8ac48433caf4_32 e = .triggerMatched ↔
      e.basis = check_8ac48433caf4_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8ac48433caf4_32.remainder = .yes :=
  trigger_iff check_8ac48433caf4_32 e
example : tests check_8ac48433caf4_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第三十四条（节选）　违反本条例第二十四条的规定，未经批准对重点历史文化街区保护范围内的历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由市、县人民政府城乡规划主管部门依照《历史文化名城名镇名村保护条例》的规定予以处罚。
同版引条前件
-/
def check_8ac48433caf4_34 : Rule :=
  ⟨⟨"8ac48433caf4", 24, 0, 0⟩, "未经批准对重点历史文化街区保护范围内的历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，由市、县人民政府城乡规划主管部门依照《历史文化名城名镇名村保护条例》的规定予以处罚"⟩
theorem rule_8ac48433caf4_34 (e : Evidence) :
    review check_8ac48433caf4_34 e = .triggerMatched ↔
      e.basis = check_8ac48433caf4_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8ac48433caf4_34.remainder = .yes :=
  trigger_iff check_8ac48433caf4_34 e
example : tests check_8ac48433caf4_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
