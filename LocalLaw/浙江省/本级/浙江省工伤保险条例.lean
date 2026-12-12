import Std

/- 《浙江省工伤保险条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省工伤保险条例»

/- 原文
第十三条　用人单位或者受伤职工及其近亲属、工会组织在用人单位的法定申请时限内提出工伤认定申请的，提出申请前已发生的符合规定的工伤保险待遇等有关费用，由工伤保险基金负担。
用人单位或者受伤职工及其近亲属、工会组织均未在用人单位的法定申请时限内提出工伤认定申请的，提出申请前发生的符合规定的工伤保险待遇等有关费用，由用人单位负担。
-/

/- 申请前符合规定的费用。在单位法定申请时限内由任一允许主体申请的，基金负担；均未及时申请的，用人单位负担 -/
def fundPaysPreApplicationCosts (employerFiled workerOrRelativeFiled unionFiled : Bool) : Bool :=
  employerFiled || workerOrRelativeFiled || unionFiled

theorem fundWhenEmployerDidNotFile (workerOrRelativeFiled unionFiled : Bool) :
    fundPaysPreApplicationCosts false workerOrRelativeFiled unionFiled = true ↔
      workerOrRelativeFiled = true ∨ unionFiled = true := by
  cases workerOrRelativeFiled <;> cases unionFiled <;> decide

example : fundPaysPreApplicationCosts false false true = true := by decide
example : fundPaysPreApplicationCosts false false false = false := by decide

/- 原文
第二十七条　五级至十级工伤职工，保留劳动关系的，按照《工伤保险条例》规定享受相关待遇；工伤职工按月享受基本养老保险待遇后，继续保留工伤医疗保险待遇。
五级至十级工伤职工，解除或者终止劳动关系的，其一次性工伤医疗补助金和一次性伤残就业补助金，均以解除或者终止劳动关系时上年度全省职工月平均工资为基数，分别按照下列标准计发：五级伤残为三十个月，六级伤残为二十五个月，七级伤残为十个月，八级伤残为七个月，九级伤残为四个月，十级伤残为两个月。但职工离法定退休年龄不足五年的，一次性伤残就业补助金按照职工每增加一周岁递减百分之二十的标准支付。
-/

/- 解除或终止劳动关系时两项一次性补助金的月数标准。以解除或终止时上年度全省职工月平均工资为基数，按五至十级依次取三十、二十五、十、七、四、二个月；就业补助金另有距法定退休年龄不足五年时的递减规定 -/
inductive BenefitGrade where
  | five | six | seven | eight | nine | ten

def baseBenefitMonths : BenefitGrade → Nat
  | .five => 30
  | .six => 25
  | .seven => 10
  | .eight => 7
  | .nine => 4
  | .ten => 2

theorem baseBenefitMonthsBounds (grade : BenefitGrade) :
    2 ≤ baseBenefitMonths grade ∧ baseBenefitMonths grade ≤ 30 := by
  cases grade <;> decide

example : baseBenefitMonths .eight = 7 := by decide
example : baseBenefitMonths .nine ≠ baseBenefitMonths .ten := by decide

end LocalLaw.«浙江省».«本级».«浙江省工伤保险条例»
