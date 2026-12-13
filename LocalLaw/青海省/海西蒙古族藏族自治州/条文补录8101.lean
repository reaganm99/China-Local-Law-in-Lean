import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第六条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市和自治州人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_8d757626c2e2_6 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市和自治州人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_8d757626c2e2_6 (e : Evidence) :
    review check_8d757626c2e2_6 e = .matched ↔ confirmed check_8d757626c2e2_6 e :=
  matched_iff check_8d757626c2e2_6 e
example : tests check_8d757626c2e2_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十五条（节选）　立法规划和立法计划一般不作调整，确需调整的，提案人、有关机关或者组织应当向常务委员会报告，
向字限定与同案行为核对
-/
def check_8d757626c2e2_15 : Rule :=
  ⟨"立法规划和立法计划一般不作调整，确需调整的，提案人、有关机关或者组织", false, .toward, "常务委员会", "报告", ""⟩
theorem rule_8d757626c2e2_15 (e : Evidence) :
    review check_8d757626c2e2_15 e = .matched ↔ confirmed check_8d757626c2e2_15 e :=
  matched_iff check_8d757626c2e2_15 e
example : tests check_8d757626c2e2_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十三条（节选）　州、县（市）人民政府、大柴旦行委应当对行政区域内的文物古迹、文化遗产、野生动植物资源、地质遗迹等生态旅游资源进行普查、登记、评估，
对字限定与同案行为核对
-/
def check_4c63a627c2ee_13 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委", false, .regarding, "行政区域内的文物古迹、文化遗产、野生动植物资源、地质遗迹等生态旅游资源", "进行", "普查、登记、评估"⟩
theorem rule_4c63a627c2ee_13 (e : Evidence) :
    review check_4c63a627c2ee_13 e = .matched ↔ confirmed check_4c63a627c2ee_13 e :=
  matched_iff check_4c63a627c2ee_13 e
example : tests check_4c63a627c2ee_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
