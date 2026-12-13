import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十三条（节选）　机关、团体、企事业单位和居（村）民委员会应当对本单位职工、居（村）民遵守城市管理法律、法规、规章进行宣传教育。
对字限定与同案行为核对
-/
def check_9618c25b6bd6_13 : Rule :=
  ⟨"机关、团体、企事业单位和居（村）民委员会", false, .regarding, "本单位职工、居（村）民遵守城市管理法律、法规、规章", "进行", "宣传教育"⟩
theorem rule_9618c25b6bd6_13 (e : Evidence) :
    review check_9618c25b6bd6_13 e = .matched ↔ confirmed check_9618c25b6bd6_13 e :=
  matched_iff check_9618c25b6bd6_13 e
example : tests check_9618c25b6bd6_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十三条（节选）　本市应当与周边城市建立机动车和非道路移动机械排放污染联合防治协调机制，
与字限定与同案行为核对
-/
def check_f786fecdf63c_13 : Rule :=
  ⟨"本市", false, .withParty, "周边城市", "建立", "机动车和非道路移动机械排放污染联合防治协调机制"⟩
theorem rule_f786fecdf63c_13 (e : Evidence) :
    review check_f786fecdf63c_13 e = .matched ↔ confirmed check_f786fecdf63c_13 e :=
  matched_iff check_f786fecdf63c_13 e
example : tests check_f786fecdf63c_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第二十七条（节选）　消防产品生产者应当对其生产的消防产品质量负责，
对字限定与同案行为核对
-/
def check_41fd782ea5b0_27 : Rule :=
  ⟨"消防产品生产者", false, .regarding, "其生产的消防产品质量", "负责", ""⟩
theorem rule_41fd782ea5b0_27 (e : Evidence) :
    review check_41fd782ea5b0_27 e = .matched ↔ confirmed check_41fd782ea5b0_27 e :=
  matched_iff check_41fd782ea5b0_27 e
example : tests check_41fd782ea5b0_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十七条（节选）　财政、审计等行政部门应当对财政性科学技术资金的使用情况进行监督和审计。
对字限定与同案行为核对
-/
def check_6314b74d9d4b_27 : Rule :=
  ⟨"财政、审计等行政部门", false, .regarding, "财政性科学技术资金的使用情况", "进行", "监督和审计"⟩
theorem rule_6314b74d9d4b_27 (e : Evidence) :
    review check_6314b74d9d4b_27 e = .matched ↔ confirmed check_6314b74d9d4b_27 e :=
  matched_iff check_6314b74d9d4b_27 e
example : tests check_6314b74d9d4b_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
