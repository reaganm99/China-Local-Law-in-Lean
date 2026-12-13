import Std

/- 《玉林市九洲江流域水质保护条例》
玉林市人民代表大会常务委员会 · 索引公布日 2017-10-20，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市九洲江流域水质保护条例»

/- 原文
第三条　九洲江流域水质保护坚持政府主导、公众参与、保护为主、统筹规划、综合治理、属地管理的原则。
-/

/- 九洲江流域水质保护的原则。以六项条文原则共同纳入治理安排作为判断条件。 -/
def jiuzhouPrinciples (governmentLeadership publicParticipation protectionPriority coordinatedPlanning integratedManagement territorialManagement : Bool) : Bool :=
  governmentLeadership && publicParticipation && protectionPriority && coordinatedPlanning && integratedManagement && territorialManagement

theorem jiuzhouPrinciplesRequiresParticipation (governmentLeadership protectionPriority coordinatedPlanning integratedManagement territorialManagement : Bool) :
    jiuzhouPrinciples governmentLeadership false protectionPriority coordinatedPlanning integratedManagement territorialManagement = false := by
  simp [jiuzhouPrinciples]

example : jiuzhouPrinciples true true true true true true = true := by decide
example : jiuzhouPrinciples true false true true true true = false := by decide

/- 原文
第十七条　禁止在九洲江流域范围内新建、改建、扩建下列项目：
（一）涉重金属矿的选矿项目；
（二）化学制浆造纸、制革、印染、电镀、冶炼项目；
（三）使用、储存、生产危险化学品或者有生产废水排放的化工项目；
（四）排放含有持久性有机污染物和含汞、镉、铅、铬、砷等水污染物的项目；
（五）其他严重污染水环境的项目。
-/

/- 九洲江流域内的禁止项目。流域内新建、改建或扩建所列类别项目时适用，其他严重污染水环境项目同样纳入。 -/
inductive ConstructionKind where
  | newBuild | rebuild | expand | other

inductive WaterProject where
  | heavyMetalOreBeneficiation | chemicalPulpAndPaper | tanning | printingAndDyeing
  | electroplating | smelting | regulatedChemicalProject | listedPollutantDischarge
  | otherSevereWaterPollution | other

def basinProjectProhibited (withinBasin : Bool) (action : ConstructionKind)
    (project : WaterProject) : Bool :=
  withinBasin &&
  (match action with | .newBuild | .rebuild | .expand => true | .other => false) &&
  (match project with | .other => false | _ => true)

theorem outsideBasinNotProhibited (action : ConstructionKind) (project : WaterProject) :
    basinProjectProhibited false action project = false := by rfl

example : basinProjectProhibited true .expand .electroplating = true := by decide
example : basinProjectProhibited true .other .electroplating = false := by decide

/- 原文
第四十五条　违反本条例第十七条规定，在九洲江流域范围内新建、改建、扩建以下项目之一的，由县级以上人民政府责令拆除或者关闭：
（一）涉重金属矿的选矿项目；
（二）化学制浆造纸、制革、印染、电镀、冶炼项目；
（三）使用、储存、生产危险化学品或者有生产废水排放的化工项目；
（四）排放含有持久性有机污染物和含汞、镉、铅、铬、砷等水污染物的项目；
（五）其他严重污染水环境的项目。
已经建成污染严重的项目，在限定期限内不依法搬迁或者关闭的，依照前款处理。
-/

/- 禁止建设及逾期未搬迁或关闭情形的行政处理。第十七条违法行为或已经建成且污染严重的项目逾期未依法搬迁或关闭，触发县级以上人民政府责令拆除或关闭。 -/
def countyOrHigherRemovalOrClosureRequired
    (prohibitedConstruction alreadyBuilt seriouslyPolluting deadlineExpired resolvedLawfully : Bool) : Bool :=
  prohibitedConstruction || (alreadyBuilt && seriouslyPolluting && deadlineExpired && !resolvedLawfully)

theorem timelyResolutionAvoidsOrder (alreadyBuilt seriouslyPolluting deadlineExpired : Bool) :
    countyOrHigherRemovalOrClosureRequired false alreadyBuilt seriouslyPolluting deadlineExpired true = false := by
  simp [countyOrHigherRemovalOrClosureRequired]

example : countyOrHigherRemovalOrClosureRequired false true true true false = true := by decide
example : countyOrHigherRemovalOrClosureRequired false true true false false = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市九洲江流域水质保护条例»
