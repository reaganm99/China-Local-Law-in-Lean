import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_d623301e6458_13 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "其他设区的市", "建立", "区域协同立法工作机制"⟩
theorem rule_d623301e6458_13 (e : Evidence) :
    review check_d623301e6458_13 e = .matched ↔ confirmed check_d623301e6458_13 e :=
  matched_iff check_d623301e6458_13 e
example : tests check_d623301e6458_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第三十三条（节选）　一个代表团或者市人民代表大会代表十人以上联名，可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_d623301e6458_33 : Rule :=
  ⟨"一个代表团或者市人民代表大会代表十人以上联名，", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_d623301e6458_33 (e : Evidence) :
    review check_d623301e6458_33 e = .matched ↔ confirmed check_d623301e6458_33 e :=
  matched_iff check_d623301e6458_33 e
example : tests check_d623301e6458_33 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第八十六条（节选）　常务委员会法制工作机构可以对地方性法规中有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_d623301e6458_86 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规中有关具体问题的询问", "进行", "研究"⟩
theorem rule_d623301e6458_86 (e : Evidence) :
    review check_d623301e6458_86 e = .matched ↔ confirmed check_d623301e6458_86 e :=
  matched_iff check_d623301e6458_86 e
example : tests check_d623301e6458_86 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
