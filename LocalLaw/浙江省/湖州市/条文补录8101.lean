import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第二十四条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_1a654801c6bd_24 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_1a654801c6bd_24 (e : Evidence) :
    review check_1a654801c6bd_24 e = .matched ↔ confirmed check_1a654801c6bd_24 e :=
  matched_iff check_1a654801c6bd_24 e
example : tests check_1a654801c6bd_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十五条（节选）　交通运输、生态环境、发展和改革、住房和城乡建设、数据等部门应当与周边地区有关部门加强协商，
与字限定与同案行为核对
-/
def check_52f1fd04151d_35 : Rule :=
  ⟨"交通运输、生态环境、发展和改革、住房和城乡建设、数据等部门", false, .withParty, "周边地区有关部门", "加强", "协商"⟩
theorem rule_52f1fd04151d_35 (e : Evidence) :
    review check_52f1fd04151d_35 e = .matched ↔ confirmed check_52f1fd04151d_35 e :=
  matched_iff check_52f1fd04151d_35 e
example : tests check_52f1fd04151d_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
