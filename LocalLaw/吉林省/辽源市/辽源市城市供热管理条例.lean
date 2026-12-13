import Std

/- 《辽源市城市供热管理条例》
辽源市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-08-08
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市城市供热管理条例»

/- 原文
第三十八条　因下列情形之一，热用户室内温度达不到规定标准或者合同约定温度的，供热经营企业不承担相应责任：
（一）铺设、安装室内供热设施不符合技术规程或者设计标准的；
（二）室内装修或者其他设施严重遮挡散热器，影响供热效果的。
-/

/- 低温责任例外。室温低于适用标准或约定且由列举情形所致时免除相应责任，严重遮挡须影响供热效果 -/
def temperatureExemption
    (belowTarget defectiveInstallationCausedShortfall severelyBlocked
      affectedHeating obstructionCausedShortfall : Bool) : Bool :=
  belowTarget && (defectiveInstallationCausedShortfall ||
    (severelyBlocked && affectedHeating && obstructionCausedShortfall))

theorem unaffectedObstructionDoesNotTriggerExemption (belowTarget blocked caused : Bool) :
    temperatureExemption belowTarget false blocked false caused = false := by
  cases belowTarget <;> cases blocked <;> rfl

example : temperatureExemption true false true true true = true := by decide
example : temperatureExemption true false true false true = false := by decide

/- 原文
第五十六条　应急接管期间，接管企业应当采取有效措施，向热用户提供安全稳定的供热服务，对接管项目收取的热费及支出情况单独记账，独立核算，接受有关部门的监督，发现问题及时整改。接管企业为保障基本供热服务所产生的改造、运行等费用，被接管企业应及时足额偿还。
-/

/- 应急接管项目记账及整改。应急接管期间要求安全稳定供热、热费及支出分别实行项目单独记账、独立核算并接受监督，发现问题须及时整改 -/
def takeoverChecklist
    (safeStableHeating separateFeeLedger separateExpenseLedger independentAccounting
      supervised issueFound timelyCorrection : Bool) : Bool :=
  safeStableHeating && separateFeeLedger && separateExpenseLedger &&
    independentAccounting && supervised && (!issueFound || timelyCorrection)

theorem unresolvedFindingFailsTakeoverChecklist (heating fees expenses accounting oversight : Bool) :
    takeoverChecklist heating fees expenses accounting oversight true false = false := by
  simp [takeoverChecklist]

example : takeoverChecklist true true true true true false false = true := by decide
example : takeoverChecklist true true true true true true false = false := by decide

/- 原文
第六十二条　违反本条例规定，建设单位未对新建建筑配套供热设施进行验收或者验收不合格交付使用的，依据《建设工程质量管理条例》规定处罚。
-/

/- 新建建筑配套供热设施验收。建设单位未验收，或者验收不合格且交付使用，触发按建设工程质量管理条例处罚的转引 -/
inductive HeatingAcceptance where
  | missing | failed | passed

def acceptancePenaltyReferral
    (newBuildingSupportingHeating : Bool) (acceptance : HeatingAcceptance)
    (delivered : Bool) : Bool :=
  newBuildingSupportingHeating &&
    match acceptance with
    | .missing => true
    | .failed => delivered
    | .passed => false

theorem passingAcceptancePrecludesReferral (covered delivered : Bool) :
    acceptancePenaltyReferral covered .passed delivered = false := by
  simp [acceptancePenaltyReferral]

example : acceptancePenaltyReferral true .failed true = true := by decide
example : acceptancePenaltyReferral true .failed false = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市城市供热管理条例»
