import Std

/- 《浙江省促进中小微企业发展条例》
浙江省人民代表大会 · 索引公布日 2023-01-16，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
-/

namespace LocalLaw.«浙江省».«本级».«浙江省促进中小微企业发展条例»

/- 原文
第四十六条　经济和信息化主管部门可以通过发放服务券等方式，对购买市场化服务的中小微企业给予支持。服务券可以用于提供创业辅导、人才引进、技能培训、数字化应用、质量认证、市场开拓等服务。
服务券可以在全省范围内使用，探索在长三角地区通用通兑。服务券的使用管理办法，由省经济和信息化主管部门会同省财政部门制定。
中小微企业使用科技创新券的，按照省有关规定执行。
-/

/- 服务券在本省使用的适用情形。经济和信息化主管部门可以通过服务券支持购买市场化服务的中小微企业，服务券可在全省使用。 -/
def provincialVoucherEligible (isSME buysMarketService usedInProvince : Bool) : Bool :=
  isSME && buysMarketService && usedInProvince

theorem provincialVoucherScope (sme market localUse : Bool) :
    provincialVoucherEligible sme market localUse = true ↔
      sme = true ∧ market = true ∧ localUse = true := by
  cases sme <;> cases market <;> cases localUse <;> decide

example : provincialVoucherEligible true true true = true := by decide
example : provincialVoucherEligible true false true = false := by decide

/- 原文
第五十六条　县级以上人民政府及有关部门实施监督检查，应当综合考虑中小微企业的信用等级、违法风险程度等因素，合理确定随机抽查的比例和频次，不得妨碍企业正常生产经营活动。
行政机关、司法机关应当依法慎重使用查封、扣押、冻结等强制措施；确需查封、扣押、冻结的，应当最大限度降低对中小微企业正常生产经营活动的影响，不得超标的或者超范围查封、扣押、冻结财产，并在条件允许情况下为企业预留必要的流动资金和往来账户。
-/

/- 确需实施强制措施时的财产范围和预留要求。确需查封、扣押、冻结财产时，不得超标的或者超范围，且条件允许时须预留必要的流动资金和往来账户。 -/
def assetMeasureSafeguards
    (excessValue excessScope reserveFeasible fundsReserved accountsReserved : Bool) : Bool :=
  !excessValue && !excessScope && (!reserveFeasible || (fundsReserved && accountsReserved))

theorem requiredReservesWhenFeasible (v s f a : Bool)
    (h : assetMeasureSafeguards v s true f a = true) :
    f = true ∧ a = true := by
  cases v <;> cases s <;> cases f <;> cases a <;> simp_all [assetMeasureSafeguards]

example : assetMeasureSafeguards false false true true true = true := by decide
example : assetMeasureSafeguards false false true true false = false := by decide
example : assetMeasureSafeguards false false false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省促进中小微企业发展条例»
