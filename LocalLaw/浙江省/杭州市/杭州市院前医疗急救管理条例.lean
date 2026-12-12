import Std

/- 《杭州市院前医疗急救管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-12
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市院前医疗急救管理条例»

/- 原文
第二十七条　市和区、县（市）人民政府应当把院前医疗急救工作经费纳入年度财政预算，按照规定用于下列院前医疗急救事项：
（一）急救中心和符合布局规划的急救点建设及运行；
（二）急救车辆、急救设施设备和相关安全设施、通讯设备的配置、维护与更新；
（三）应急药品和其他急救物资的储备；
（四）突发事件紧急医疗救援和政府指令性医疗保障；
（五）急救人员的配置、培训和演练；
（六）群众性自救、互救知识的宣传教育和公益性培训；
（七）其他院前医疗急救事项。
-/

/- 院前医疗急救年度预算与经费用途。市和区、县（市）人民政府须将经费纳入年度财政预算并用于规定事项 -/
def compliantFunding (inAnnualBudget usedForPrescribedPurposes : Bool) : Bool :=
  inAnnualBudget && usedForPrescribedPurposes

theorem compliant_funding_is_in_annual_budget (budgeted prescribed : Bool)
    (h : compliantFunding budgeted prescribed = true) : budgeted = true := by
  cases budgeted <;> simp [compliantFunding] at *

example : compliantFunding true true = true := by decide
example : compliantFunding true false = false := by decide

/- 原文
第二十九条　在确保道路交通安全的前提下，执行急救任务的救护车享有道路优先通行权，不受行驶时间、行驶路线、行驶方向、行驶速度和信号灯的限制，在禁停路段可以临时停车。
行人和行驶中的车辆遇到执行急救任务及返回院前医疗急救服务机构的救护车和人员时，应当主动让行，并提供方便。
公安机关交通管理部门对因让行执行急救任务的救护车而导致的违反交通规则的行为，经查证属实后，免予行政处罚。对不按照规定为执行急救任务的救护车让行的车辆、行人依照相关法律、法规进行处理。
-/

/- 因让行导致交通违规的免罚。因让行执行急救任务的救护车导致交通违规且经查证属实的，免予行政处罚 -/
def exemptForYielding (trafficViolation causedByYielding ambulanceOnDuty verified : Bool) :
    Bool :=
  trafficViolation && causedByYielding && ambulanceOnDuty && verified

theorem exemption_for_yielding_requires_verification
    (violation yielded onDuty verified : Bool)
    (h : exemptForYielding violation yielded onDuty verified = true) : verified = true := by
  cases verified <;> simp [exemptForYielding] at *

example : exemptForYielding true true true true = true := by decide
example : exemptForYielding true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市院前医疗急救管理条例»
