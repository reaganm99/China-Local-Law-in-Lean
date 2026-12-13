import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十九条（节选）　使用综合管廊的单位应当向综合管廊建设运营单位交纳管廊使用费。
向字限定与同案行为核对
-/
def check_aff1c7d77bbf_29 : Rule :=
  ⟨"使用综合管廊的单位", false, .toward, "综合管廊建设运营单位", "交纳", "管廊使用费"⟩
theorem rule_aff1c7d77bbf_29 (e : Evidence) :
    review check_aff1c7d77bbf_29 e = .matched ↔ confirmed check_aff1c7d77bbf_29 e :=
  matched_iff check_aff1c7d77bbf_29 e
example : tests check_aff1c7d77bbf_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_89df44f09412_67 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_89df44f09412_67 (e : Evidence) :
    review check_89df44f09412_67 e = .matched ↔ confirmed check_89df44f09412_67 e :=
  matched_iff check_89df44f09412_67 e
example : tests check_89df44f09412_67 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十条（节选）　在二级保护区、准保护区内的畜禽散养户，应当对畜禽粪便、尸体和污水等废弃物进行合理处置，
对字限定与同案行为核对
-/
def check_9547c38a30c2_10 : Rule :=
  ⟨"在二级保护区、准保护区内的畜禽散养户，", false, .regarding, "畜禽粪便、尸体和污水等废弃物", "进行", "合理处置"⟩
theorem rule_9547c38a30c2_10 (e : Evidence) :
    review check_9547c38a30c2_10 e = .matched ↔ confirmed check_9547c38a30c2_10 e :=
  matched_iff check_9547c38a30c2_10 e
example : tests check_9547c38a30c2_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
