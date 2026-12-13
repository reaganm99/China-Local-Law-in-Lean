import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第四十二条（节选）　市人民代表大会常务委员会法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_d12bfe2853d5_42 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_d12bfe2853d5_42 (e : Evidence) :
    review check_d12bfe2853d5_42 e = .matched ↔ confirmed check_d12bfe2853d5_42 e :=
  matched_iff check_d12bfe2853d5_42 e
example : tests check_d12bfe2853d5_42 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第十六条（节选）　市档案行政管理部门、市城市建设档案管理机构应当对市人民政府确定的重大建设项目的档案编制、整理工作提供指导，
对字限定与同案行为核对
-/
def check_55060b2510ec_16 : Rule :=
  ⟨"市档案行政管理部门、市城市建设档案管理机构", false, .regarding, "市人民政府确定的重大建设项目的档案编制、整理工作", "提供", "指导"⟩
theorem rule_55060b2510ec_16 (e : Evidence) :
    review check_55060b2510ec_16 e = .matched ↔ confirmed check_55060b2510ec_16 e :=
  matched_iff check_55060b2510ec_16 e
example : tests check_55060b2510ec_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
