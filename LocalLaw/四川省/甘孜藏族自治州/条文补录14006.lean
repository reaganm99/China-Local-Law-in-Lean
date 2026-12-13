import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第六条（节选）　生态环境主管部门应当对本行政区域的饮用水水源污染防治实施统一监督管理，
对字限定与同案行为核对
-/
def check_723ccc214c44_6 : Rule :=
  ⟨"生态环境主管部门", false, .regarding, "本行政区域的饮用水水源污染防治", "实施", "统一监督管理"⟩
theorem rule_723ccc214c44_6 (e : Evidence) :
    review check_723ccc214c44_6 e = .matched ↔ confirmed check_723ccc214c44_6 e :=
  matched_iff check_723ccc214c44_6 e
example : tests check_723ccc214c44_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第九条（节选）　饮用水供水单位应当对供水水质负责，
对字限定与同案行为核对
-/
def check_723ccc214c44_9 : Rule :=
  ⟨"饮用水供水单位", false, .regarding, "供水水质", "负责", ""⟩
theorem rule_723ccc214c44_9 (e : Evidence) :
    review check_723ccc214c44_9 e = .matched ↔ confirmed check_723ccc214c44_9 e :=
  matched_iff check_723ccc214c44_9 e
example : tests check_723ccc214c44_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
