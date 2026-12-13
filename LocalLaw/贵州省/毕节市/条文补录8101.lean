import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十二条（节选）　编制五年立法规划应当在本届常务委员会任期的第一年内完成，
在字限定与同案行为核对
-/
def check_637dda4ef60e_12 : Rule :=
  ⟨"编制五年立法规划", false, .setting, "本届常务委员会任期的第一年内", "完成", ""⟩
theorem rule_637dda4ef60e_12 (e : Evidence) :
    review check_637dda4ef60e_12 e = .matched ↔ confirmed check_637dda4ef60e_12 e :=
  matched_iff check_637dda4ef60e_12 e
example : tests check_637dda4ef60e_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第二十九条（节选）　市人民政府、市人民代表大会有关专门委员会可以向常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_637dda4ef60e_29 : Rule :=
  ⟨"市人民政府、市人民代表大会有关专门委员会", true, .toward, "常务委员会", "提出", "法规案"⟩
theorem rule_637dda4ef60e_29 (e : Evidence) :
    review check_637dda4ef60e_29 e = .matched ↔ confirmed check_637dda4ef60e_29 e :=
  matched_iff check_637dda4ef60e_29 e
example : tests check_637dda4ef60e_29 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十八条（节选）　法制委可以对地方性法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_637dda4ef60e_58 : Rule :=
  ⟨"法制委", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_637dda4ef60e_58 (e : Evidence) :
    review check_637dda4ef60e_58 e = .matched ↔ confirmed check_637dda4ef60e_58 e :=
  matched_iff check_637dda4ef60e_58 e
example : tests check_637dda4ef60e_58 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十七条（节选）　管委会应当对具有保护价值的传统村落、民族村寨、文物古迹等风景名胜区人文景观建立保护档案，
对字限定与同案行为核对
-/
def check_8682d7e20e7c_17 : Rule :=
  ⟨"管委会", false, .regarding, "具有保护价值的传统村落、民族村寨、文物古迹等风景名胜区人文景观", "建立", "保护档案"⟩
theorem rule_8682d7e20e7c_17 (e : Evidence) :
    review check_8682d7e20e7c_17 e = .matched ↔ confirmed check_8682d7e20e7c_17 e :=
  matched_iff check_8682d7e20e7c_17 e
example : tests check_8682d7e20e7c_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
