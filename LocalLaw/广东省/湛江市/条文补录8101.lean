import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十条（节选）　不动产登记机构应当与住房城乡建设部门、生态环境保护部门、水务部门、税务部门、公用企事业单位、金融机构等加强协作，
与字限定与同案行为核对
-/
def check_5f37970b3d5d_20 : Rule :=
  ⟨"不动产登记机构", false, .withParty, "住房城乡建设部门、生态环境保护部门、水务部门、税务部门、公用企事业单位、金融机构等", "加强", "协作"⟩
theorem rule_5f37970b3d5d_20 (e : Evidence) :
    review check_5f37970b3d5d_20 e = .matched ↔ confirmed check_5f37970b3d5d_20 e :=
  matched_iff check_5f37970b3d5d_20 e
example : tests check_5f37970b3d5d_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第二十四条（节选）　市、县（市、区）人民政府可以与保护责任人签订历史建筑保护责任书，
与字限定与同案行为核对
-/
def check_80df0ed8ef3c_24 : Rule :=
  ⟨"市、县（市、区）人民政府", true, .withParty, "保护责任人", "签订", "历史建筑保护责任书"⟩
theorem rule_80df0ed8ef3c_24 (e : Evidence) :
    review check_80df0ed8ef3c_24 e = .matched ↔ confirmed check_80df0ed8ef3c_24 e :=
  matched_iff check_80df0ed8ef3c_24 e
example : tests check_80df0ed8ef3c_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
