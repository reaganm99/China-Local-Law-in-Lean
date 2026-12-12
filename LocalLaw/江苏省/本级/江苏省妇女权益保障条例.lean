import Std

/- 《江苏省妇女权益保障条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
-/

namespace LocalLaw.«江苏省».«本级».«江苏省妇女权益保障条例»

/- 原文
第二十九条　教育、人力资源社会保障等有关部门和学校、用人单位应当执行国家有关规定，保障妇女在入学、升学、授予学位、派出留学、就业指导和服务等方面享有与男子平等的权利。
学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。
-/

/- 学校录取中的性别限制。除国家规定的特殊专业外，学校不得以性别为由拒绝录取女性或者提高录取标准。 -/
def prohibitedAdmissionTreatment (nationalSpecialMajor sexBased refusal higherStandard : Bool) :
    Bool :=
  !nationalSpecialMajor && sexBased && (refusal || higherStandard)

theorem sexBasedHigherStandardProhibited (refusal : Bool) :
    prohibitedAdmissionTreatment false true refusal true = true := by
  cases refusal <;> decide

example : prohibitedAdmissionTreatment false true true false = true := by decide
example : prohibitedAdmissionTreatment true true true false = false := by decide

/- 原文
第四十四条　农村集体经济组织章程、村民自治章程、村规民约，农村集体经济组织成员大会、成员代表大会、村民委员会、村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定，不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
农村集体经济组织不得因妇女离婚、丧偶，取消其农村集体经济组织成员身份。妇女结婚，未取得其他农村集体经济组织成员身份的，原农村集体经济组织不得取消其成员身份。
-/

/- 农村集体经济组织成员身份。对以离婚或丧偶为由取消成员身份，以及以结婚为由取消尚未取得其他组织成员身份的妇女成员身份，规定禁止。 -/
inductive MembershipCancellationGround where
  | divorce | widowhood | marriage | other

def cancellationProhibitedOnGround (ground : MembershipCancellationGround)
    (otherMembership : Bool) : Bool :=
  match ground with
  | .divorce | .widowhood => true
  | .marriage => !otherMembership
  | .other => false

theorem marriageWithoutOtherMembershipProtected :
    cancellationProhibitedOnGround .marriage false = true := by
  rfl

example : cancellationProhibitedOnGround .widowhood true = true := by decide
example : cancellationProhibitedOnGround .marriage true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省妇女权益保障条例»
