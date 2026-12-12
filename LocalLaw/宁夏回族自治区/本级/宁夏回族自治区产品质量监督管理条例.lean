import Std

/- 《宁夏回族自治区产品质量监督管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2005-03-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区产品质量监督管理条例»

/- 原文
第十一条　监督抽查不得向被抽查者收费，所需检验费用由自治区财政部门核拨。统一监督检查、定期监督检查和日常监督检查所需的检验费用，按照国家和自治区有关规定执行。
-/

/- 监督抽查的检验费用。监督抽查不得向被抽查者收费，所需检验费用由自治区财政部门核拨。 -/
def spotCheckFundingCompliant (chargesInspectedParty regionalFinanceAllocates : Bool) : Bool :=
  !chargesInspectedParty && regionalFinanceAllocates

theorem chargingViolatesSpotCheckFunding (regionalFinanceAllocates : Bool) :
    spotCheckFundingCompliant true regionalFinanceAllocates = false := by
  rfl

example : spotCheckFundingCompliant false true = true := rfl
example : spotCheckFundingCompliant false false = false := rfl

/- 原文
第十四条　产品质量监督检查结果应当告知被检查者；监督抽查，统一监督检查、定期监督检查结果，应当向社会公布。
产品质量监督管理部门在监督检查中，经检验有严重质量问题的产品，应当查封或者扣押，并依法向社会及时公布企业名称和产品名称。
-/

/- 第一款监督检查结果告知与公布。各类检查结果均应告知被检查者，监督抽查、统一监督检查和定期监督检查的结果还应向社会公布。 -/
inductive InspectionKind where
  | spot | unified | periodic | daily

def resultsDisclosureCompliant (kind : InspectionKind) (notified published : Bool) : Bool :=
  match kind with
  | .spot | .unified | .periodic => notified && published
  | .daily => notified

theorem periodicCheckRequiresPublication (notified : Bool) :
    resultsDisclosureCompliant .periodic notified false = false := by
  cases notified <;> rfl

example : resultsDisclosureCompliant .spot true true = true := rfl
example : resultsDisclosureCompliant .unified false true = false := rfl
example : resultsDisclosureCompliant .daily true false = true := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区产品质量监督管理条例»
