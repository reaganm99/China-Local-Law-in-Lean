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


/- 《宁波市水资源管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市水资源管理条例».Extra3

/- 原文
第三条　水资源属于国家所有。农村集体经济组织的水塘和由农村集体经济组织修建管理的水库中的水，归该农村集体经济组织使用。
-/

/- 水资源所有权及农村集体经济组织使用权。水资源属国家所有。对组织水塘及由同一组织修建且管理的水库，规定该组织的使用权。 -/
inductive WaterOwner where
  | state | collective | other
  deriving DecidableEq

def ownershipRecordMatches (resourceInScope : Bool) (recordedOwner : WaterOwner) : Bool :=
  resourceInScope && recordedOwner == .state

example : ownershipRecordMatches true .state = true := rfl
example : ownershipRecordMatches true .collective = false := rfl
example : ownershipRecordMatches false .state = false := rfl
-- 使用权和所有权分别核对。下列三个输入须针对同一农村集体经济组织。
def CollectiveUse (ownPond builtReservoir managesReservoir : Bool) : Prop :=
  ownPond = true ∨ (builtReservoir = true ∧ managesReservoir = true)
theorem management_alone_insufficient : ¬ CollectiveUse false false true := by
  unfold CollectiveUse
  decide
example : CollectiveUse false true true := by unfold CollectiveUse; decide
example : ¬ CollectiveUse false true false := by unfold CollectiveUse; decide

end LocalLaw.«浙江省».«宁波市».«宁波市水资源管理条例».Extra3
