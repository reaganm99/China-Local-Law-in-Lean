import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十五条（节选）　市、县（市、区）人民政府及文物收藏单位应当对馆藏珍贵文物和具有衡水地域特色的文物进行重点保护。
对字限定与同案行为核对
-/
def check_ccd1e62d2979_25 : Rule :=
  ⟨"市、县（市、区）人民政府及文物收藏单位", false, .regarding, "馆藏珍贵文物和具有衡水地域特色的文物", "进行", "重点保护"⟩
theorem rule_ccd1e62d2979_25 (e : Evidence) :
    review check_ccd1e62d2979_25 e = .matched ↔ confirmed check_ccd1e62d2979_25 e :=
  matched_iff check_ccd1e62d2979_25 e
example : tests check_ccd1e62d2979_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三十四条（节选）　建设工程竣工验收合格后，建设单位应当将物业管理区域内验收合格的供电、供水、供热、供气等专业运营设施设备移交给专业运营单位维护管理，
将字限定与同案行为核对
-/
def check_56d1cfab6dd6_34 : Rule :=
  ⟨"建设工程竣工验收合格后，建设单位", false, .object, "物业管理区域内验收合格的供电、供水、供热、供气等专业运营设施设备", "移交", "给专业运营单位维护管理"⟩
theorem rule_56d1cfab6dd6_34 (e : Evidence) :
    review check_56d1cfab6dd6_34 e = .matched ↔ confirmed check_56d1cfab6dd6_34 e :=
  matched_iff check_56d1cfab6dd6_34 e
example : tests check_56d1cfab6dd6_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
