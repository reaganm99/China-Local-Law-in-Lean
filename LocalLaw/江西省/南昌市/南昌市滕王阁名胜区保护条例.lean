import Std

/- 《南昌市滕王阁名胜区保护条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612876b022349d
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市滕王阁名胜区保护条例»

/- 原文
第五条　景区、控制发展区的详细规划，由市滕王阁管理部门根据市城市总体规划和历史文化名城规划的要求编制，经市规划部门审核，报市人民政府审查批准。
经批准的景区、控制发展区的详细规划，任何单位和个人不得擅自改变；确需改变的，必须按照前款规定程序报经批准。
市人民政府应当将景区、控制发展区详细规划的编制和实施情况向市人民代表大会常务委员会报告。
-/

/- 改变已批准的景区或控制发展区详细规划。确需改变的须按原规定程序报经批准。 -/
def planChangeCompliant (necessary preparedUnderRequiredPlans planningReview cityApproval : Bool) : Bool :=
  necessary && preparedUnderRequiredPlans && planningReview && cityApproval

theorem planChangeRequiresPlanningReview (necessary prepared cityApproval : Bool) :
    planChangeCompliant necessary prepared false cityApproval = false := by
  simp [planChangeCompliant]

example : planChangeCompliant true true true true = true := by decide
example : planChangeCompliant true true true false = false := by decide

/- 原文
第七条　景区建设和维护资金的来源：
（一）政府专项拨款；
（二）门票收入；
（三）社会捐赠；
（四）其他收入。
景区建设和维护资金应当专户储存，专款专用，不得挪作他用。
-/

/- 景区建设和维护资金的保管与使用。资金须专户储存并专款专用。 -/
def scenicFundsCompliant (dedicatedAccount dedicatedUse : Bool) : Bool :=
  dedicatedAccount && dedicatedUse

theorem dedicatedAccountDoesNotAllowDiversion :
    scenicFundsCompliant true false = false := by decide

example : scenicFundsCompliant true true = true := by decide
example : scenicFundsCompliant false true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市滕王阁名胜区保护条例»
