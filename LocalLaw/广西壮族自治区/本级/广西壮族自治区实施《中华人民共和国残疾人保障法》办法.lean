import Std

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-11-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国残疾人保障法》办法»

/- 原文
第二十条　国家机关、社会团体、企业事业单位、民办非企业单位（以下统称用人单位）应当安排残疾人就业，安排残疾人就业的比例不得低于本单位在职职工总数的1.5％。未安排残疾人就业或者安排残疾人就业达不到规定比例的，应当缴纳残疾人就业保障金。
残疾人就业保障金按照年度应当安排残疾人就业的差额人数与统计部门公布的当地职工上年度平均工资之积计算。
-/

/- 残疾人就业比例及就业保障金缴纳触发条件。用人单位未安排残疾人就业或安排比例低于在职职工总数的百分之一点五时，应当缴纳残疾人就业保障金。 -/
def disabilityFundDue (employees disabledEmployees : Nat) : Prop :=
  disabledEmployees = 0 ∨ 200 * disabledEmployees < 3 * employees

theorem three_of_two_hundred_meets_quota (disabledEmployees : Nat)
    (h : 3 ≤ disabledEmployees) : ¬ disabilityFundDue 200 disabledEmployees := by
  unfold disabilityFundDue
  omega

example : disabilityFundDue 200 2 := by
  unfold disabilityFundDue
  decide
example : ¬ disabilityFundDue 200 3 := by
  unfold disabilityFundDue
  decide

/- 原文
第二十七条　县级以上人民政府应当建立公益性残疾人托养服务机构，对生活不能自理、家庭没有陪护人的重度残疾人实行集中托养。
-/

/- 重度残疾人集中托养适用条件。生活不能自理、且家庭没有陪护人的重度残疾人，属于本条实行集中托养的对象。 -/
def centralizedCareApplies
    (severeDisability canLiveIndependently hasFamilyCaregiver : Bool) : Prop :=
  severeDisability = true ∧ canLiveIndependently = false ∧ hasFamilyCaregiver = false

theorem family_caregiver_excludes_this_rule (severeDisability canLiveIndependently : Bool) :
    ¬ centralizedCareApplies severeDisability canLiveIndependently true := by
  intro applies
  have caregiverAbsent := applies.2.2
  contradiction

example : centralizedCareApplies true false false := by
  unfold centralizedCareApplies
  decide
example : ¬ centralizedCareApplies true true false := by
  unfold centralizedCareApplies
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国残疾人保障法》办法»
