import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十条（节选）　市人民代表大会常务委员会组成人员五人以上联名，可以向常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_a4984693d1e8_40 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员五人以上联名，", true, .toward, "常务委员会", "提出", "法规案"⟩
theorem rule_a4984693d1e8_40 (e : Evidence) :
    review check_a4984693d1e8_40 e = .matched ↔ confirmed check_a4984693d1e8_40 e :=
  matched_iff check_a4984693d1e8_40 e
example : tests check_a4984693d1e8_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第二十四条（节选）　物业管理委员会应当在物业管理区域内显著位置公示成员名单。
在字限定与同案行为核对
-/
def check_c1de956f4ed7_24 : Rule :=
  ⟨"物业管理委员会", false, .setting, "物业管理区域内显著位置", "公示", "成员名单"⟩
theorem rule_c1de956f4ed7_24 (e : Evidence) :
    review check_c1de956f4ed7_24 e = .matched ↔ confirmed check_c1de956f4ed7_24 e :=
  matched_iff check_c1de956f4ed7_24 e
example : tests check_c1de956f4ed7_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
