import Std

/- 《宁波市精神卫生条例》
宁波市人民代表大会常务委员会 · 索引公布日 2012-04-09
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市精神卫生条例»

/- 原文
第八条　市和县（市）、区卫生行政部门应当设立专门机构或者配备专职人员，具体承办精神卫生工作管理业务。
-/

/- 市和县（市）、区卫生行政部门的管理业务设置。有关部门应设立专门机构或者配备专职人员 -/
def meetsAdministrativeStaffingRule (hasSpecialUnit hasDedicatedStaff : Bool) : Bool :=
  hasSpecialUnit || hasDedicatedStaff

theorem dedicatedStaffRequiredWithoutSpecialUnit (hasDedicatedStaff : Bool)
    (h : meetsAdministrativeStaffingRule false hasDedicatedStaff = true) :
    hasDedicatedStaff = true := by
  simpa [meetsAdministrativeStaffingRule] using h

example : meetsAdministrativeStaffingRule true false = true := by decide
example : meetsAdministrativeStaffingRule false true = true := by decide
example : meetsAdministrativeStaffingRule false false = false := by decide

/- 原文
第四十四条　精神障碍者病愈后，依法享有入学、应试、就业等方面的权利，除国家另有规定外，有关单位不得以其曾患精神障碍为由，取消其入学、应试、就业等方面的资格。
精神障碍者病愈后，有权参加各种形式的职业技能培训，提高就业能力。劳动和社会保障部门、残联应当为精神障碍者提供就业培训和推荐就业服务。
精神障碍者病愈后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工种和岗位，在待遇和福利等方面不得歧视。
-/

/- 第一款的入学、应试、就业资格保护。病愈后，除国家另有规定外，有关单位不得因曾患精神障碍而取消这三类资格 -/
inductive Eligibility where
  | schoolAdmission
  | examination
  | employment
  | other

def protectedFromCancellation
    (eligibility : Eligibility) (recovered separateNationalRule basedOnHistory : Bool) :
    Bool :=
  match eligibility with
  | .schoolAdmission | .examination | .employment =>
      recovered && !separateNationalRule && basedOnHistory
  | .other => false

theorem protectsEligibilityAfterRecovery (eligibility : Eligibility)
    (listed : eligibility ≠ .other) :
    protectedFromCancellation eligibility true false true = true := by
  cases eligibility <;> simp_all [protectedFromCancellation]

example : protectedFromCancellation .schoolAdmission true false true = true := by decide
example : protectedFromCancellation .examination true true true = false := by decide
example : protectedFromCancellation .employment true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市精神卫生条例»
