import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十五条（节选）　市人民政府、市人民代表大会各专门委员会可以向常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_d653614b330a_25 : Rule :=
  ⟨"市人民政府、市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "法规案"⟩
theorem rule_d653614b330a_25 (e : Evidence) :
    review check_d653614b330a_25 e = .matched ↔ confirmed check_d653614b330a_25 e :=
  matched_iff check_d653614b330a_25 e
example : tests check_d653614b330a_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第八条（节选）　村寨规划的规划期限一般为10年，乡、镇人民政府应当在村寨规划到期前完成修编。
在字限定与同案行为核对
-/
def check_772b33a82ed0_8 : Rule :=
  ⟨"村寨规划的规划期限一般为10年，乡、镇人民政府", false, .setting, "村寨规划到期前", "完成", "修编"⟩
theorem rule_772b33a82ed0_8 (e : Evidence) :
    review check_772b33a82ed0_8 e = .matched ↔ confirmed check_772b33a82ed0_8 e :=
  matched_iff check_772b33a82ed0_8 e
example : tests check_772b33a82ed0_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第二十三条（节选）　县级以上人民代表大会常务委员会和乡、镇人民代表大会应当将村寨规划工作作为监督的重要内容，
将字限定与同案行为核对
-/
def check_772b33a82ed0_23 : Rule :=
  ⟨"县级以上人民代表大会常务委员会和乡、镇人民代表大会", false, .object, "村寨规划工作", "作为", "监督的重要内容"⟩
theorem rule_772b33a82ed0_23 (e : Evidence) :
    review check_772b33a82ed0_23 e = .matched ↔ confirmed check_772b33a82ed0_23 e :=
  matched_iff check_772b33a82ed0_23 e
example : tests check_772b33a82ed0_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
