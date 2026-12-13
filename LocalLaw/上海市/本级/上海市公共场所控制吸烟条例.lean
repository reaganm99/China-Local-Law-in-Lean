import Std

/- 《上海市公共场所控制吸烟条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-10-28，施行日 2022-10-28
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
-/

namespace LocalLaw.«上海市».«本级».«上海市公共场所控制吸烟条例»

/- 原文
第三条　本市控烟工作实行“限定场所、分类管理、单位负责、公众参与、综合治理”的原则。
-/

/- 控烟工作的治理原则。以合取表示条例并列列出的场所限定、分类管理、单位负责、公众参与和综合治理。 -/
def reflectsSmokingControlPrinciples (limitedSites classifiedManagement
    unitResponsibility publicParticipation integratedGovernance : Bool) : Bool :=
  limitedSites && classifiedManagement && unitResponsibility &&
    publicParticipation && integratedGovernance

theorem lackOfPublicParticipationFailsPrinciples (sites classes units governance : Bool) :
    reflectsSmokingControlPrinciples sites classes units false governance = false := by
  simp [reflectsSmokingControlPrinciples]

example : reflectsSmokingControlPrinciples true true true true true = true := by decide
example : reflectsSmokingControlPrinciples true false true true true = false := by decide

end LocalLaw.«上海市».«本级».«上海市公共场所控制吸烟条例»
