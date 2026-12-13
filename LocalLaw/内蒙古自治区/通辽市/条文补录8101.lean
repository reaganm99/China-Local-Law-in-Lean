import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第二十八条（节选）　有关的专门委员会或者常务委员会有关工作机构应当对地方性法规案的必要性、合法性、可行性进行审查，
对字限定与同案行为核对
-/
def check_a8ecf7dec67f_28 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", false, .regarding, "地方性法规案的必要性、合法性、可行性", "进行", "审查"⟩
theorem rule_a8ecf7dec67f_28 (e : Evidence) :
    review check_a8ecf7dec67f_28 e = .matched ↔ confirmed check_a8ecf7dec67f_28 e :=
  matched_iff check_a8ecf7dec67f_28 e
example : tests check_a8ecf7dec67f_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十五条（节选）　常务委员会法制工作机构，可以对地方性法规的询问予以答复，
对字限定与同案行为核对
-/
def check_a8ecf7dec67f_65 : Rule :=
  ⟨"常务委员会法制工作机构，", true, .regarding, "地方性法规的询问", "予以", "答复"⟩
theorem rule_a8ecf7dec67f_65 (e : Evidence) :
    review check_a8ecf7dec67f_65 e = .matched ↔ confirmed check_a8ecf7dec67f_65 e :=
  matched_iff check_a8ecf7dec67f_65 e
example : tests check_a8ecf7dec67f_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三十九条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_a49dbf7bc2f6_39 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_a49dbf7bc2f6_39 (e : Evidence) :
    review check_a49dbf7bc2f6_39 e = .matched ↔ confirmed check_a49dbf7bc2f6_39 e :=
  matched_iff check_a49dbf7bc2f6_39 e
example : tests check_a49dbf7bc2f6_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第十八条（节选）　市、旗县级人民政府和苏木乡镇人民政府、街道办事处及市、旗县级精神文明建设委员会应当将移风易俗工作开展情况纳入基层组织建设、基层社会治理、精神文明建设的评定依据和推荐条件，
将字限定与同案行为核对
-/
def check_bb92fda25d60_18 : Rule :=
  ⟨"市、旗县级人民政府和苏木乡镇人民政府、街道办事处及市、旗县级精神文明建设委员会", false, .object, "移风易俗工作开展情况", "纳入", "基层组织建设、基层社会治理、精神文明建设的评定依据和推荐条件"⟩
theorem rule_bb92fda25d60_18 (e : Evidence) :
    review check_bb92fda25d60_18 e = .matched ↔ confirmed check_bb92fda25d60_18 e :=
  matched_iff check_bb92fda25d60_18 e
example : tests check_bb92fda25d60_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
