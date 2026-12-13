import Std

/- 《邯郸市城市供水用水管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-04-12，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市供水用水管理条例»

/- 原文
第十六条　城市供水工程建设资金，除国家投资外，可以采取地方自筹、利用国内外资金和受益单位共同筹措等多种渠道解决。
-/

/- 城市供水工程建设非国家投资渠道的明示列举。国家投资之外，列举地方自筹、利用国内外资金和受益单位共同筹措等渠道 -/
inductive Article16FundingSource where
  | nationalInvestment
  | locallyRaised
  | domesticCapital
  | foreignCapital
  | jointlyRaisedByBeneficiaries

def article16ListedAdditionalSource : Article16FundingSource → Bool
  | .nationalInvestment => false
  | .locallyRaised | .domesticCapital | .foreignCapital | .jointlyRaisedByBeneficiaries =>
      true

def article16AllListedAdditionalSources (sources : List Article16FundingSource) : Bool :=
  sources.all article16ListedAdditionalSource

theorem article16_local_and_beneficiary_funding (sources : List Article16FundingSource) :
    article16AllListedAdditionalSources
      (.locallyRaised :: .jointlyRaisedByBeneficiaries :: sources) =
        article16AllListedAdditionalSources sources := by
  simp [article16AllListedAdditionalSources, article16ListedAdditionalSource]

example : article16AllListedAdditionalSources [.locallyRaised, .foreignCapital] = true := by
  decide

example : article16AllListedAdditionalSources [.locallyRaised, .nationalInvestment] =
    false := by
  decide

/- 原文
第二十二条　城市供水企业对居民用水应当达到结算水表一户一表、水表出户、向最终用户收费的给水要求。
不具备条件的，由市人民政府制定具体办法逐步予以改造。
新建、扩建、改建工程项目中的结算水表须按户外设置进行设计和施工。
城市供水企业应当定期查表计量，并以所设的结算水表示值收取水费。结算水表发生故障未影响用水或者由于用户责任造成无法抄表不能准确计量时，按前三个月平均用水量计收水费。
-/

/- 第四款按前三个月平均用水量计费的两种情形。结算水表故障且未影响用水，或者用户责任造成无法抄表且不能准确计量，触发前三个月平均用水量计费规则 -/
def article22ChargeByThreeMonthAverage
    (meterFault waterUseAffected userCausedUnreadability accurateMeasurementImpossible :
      Bool) : Bool :=
  (meterFault && !waterUseAffected) ||
    (userCausedUnreadability && accurateMeasurementImpossible)

theorem article22_disrupted_supply_without_user_fault
    (meterFault accurateMeasurementImpossible : Bool) :
    article22ChargeByThreeMonthAverage meterFault true false accurateMeasurementImpossible =
      false := by
  simp [article22ChargeByThreeMonthAverage]

example : article22ChargeByThreeMonthAverage true false false false = true := by decide
example : article22ChargeByThreeMonthAverage false false true true = true := by decide
example : article22ChargeByThreeMonthAverage true true false true = false := by decide
example : article22ChargeByThreeMonthAverage false false true false = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市城市供水用水管理条例»


/- 《邯郸市城市供水用水管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-04-12，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市供水用水管理条例».Extra10

/- 原文
第十条　新安装或者维修后的供水管道及设备，应当进行清洗和消毒，经检验水质合格后，方可供水。
-/

/- 仅表示新装或维修后供水的检验合格前提。新装或者维修后，水质检验合格是恢复或开始供水的必要条件，其他法定前提由参数表示。 -/
def supplyConditionsMet (newlyInstalled repaired passedTest otherConditions : Bool) : Bool :=
  !(newlyInstalled || repaired) || (passedTest && otherConditions)

theorem supply_requires_passing_test (otherConditions : Bool) :
    supplyConditionsMet false true false otherConditions = false := rfl

example : supplyConditionsMet true false true true = true := rfl
example : supplyConditionsMet true false false true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市城市供水用水管理条例».Extra10
