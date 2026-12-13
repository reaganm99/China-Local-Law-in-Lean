import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第四十条（节选）　常务委员会工作机构可以对有关地方性法规具体问题的询问予以答复，
对字限定与同案行为核对
-/
def check_3315e9bdf69c_40 : Rule :=
  ⟨"常务委员会工作机构", true, .regarding, "有关地方性法规具体问题的询问", "予以", "答复"⟩
theorem rule_3315e9bdf69c_40 (e : Evidence) :
    review check_3315e9bdf69c_40 e = .matched ↔ confirmed check_3315e9bdf69c_40 e :=
  matched_iff check_3315e9bdf69c_40 e
example : tests check_3315e9bdf69c_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第十条（节选）　餐馆、饭店、酒店、食堂等产生厨余垃圾的单位应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_9322af48ef0a_10 : Rule :=
  ⟨"餐馆、饭店、酒店、食堂等产生厨余垃圾的单位", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_9322af48ef0a_10 (e : Evidence) :
    review check_9322af48ef0a_10 e = .matched ↔ confirmed check_9322af48ef0a_10 e :=
  matched_iff check_9322af48ef0a_10 e
example : tests check_9322af48ef0a_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第六条（节选）　详细规划应当与海绵城市专项规划做好衔接，
与字限定与同案行为核对
-/
def check_15444477d86f_6 : Rule :=
  ⟨"详细规划", false, .withParty, "海绵城市专项规划做好", "衔接", ""⟩
theorem rule_15444477d86f_6 (e : Evidence) :
    review check_15444477d86f_6 e = .matched ↔ confirmed check_15444477d86f_6 e :=
  matched_iff check_15444477d86f_6 e
example : tests check_15444477d86f_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
