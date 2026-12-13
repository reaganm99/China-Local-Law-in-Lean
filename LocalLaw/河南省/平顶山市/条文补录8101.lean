import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十三条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当向乡（镇）人民政府提出申请，
向字限定与同案行为核对
-/
def check_fc9e81568cf3_13 : Rule :=
  ⟨"在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人", false, .toward, "乡（镇）人民政府", "提出", "申请"⟩
theorem rule_fc9e81568cf3_13 (e : Evidence) :
    review check_fc9e81568cf3_13 e = .matched ↔ confirmed check_fc9e81568cf3_13 e :=
  matched_iff check_fc9e81568cf3_13 e
example : tests check_fc9e81568cf3_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十九条（节选）　新建居住区内绿地的面积和位置应当在房屋买卖合同中予以明示。
在字限定与同案行为核对
-/
def check_64d87ce544c6_19 : Rule :=
  ⟨"新建居住区内绿地的面积和位置", false, .setting, "房屋买卖合同中", "予以", "明示"⟩
theorem rule_64d87ce544c6_19 (e : Evidence) :
    review check_64d87ce544c6_19 e = .matched ↔ confirmed check_64d87ce544c6_19 e :=
  matched_iff check_64d87ce544c6_19 e
example : tests check_64d87ce544c6_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
