import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第五条（节选）　市人民代表大会及其常务委员会可以与其他设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_2dca31dee04a_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", true, .withParty, "其他设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_2dca31dee04a_5 (e : Evidence) :
    review check_2dca31dee04a_5 e = .matched ↔ confirmed check_2dca31dee04a_5 e :=
  matched_iff check_2dca31dee04a_5 e
example : tests check_2dca31dee04a_5 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第六十二条（节选）　市人民代表大会常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_2dca31dee04a_62 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究"⟩
theorem rule_2dca31dee04a_62 (e : Evidence) :
    review check_2dca31dee04a_62 e = .matched ↔ confirmed check_2dca31dee04a_62 e :=
  matched_iff check_2dca31dee04a_62 e
example : tests check_2dca31dee04a_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第九条（节选）　批发市场依法建立的专职消防队和微型消防站应当与消防救援机构实现接警调度系统互联互通，
与字限定与同案行为核对
-/
def check_19ca93178b8b_9 : Rule :=
  ⟨"批发市场依法建立的专职消防队和微型消防站", false, .withParty, "消防救援机构", "实现", "接警调度系统互联互通"⟩
theorem rule_19ca93178b8b_9 (e : Evidence) :
    review check_19ca93178b8b_9 e = .matched ↔ confirmed check_19ca93178b8b_9 e :=
  matched_iff check_19ca93178b8b_9 e
example : tests check_19ca93178b8b_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
