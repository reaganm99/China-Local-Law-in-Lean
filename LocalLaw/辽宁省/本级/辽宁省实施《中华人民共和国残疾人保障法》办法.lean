import Std

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2011-11-24
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国残疾人保障法》办法»

/- 原文
第十二条　省、市、县人民政府应当将残疾人教育纳入全民教育事业发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利。
对进城务工人员随迁的残疾儿童、少年，应当按照就近入学原则，安排在当地特殊教育学校或者公办普通学校随班就读，并享有其他接受义务教育学生和城市残疾学生同等的权利和待遇。
逐步实施残疾学生高中阶段免费教育。
普通高校全日制本专科在读的残疾学生和残疾人家庭子女，优先享受国家助学金。
-/

/- 普通高校国家助学金优先。普通高校全日制本专科在读且本人残疾或为残疾人家庭子女的学生适用优先规则 -/
def grantPriority (fullTimeOrdinaryCollege disabledStudent childOfDisabledFamily : Bool) : Bool :=
  fullTimeOrdinaryCollege && (disabledStudent || childOfDisabledFamily)

theorem article12_grantPriority (fullTimeOrdinaryCollege disabledStudent : Bool) :
    grantPriority fullTimeOrdinaryCollege disabledStudent true = fullTimeOrdinaryCollege := by
  cases fullTimeOrdinaryCollege <;> cases disabledStudent <;> rfl

example : grantPriority true false true = true := by decide
example : grantPriority false true true = false := by decide

/- 原文
第十三条　省、市、县人民政府应当完善特殊教育体系，逐步实现每县至少有一所
特殊教育学校。根据残疾人的数量、分布状况和残疾人类别等，在普通学校设置特殊教育班。鼓励和支持社会力量举办各类残疾人教育机构、捐资助学。
特殊教育学校（班）学生生均公用经费标准应当高于普通学校学生生均公用经费标准。
-/

/- 生均公用经费标准。特殊教育学校或班级学生的标准须严格高于普通学校学生的标准 -/
def fundingStandardCompliant (special ordinary : Nat) : Prop :=
  ordinary < special

theorem article13_equalStandardsInsufficient (amount : Nat) :
    ¬ fundingStandardCompliant amount amount := Nat.lt_irrefl amount

example : fundingStandardCompliant 101 100 := by unfold fundingStandardCompliant; decide
example : ¬ fundingStandardCompliant 100 100 := by unfold fundingStandardCompliant; decide

/- 原文
第十七条　国家机关、社会团体、企业事业单位和民办非企业单位应当按不低于本单位上年度在职职工总数百分之一点七的比例安置残疾人就业，并为残疾人提供适当的工种、岗位。未达到规定比例的，应当按其差额人数和该地区上一年度职工平均工资缴纳残疾人就业保障金。
残疾人就业保障金由县以上财政部门代扣、税务部门代征。其使用和管理按照国家和省有关规定执行。
-/

/- 按比例安置和保障金触发条件。以适用单位上年度在职人数为基数，低于千分之十七触发保障金义务 -/
def securityFundDue (coveredEmployer : Bool) (priorEmployees employedDisabled : Nat) : Prop :=
  coveredEmployer = true ∧ 1000 * employedDisabled < 17 * priorEmployees

theorem article17_thousandEmployeeThreshold (employedDisabled : Nat) :
    securityFundDue true 1000 employedDisabled ↔ employedDisabled < 17 := by
  simp only [securityFundDue, true_and]
  omega

example : securityFundDue true 1000 16 := by unfold securityFundDue; decide
example : ¬ securityFundDue true 1000 17 := by unfold securityFundDue; decide
example : ¬ securityFundDue false 1000 16 := by unfold securityFundDue; decide

/- 原文
第二十六条　鼓励个体就业残疾人参加社会保险。残疾人就业保障金有结余的地区，可以对贫困残疾人个体工商户缴纳基本养老保险给予适当补贴。
鼓励商业保险机构增设残疾人险种，鼓励有条件的地区与商业保险机构合作，为残疾人办理养老、医疗等补充保险。
-/

/- 个体工商户养老保险补贴。保障金有结余地区可以对贫困残疾人个体工商户缴纳基本养老保险给予适当补贴 -/
def pensionSubsidyPermitted (surplus poorDisabledProprietor paysBasicPension : Bool) : Bool :=
  surplus && poorDisabledProprietor && paysBasicPension

theorem article26_noSurplus (poorDisabledProprietor paysBasicPension : Bool) :
    pensionSubsidyPermitted false poorDisabledProprietor paysBasicPension = false := rfl

example : pensionSubsidyPermitted true true true = true := by decide
example : pensionSubsidyPermitted true true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国残疾人保障法》办法»
