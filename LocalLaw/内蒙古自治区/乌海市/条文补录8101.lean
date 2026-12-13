import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第二十八条（节选）　有关的专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_41f2a22450c3_28 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_41f2a22450c3_28 (e : Evidence) :
    review check_41f2a22450c3_28 e = .matched ↔ confirmed check_41f2a22450c3_28 e :=
  matched_iff check_41f2a22450c3_28 e
example : tests check_41f2a22450c3_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第六十五条（节选）　常务委员会法制工作机构可以对有关地方性法规的询问予以答复，
对字限定与同案行为核对
-/
def check_41f2a22450c3_65 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规的询问", "予以", "答复"⟩
theorem rule_41f2a22450c3_65 (e : Evidence) :
    review check_41f2a22450c3_65 e = .matched ↔ confirmed check_41f2a22450c3_65 e :=
  matched_iff check_41f2a22450c3_65 e
example : tests check_41f2a22450c3_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第八条（节选）　镇人民政府、街道办事处应当将养犬管理纳入基层社会治理，
将字限定与同案行为核对
-/
def check_5e5821c84c33_8 : Rule :=
  ⟨"镇人民政府、街道办事处", false, .object, "养犬管理", "纳入", "基层社会治理"⟩
theorem rule_5e5821c84c33_8 (e : Evidence) :
    review check_5e5821c84c33_8 e = .matched ↔ confirmed check_5e5821c84c33_8 e :=
  matched_iff check_5e5821c84c33_8 e
example : tests check_5e5821c84c33_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
