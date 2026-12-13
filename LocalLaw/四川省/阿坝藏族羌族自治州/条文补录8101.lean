import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第八条（节选）　常务委员会应当在每届第一年度制定本届任期内的立法规划，
在字限定与同案行为核对
-/
def check_73c48b1aaf1b_8 : Rule :=
  ⟨"常务委员会", false, .setting, "每届第一年度", "制定", "本届任期内的立法规划"⟩
theorem rule_73c48b1aaf1b_8 (e : Evidence) :
    review check_73c48b1aaf1b_8 e = .matched ↔ confirmed check_73c48b1aaf1b_8 e :=
  matched_iff check_73c48b1aaf1b_8 e
example : tests check_73c48b1aaf1b_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第五十八条（节选）　自治州人民代表大会常务委员会可以对自治州人民代表大会审议通过的地方性法规和单行条例进行部分补充和修改，
对字限定与同案行为核对
-/
def check_73c48b1aaf1b_58 : Rule :=
  ⟨"自治州人民代表大会常务委员会", true, .regarding, "自治州人民代表大会审议通过的地方性法规和单行条例", "进行", "部分补充和修改"⟩
theorem rule_73c48b1aaf1b_58 (e : Evidence) :
    review check_73c48b1aaf1b_58 e = .matched ↔ confirmed check_73c48b1aaf1b_58 e :=
  matched_iff check_73c48b1aaf1b_58 e
example : tests check_73c48b1aaf1b_58 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
