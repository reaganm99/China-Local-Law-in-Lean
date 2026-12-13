import Std

/- 《承德市机动车停车场条例》
承德市人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
-/

namespace LocalLaw.«河北省».«承德市».«承德市机动车停车场条例»

/- 原文
第十三条　停车场建设项目应当按照批准的设计、相关技术标准和规范进行施工。
停车场建设竣工后，未经验收或者验收不合格的，不得投入使用，杜绝停车设施缓建、少配。
-/

/- 竣工后的使用限制。未经竣工验收或者验收不合格均触发本条的投用禁令 -/
def useBarredAfterCompletion (completed inspected passed : Bool) : Bool :=
  completed && !(inspected && passed)

theorem failedAcceptanceBarsUse :
    useBarredAfterCompletion true true false = true := by decide

example : useBarredAfterCompletion true false false = true := by decide
example : useBarredAfterCompletion true true true = false := by decide

/- 原文
第三十条　本市停车场服务收费根据不同性质、不同类型，分别实行政府定价、市场调节价。
政府投资建设的公共停车场应当采用招标、拍卖的方式依法确定经营者，停车收费实行政府定价，招标、拍卖等收入全额上缴本级财政。政府投资建设的停车场，应当确定一定比例的免费停车场为公众提供停车服务。
社会投资建设的公共停车场遵循"谁投资，谁受益"基本原则，实行市场化经营，停车收费实行政府指导下的市场调节价。
道路停车泊位包括计时收费停车和免费限时停车。
-/

/- 公共停车场的投资与收费。政府投资建设的公共停车场实行政府定价，社会投资建设的公共停车场实行政府指导下的市场调节价 -/
inductive ParkingInvestment where
  | government
  | social

inductive PublicParkingPrice where
  | governmentSet
  | marketAdjustedUnderGovernmentGuidance
  deriving DecidableEq

def publicParkingPrice : ParkingInvestment → PublicParkingPrice
  | .government => .governmentSet
  | .social => .marketAdjustedUnderGovernmentGuidance

theorem publicParkingPriceDependsOnInvestment :
    publicParkingPrice .government ≠ publicParkingPrice .social := by decide

example : publicParkingPrice .social = .marketAdjustedUnderGovernmentGuidance := by decide
example : publicParkingPrice .social ≠ .governmentSet := by decide

end LocalLaw.«河北省».«承德市».«承德市机动车停车场条例»
