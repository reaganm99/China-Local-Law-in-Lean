import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第二十一条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_1fa8fa7fea79_21 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_1fa8fa7fea79_21 (e : Evidence) :
    review check_1fa8fa7fea79_21 e = .matched ↔ confirmed check_1fa8fa7fea79_21 e :=
  matched_iff check_1fa8fa7fea79_21 e
example : tests check_1fa8fa7fea79_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第十七条（节选）　新建、改建、扩建市政设施应当与城市开发、道路建设、园林绿化统筹协调，
与字限定与同案行为核对
-/
def check_2d08586e9de8_17 : Rule :=
  ⟨"新建、改建、扩建市政设施", false, .withParty, "城市开发、道路建设、园林绿化统筹", "协调", ""⟩
theorem rule_2d08586e9de8_17 (e : Evidence) :
    review check_2d08586e9de8_17 e = .matched ↔ confirmed check_2d08586e9de8_17 e :=
  matched_iff check_2d08586e9de8_17 e
example : tests check_2d08586e9de8_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第四十九条（节选）　市、县（区）精神文明建设工作机构应当对本行政区域内的文明城市建设促进工作开展社会调查，
对字限定与同案行为核对
-/
def check_24ab4220355f_49 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构", false, .regarding, "本行政区域内的文明城市建设促进工作", "开展", "社会调查"⟩
theorem rule_24ab4220355f_49 (e : Evidence) :
    review check_24ab4220355f_49 e = .matched ↔ confirmed check_24ab4220355f_49 e :=
  matched_iff check_24ab4220355f_49 e
example : tests check_24ab4220355f_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
