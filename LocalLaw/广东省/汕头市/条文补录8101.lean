import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第六条（节选）　公民、企业事业单位、社会团体或其他组织可以向常委会、专门委员会和工作委员会提出举行听证会的建议，
向字限定与同案行为核对
-/
def check_273e78f1c4f8_6 : Rule :=
  ⟨"公民、企业事业单位、社会团体或其他组织", true, .toward, "常委会、专门委员会和工作委员会", "提出", "举行听证会的建议"⟩
theorem rule_273e78f1c4f8_6 (e : Evidence) :
    review check_273e78f1c4f8_6 e = .matched ↔ confirmed check_273e78f1c4f8_6 e :=
  matched_iff check_273e78f1c4f8_6 e
example : tests check_273e78f1c4f8_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第三十四条（节选）　专门委员会、工作委员会应当将听证报告作为立法工作的重要依据，
将字限定与同案行为核对
-/
def check_273e78f1c4f8_34 : Rule :=
  ⟨"专门委员会、工作委员会", false, .object, "听证报告", "作为", "立法工作的重要依据"⟩
theorem rule_273e78f1c4f8_34 (e : Evidence) :
    review check_273e78f1c4f8_34 e = .matched ↔ confirmed check_273e78f1c4f8_34 e :=
  matched_iff check_273e78f1c4f8_34 e
example : tests check_273e78f1c4f8_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十七条（节选）　市人民政府、专门委员会可以向常务委员会提出属于常务委员会职权范围内的议案，
向字限定与同案行为核对
-/
def check_bc010170df86_17 : Rule :=
  ⟨"市人民政府、专门委员会", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_bc010170df86_17 (e : Evidence) :
    review check_bc010170df86_17 e = .matched ↔ confirmed check_bc010170df86_17 e :=
  matched_iff check_bc010170df86_17 e
example : tests check_bc010170df86_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第十八条（节选）　常务委员会组成人员五人以上联名，可以向常务委员会提出属于常务委员会职权范围内的议案，
向字限定与同案行为核对
-/
def check_bc010170df86_18 : Rule :=
  ⟨"常务委员会组成人员五人以上联名，", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_bc010170df86_18 (e : Evidence) :
    review check_bc010170df86_18 e = .matched ↔ confirmed check_bc010170df86_18 e :=
  matched_iff check_bc010170df86_18 e
example : tests check_bc010170df86_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十八条（节选）　法制工作委员会可以对法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_93fd6904b1ab_68 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_93fd6904b1ab_68 (e : Evidence) :
    review check_93fd6904b1ab_68 e = .matched ↔ confirmed check_93fd6904b1ab_68 e :=
  matched_iff check_93fd6904b1ab_68 e
example : tests check_93fd6904b1ab_68 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第四十条（节选）　市人民政府应当与揭阳市人民政府协同开展练江流域生态保护，
与字限定与同案行为核对
-/
def check_1a86ba00de2b_40 : Rule :=
  ⟨"市人民政府", false, .withParty, "揭阳市人民政府协同", "开展", "练江流域生态保护"⟩
theorem rule_1a86ba00de2b_40 (e : Evidence) :
    review check_1a86ba00de2b_40 e = .matched ↔ confirmed check_1a86ba00de2b_40 e :=
  matched_iff check_1a86ba00de2b_40 e
example : tests check_1a86ba00de2b_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
