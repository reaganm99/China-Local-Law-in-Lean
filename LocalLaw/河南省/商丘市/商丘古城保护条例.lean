import Std

/- 《商丘古城保护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
-/

namespace LocalLaw.«河南省».«商丘市».«商丘古城保护条例»

/- 原文
第二十八条　归德府古城内的消防设施、消防通道，应当按照消防技术标准和规范设置。确因古城保护需要，无法按照标准和规范设置的，由消防救援机构会同自然资源和规划主管部门制定相应的防火安全保护方案。
归德府古城内的单位和个人应当做好消防工作，按照有关法律法规和技术规范配备相应的消防器材。
禁止在归德府古城内经营或者储存易燃易爆、有毒有害物品。
-/

/- 归德府古城内特定物品经营和储存禁令。在古城内经营或者储存易燃易爆、有毒有害物品，适用禁令。 -/
def prohibitedGoodsActivity (inOldCity listedGoods sellingOrOperating storing : Bool) : Bool :=
  inOldCity && listedGoods && (sellingOrOperating || storing)

theorem listedGoodsBusinessProhibited (storing : Bool) :
    prohibitedGoodsActivity true true true storing = true := by
  simp [prohibitedGoodsActivity]

example : prohibitedGoodsActivity true true false true = true := by decide
example : prohibitedGoodsActivity false true true true = false := by decide
example : prohibitedGoodsActivity true false true true = false := by decide

/- 原文
第三十二条　归德府古城内禁止露天烧烤食品，禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘或者恶臭气体的物质。
-/

/- 归德府古城内露天烧烤与焚烧禁令。古城内露天烧烤食品即受禁止。焚烧则以物质明列或者产生有毒有害烟尘、恶臭气体为条件。 -/
def prohibitedOpenAirActivity
    (inOldCity outdoorFoodGrilling burning listedMaterial harmfulSmoke foulGas : Bool) : Bool :=
  inOldCity && (outdoorFoodGrilling || (burning && (listedMaterial || harmfulSmoke || foulGas)))

theorem unlistedOdorousBurningProhibited :
    prohibitedOpenAirActivity true false true false false true = true := by decide

example : prohibitedOpenAirActivity true true false false false false = true := by decide
example : prohibitedOpenAirActivity true false true true false false = true := by decide
example : prohibitedOpenAirActivity true false true false false false = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘古城保护条例»


/- 《商丘古城保护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
-/

namespace LocalLaw.«河南省».«商丘市».«商丘古城保护条例».Extra5

/- 原文
第五条　鼓励单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与商丘古城的保护工作，并支持开展与商丘古城保护相关的科学研究、技术创新和专业人才的培养。
-/

/- 列明的参与方式和支持事项。单位和个人通过捐赠、资助、提供技术服务或提出建议参与保护，相关科研、技术创新和专业人才培养受到支持。 -/
inductive HeritageParticipation where
  | donation | funding | technicalService | advice | other

def listedParticipationEncouraged (organization individual protection : Bool)
    (method : HeritageParticipation) : Bool :=
  (organization || individual) && protection &&
    match method with
    | .donation | .funding | .technicalService | .advice => true
    | .other => false

inductive HeritageSupport where
  | research | innovation | professionalTraining | other

def listedHeritageSupport (related : Bool) (activity : HeritageSupport) : Bool :=
  related && match activity with
    | .research | .innovation | .professionalTraining => true
    | .other => false

theorem heritageAdviceEncouraged : listedParticipationEncouraged false true true .advice = true := rfl

example : listedParticipationEncouraged true false true .funding = true := rfl
example : listedParticipationEncouraged false true false .advice = false := rfl
example : listedHeritageSupport true .professionalTraining = true := rfl
example : listedHeritageSupport false .research = false := rfl

/- 原文
第二十四条　商丘古城保护范围内现有不符合商丘古城保护详细规划的建筑物、构筑物和其他设施，由睢阳区人民政府逐步改造、迁移或者拆除。
-/

/- 现有不符合保护详细规划的设施。保护范围内现有的建筑物、构筑物和其他设施不符合保护详细规划，由睢阳区人民政府逐步改造、迁移或者拆除。 -/
inductive HeritageAdjustment where
  | alteration | relocation | removal
  deriving DecidableEq

def suiyangGradualAdjustments (inArea existing facility compliant : Bool) :
    List HeritageAdjustment :=
  if inArea && existing && facility && !compliant then
    [.alteration, .relocation, .removal]
  else []

theorem compliantFacilityOutsideAdjustment (inArea existing facility : Bool) :
    suiyangGradualAdjustments inArea existing facility true = [] := by
  simp [suiyangGradualAdjustments]

example : HeritageAdjustment.relocation ∈ suiyangGradualAdjustments true true true false := by decide
example : HeritageAdjustment.removal ∉ suiyangGradualAdjustments false true true false := by decide

/- 原文
第三十一条　归德府古城内除执行工作任务的救护、消防、公安、环卫等特种车辆外，严格控制其他机动车辆通行。
-/

/- 古城内机动车通行及特种车辆例外。归德府古城内严格控制机动车辆通行，执行工作任务的特种车辆除外。 -/
def strictlyControlVehiclePassage (inside motorVehicle specialVehicle onDuty : Bool) : Bool :=
  inside && motorVehicle && !(specialVehicle && onDuty)

theorem offDutySpecialVehicleControlled :
    strictlyControlVehiclePassage true true true false = true := rfl

example : strictlyControlVehiclePassage true true false true = true := rfl
example : strictlyControlVehiclePassage true true true true = false := rfl
example : strictlyControlVehiclePassage false true false false = false := rfl

end LocalLaw.«河南省».«商丘市».«商丘古城保护条例».Extra5
