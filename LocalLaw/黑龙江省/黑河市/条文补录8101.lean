import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六条（节选）　市人民代表大会及其常务委员会对事关本市经济社会发展和公众利益的重大立法事项，应当与政协委员、民主党派、工商联、无党派人士、人民团体和社会组织进行立法协商。
与字限定与同案行为核对
-/
def check_d1e809aaf680_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会对事关本市经济社会发展和公众利益的重大立法事项，", false, .withParty, "政协委员、民主党派、工商联、无党派人士、人民团体和社会组织", "进行", "立法协商"⟩
theorem rule_d1e809aaf680_6 (e : Evidence) :
    review check_d1e809aaf680_6 e = .matched ↔ confirmed check_d1e809aaf680_6 e :=
  matched_iff check_d1e809aaf680_6 e
example : tests check_d1e809aaf680_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_d1e809aaf680_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_d1e809aaf680_7 (e : Evidence) :
    review check_d1e809aaf680_7 e = .matched ↔ confirmed check_d1e809aaf680_7 e :=
  matched_iff check_d1e809aaf680_7 e
example : tests check_d1e809aaf680_7 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十条（节选）　常务委员会组成人员5人以上联名，可以向常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_d1e809aaf680_40 : Rule :=
  ⟨"常务委员会组成人员5人以上联名，", true, .toward, "常务委员会", "提出", "法规案"⟩
theorem rule_d1e809aaf680_40 (e : Evidence) :
    review check_d1e809aaf680_40 e = .matched ↔ confirmed check_d1e809aaf680_40 e :=
  matched_iff check_d1e809aaf680_40 e
example : tests check_d1e809aaf680_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十三条（节选）　常务委员会组成人员可以对法规案进行调查研究，
对字限定与同案行为核对
-/
def check_d1e809aaf680_43 : Rule :=
  ⟨"常务委员会组成人员", true, .regarding, "法规案", "进行", "调查研究"⟩
theorem rule_d1e809aaf680_43 (e : Evidence) :
    review check_d1e809aaf680_43 e = .matched ↔ confirmed check_d1e809aaf680_43 e :=
  matched_iff check_d1e809aaf680_43 e
example : tests check_d1e809aaf680_43 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第二十六条（节选）　市、县（市、区）精神文明建设指导委员会在开展精神文明建设先进典型评选表彰活动中，应当将文明行为表现情况作为推选条件和评选标准。
将字限定与同案行为核对
-/
def check_b6d9d8eb846f_26 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会在开展精神文明建设先进典型评选表彰活动中，", false, .object, "文明行为表现情况", "作为", "推选条件和评选标准"⟩
theorem rule_b6d9d8eb846f_26 (e : Evidence) :
    review check_b6d9d8eb846f_26 e = .matched ↔ confirmed check_b6d9d8eb846f_26 e :=
  matched_iff check_b6d9d8eb846f_26 e
example : tests check_b6d9d8eb846f_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
