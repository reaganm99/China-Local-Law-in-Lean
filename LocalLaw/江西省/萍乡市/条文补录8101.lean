import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第十五条（节选）　取得市政公用管道燃气特许经营权的经营者应当与燃气主管部门签订特许经营协议。
与字限定与同案行为核对
-/
def check_481862debaf4_15 : Rule :=
  ⟨"取得市政公用管道燃气特许经营权的经营者", false, .withParty, "燃气主管部门", "签订", "特许经营协议"⟩
theorem rule_481862debaf4_15 (e : Evidence) :
    review check_481862debaf4_15 e = .matched ↔ confirmed check_481862debaf4_15 e :=
  matched_iff check_481862debaf4_15 e
example : tests check_481862debaf4_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第六十六条（节选）　有关单位应当为基层立法联系点运行提供必要保障。
为字限定与同案行为核对
-/
def check_918c4982f5e0_66 : Rule :=
  ⟨"有关单位", false, .forParty, "基层立法联系点运行", "提供", "必要保障"⟩
theorem rule_918c4982f5e0_66 (e : Evidence) :
    review check_918c4982f5e0_66 e = .matched ↔ confirmed check_918c4982f5e0_66 e :=
  matched_iff check_918c4982f5e0_66 e
example : tests check_918c4982f5e0_66 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第七十条（节选）　市人民代表大会常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_918c4982f5e0_70 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_918c4982f5e0_70 (e : Evidence) :
    review check_918c4982f5e0_70 e = .matched ↔ confirmed check_918c4982f5e0_70 e :=
  matched_iff check_918c4982f5e0_70 e
example : tests check_918c4982f5e0_70 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
