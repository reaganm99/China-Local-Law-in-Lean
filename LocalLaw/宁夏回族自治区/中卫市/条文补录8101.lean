import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第十六条（节选）　一个代表团或十人以上的代表联名，可以向市人民代表大会提出法规案，
向字限定与同案行为核对
-/
def check_14fac2b78656_16 : Rule :=
  ⟨"一个代表团或十人以上的代表联名，", true, .toward, "市人民代表大会", "提出", "法规案"⟩
theorem rule_14fac2b78656_16 (e : Evidence) :
    review check_14fac2b78656_16 e = .matched ↔ confirmed check_14fac2b78656_16 e :=
  matched_iff check_14fac2b78656_16 e
example : tests check_14fac2b78656_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十九条（节选）　市、县（区）人民政府应当与吴忠市、固原市同级人民政府探索开展清水河流域横向生态保护补偿，
与字限定与同案行为核对
-/
def check_0c516cd0c8c6_19 : Rule :=
  ⟨"市、县（区）人民政府", false, .withParty, "吴忠市、固原市同级人民政府探索", "开展", "清水河流域横向生态保护补偿"⟩
theorem rule_0c516cd0c8c6_19 (e : Evidence) :
    review check_0c516cd0c8c6_19 e = .matched ↔ confirmed check_0c516cd0c8c6_19 e :=
  matched_iff check_0c516cd0c8c6_19 e
example : tests check_0c516cd0c8c6_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当与吴忠市、固原市同级人民政府及其有关部门建立清水河流域协同执法机制，
与字限定与同案行为核对
-/
def check_0c516cd0c8c6_21 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", false, .withParty, "吴忠市、固原市同级人民政府及其有关部门", "建立", "清水河流域协同执法机制"⟩
theorem rule_0c516cd0c8c6_21 (e : Evidence) :
    review check_0c516cd0c8c6_21 e = .matched ↔ confirmed check_0c516cd0c8c6_21 e :=
  matched_iff check_0c516cd0c8c6_21 e
example : tests check_0c516cd0c8c6_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第二十三条（节选）　市、县（区）人民代表大会常务委员会应当与吴忠市、固原市同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_0c516cd0c8c6_23 : Rule :=
  ⟨"市、县（区）人民代表大会常务委员会", false, .withParty, "吴忠市、固原市同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_0c516cd0c8c6_23 (e : Evidence) :
    review check_0c516cd0c8c6_23 e = .matched ↔ confirmed check_0c516cd0c8c6_23 e :=
  matched_iff check_0c516cd0c8c6_23 e
example : tests check_0c516cd0c8c6_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
