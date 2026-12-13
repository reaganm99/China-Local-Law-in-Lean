import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第十四条（节选）　一个代表团或者十名以上的代表联名，可以向市人民代表大会提出法规案，
向字限定与同案行为核对
-/
def check_d5f91d80b5c7_14 : Rule :=
  ⟨"一个代表团或者十名以上的代表联名，", true, .toward, "市人民代表大会", "提出", "法规案"⟩
theorem rule_d5f91d80b5c7_14 (e : Evidence) :
    review check_d5f91d80b5c7_14 e = .matched ↔ confirmed check_d5f91d80b5c7_14 e :=
  matched_iff check_d5f91d80b5c7_14 e
example : tests check_d5f91d80b5c7_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第二十二条（节选）　市人民政府、市人民代表大会各专门委员会，可以向常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_d5f91d80b5c7_22 : Rule :=
  ⟨"市人民政府、市人民代表大会各专门委员会，", true, .toward, "常务委员会", "提出", "法规案"⟩
theorem rule_d5f91d80b5c7_22 (e : Evidence) :
    review check_d5f91d80b5c7_22 e = .matched ↔ confirmed check_d5f91d80b5c7_22 e :=
  matched_iff check_d5f91d80b5c7_22 e
example : tests check_d5f91d80b5c7_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十一条（节选）　古树名木的日常养护费用由养护责任人承担，确有困难的单位或者个人可以向所在县（市、区）人民政府古树名木主管部门申请养护补助。
向字限定与同案行为核对
-/
def check_b1187f136563_21 : Rule :=
  ⟨"古树名木的日常养护费用由养护责任人承担，确有困难的单位或者个人", true, .toward, "所在县（市、区）人民政府古树名木主管部门", "申请", "养护补助"⟩
theorem rule_b1187f136563_21 (e : Evidence) :
    review check_b1187f136563_21 e = .matched ↔ confirmed check_b1187f136563_21 e :=
  matched_iff check_b1187f136563_21 e
example : tests check_b1187f136563_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十五条（节选）　工业固体废物产生单位是工业固体废物利用的主体，应当将工业固体废物减量和综合利用工作纳入生产经营管理计划，
将字限定与同案行为核对
-/
def check_f4bb120028fc_15 : Rule :=
  ⟨"工业固体废物产生单位是工业固体废物利用的主体，", false, .object, "工业固体废物减量和综合利用工作", "纳入", "生产经营管理计划"⟩
theorem rule_f4bb120028fc_15 (e : Evidence) :
    review check_f4bb120028fc_15 e = .matched ↔ confirmed check_f4bb120028fc_15 e :=
  matched_iff check_f4bb120028fc_15 e
example : tests check_f4bb120028fc_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
