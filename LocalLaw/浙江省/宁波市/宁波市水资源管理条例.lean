import Std

/- 《宁波市水资源管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市水资源管理条例»

/- 原文
第十七条　凡利用水工程或机械提水设施直接从江河、溪流、渠道、湖泊、水库取水或开采地下水的单位和个人，除法律、法规规定不需要申请或免予申请取水许可证的以外，均应当执行取水许可制度，按照国家规定的程序向取水口所在地县（市）、区水行政主管部门申请办理取水许可证。
-/

/- 取水许可申请的范围与例外。利用规定设施直接从列举地表水源取水或开采地下水时，依法无须申请或免予申请的除外 -/
def waterPermitApplicationRequired
    (usesWaterProject usesMechanicalLifting directlyTakesListedSurfaceWater
      extractsGroundwater applicationNotRequired applicationExempt : Bool) : Bool :=
  (usesWaterProject || usesMechanicalLifting) &&
    (directlyTakesListedSurfaceWater || extractsGroundwater) &&
    !applicationNotRequired && !applicationExempt

theorem statutoryExceptionsRemoveApplicationRequirement
    (usesWaterProject usesMechanicalLifting directlyTakesListedSurfaceWater
      extractsGroundwater applicationNotRequired applicationExempt : Bool)
    (h : applicationNotRequired = true ∨ applicationExempt = true) :
    waterPermitApplicationRequired usesWaterProject usesMechanicalLifting
      directlyTakesListedSurfaceWater extractsGroundwater applicationNotRequired
      applicationExempt = false := by
  rcases h with h | h <;> simp [waterPermitApplicationRequired, h]

example : waterPermitApplicationRequired false true false true false false = true := by decide
example : waterPermitApplicationRequired true false true false true false = false := by decide
example : waterPermitApplicationRequired false false true false false false = false := by decide

/- 原文
第二十一条　持有取水许可证的单位和个人，除国家规定免缴外，均应向水行政主管部门缴纳水资源费。使用供水工程供应的水，应向供水单位缴纳水费。
水资源费、水费的收取、管理和使用，按照国家、省、市有关规定执行。
-/

/- 水资源费和水费的缴纳。持证取水人除国家规定免缴外向水行政主管部门缴纳水资源费，使用供水工程供水的向供水单位缴纳水费 -/
def waterFeeObligations (holdsPermit nationalResourceFeeExemption usesSupplyProject : Bool) :
    Bool × Bool :=
  (holdsPermit && !nationalResourceFeeExemption, usesSupplyProject)

theorem resourceFeeExemptionPreservesSupplyFee (holdsPermit : Bool) :
    waterFeeObligations holdsPermit true true = (false, true) := by
  simp [waterFeeObligations]

example : waterFeeObligations true false true = (true, true) := by decide
example : waterFeeObligations true false false = (true, false) := by decide
example : waterFeeObligations true true true = (false, true) := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市水资源管理条例»
