import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第七条（节选）　国家机关、企事业单位、社会组织应当根据职责分工，结合工作实际做好文明行为促进工作。
义务履行逐份记录核对
-/
def check_04fb399c6b68_7 : Rule :=
  ⟨"国家机关、企事业单位、社会组织", .duty, "根据职责分工，结合工作实际做好文明行为促进工作"⟩
theorem rule_04fb399c6b68_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_04fb399c6b68_7 s allSeen xs = positive check_04fb399c6b68_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_04fb399c6b68_7 x) ∧
    (review check_04fb399c6b68_7 s allSeen xs = negative check_04fb399c6b68_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_04fb399c6b68_7 xs = .no) :=
  ⟨positive_iff check_04fb399c6b68_7 s allSeen xs, negative_iff check_04fb399c6b68_7 s allSeen xs⟩
example : tests check_04fb399c6b68_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第十四条（节选）　受到极端天气严重威胁的国家机关、社会团体、企业事业单位和其他组织，可以主动采取措施紧急避险，组织疏散、撤离、转移或者安置相关人员。
可选行为逐份记录核对
-/
def check_bc29fc91a236_14 : Rule :=
  ⟨"受到极端天气严重威胁的国家机关、社会团体、企业事业单位和其他组织", .permission, "主动采取措施紧急避险，组织疏散、撤离、转移或者安置相关人员"⟩
theorem rule_bc29fc91a236_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_bc29fc91a236_14 s allSeen xs = positive check_bc29fc91a236_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bc29fc91a236_14 x) ∧
    (review check_bc29fc91a236_14 s allSeen xs = negative check_bc29fc91a236_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bc29fc91a236_14 xs = .no) :=
  ⟨positive_iff check_bc29fc91a236_14 s allSeen xs, negative_iff check_bc29fc91a236_14 s allSeen xs⟩
example : tests check_bc29fc91a236_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十一条（节选）　市、清水河流域县（区）人民政府应当因地制宜加快开展历史遗留矿山生态环境治理和恢复，加强对在建和生产矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任。
义务履行逐份记录核对
-/
def check_53c37b4b4f46_11 : Rule :=
  ⟨"市、清水河流域县（区）人民政府", .duty, "因地制宜加快开展历史遗留矿山生态环境治理和恢复，加强对在建和生产矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任"⟩
theorem rule_53c37b4b4f46_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_53c37b4b4f46_11 s allSeen xs = positive check_53c37b4b4f46_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_53c37b4b4f46_11 x) ∧
    (review check_53c37b4b4f46_11 s allSeen xs = negative check_53c37b4b4f46_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_53c37b4b4f46_11 xs = .no) :=
  ⟨positive_iff check_53c37b4b4f46_11 s allSeen xs, negative_iff check_53c37b4b4f46_11 s allSeen xs⟩
example : tests check_53c37b4b4f46_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
