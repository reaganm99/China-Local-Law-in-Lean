import Std

/- 《长治市辛安泉饮用水水源地保护条例》
长治市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2024-12-05
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
-/

namespace LocalLaw.«山西省».«长治市».«长治市辛安泉饮用水水源地保护条例»

/- 原文
第十七条　辛安泉饮用水水源地一级保护区内已建成的与供水设施、防洪设施和保护水源无关的建设项目，二级保护区内已建成的炼焦、化工、炼油、冶炼、电镀、皮革、造纸、制浆、印染、染料、放射性以及其他排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
-/

/- 已建成项目的拆除或关闭。一级保护区考察项目是否与供水设施、防洪设施或保护水源相关，二级保护区考察项目是否属于列举类别或其他排污项目 -/
inductive ProtectionZone
  | primary
  | secondary

def requiresRemovalOrClosure (zone : ProtectionZone)
    (built waterSupply floodControl waterProtection listedIndustry polluting : Bool) : Bool :=
  built && match zone with
    | .primary => !(waterSupply || floodControl || waterProtection)
    | .secondary => listedIndustry || polluting

theorem listedSecondaryProjectTriggersOrder
    (waterSupply floodControl waterProtection : Bool) :
    requiresRemovalOrClosure .secondary true waterSupply floodControl waterProtection true false = true := by
  rfl

example : requiresRemovalOrClosure .primary true false false false false false = true := by decide
example : requiresRemovalOrClosure .primary true false true false true true = false := by decide
example : requiresRemovalOrClosure .secondary false false false false true true = false := by decide

/- 原文
第二十二条　市人民政府水行政主管部门严格控制辛安泉岩溶地下水开采，实行区域限制许可制度，制定各县（区）岩溶水开采控制指标。对岩溶水取水量已达到或者超过控制指标的县（区），暂停新增岩溶水取水许可；对岩溶水取水量接近控制指标的县（区），限制新增岩溶水取水许可。
-/

/- 新增岩溶水取水许可。达到或超过控制指标的县区暂停新增许可，低于指标但接近时限制新增许可，接近状态作为外部事实输入 -/
inductive NewPermitMeasure
  | suspend
  | restrict
  | noQuotaMeasure
  deriving DecidableEq

def newPermitMeasure (withdrawal quota : Nat) (nearQuota : Bool) : NewPermitMeasure :=
  if quota ≤ withdrawal then .suspend
  else if nearQuota then .restrict
  else .noQuotaMeasure

theorem quotaEqualitySuspendsNewPermits (quota : Nat) (nearQuota : Bool) :
    newPermitMeasure quota quota nearQuota = .suspend := by
  simp [newPermitMeasure]

example : newPermitMeasure 99 100 true = .restrict := by decide
example : newPermitMeasure 101 100 false = .suspend := by decide
example : newPermitMeasure 80 100 false = .noQuotaMeasure := by decide

end LocalLaw.«山西省».«长治市».«长治市辛安泉饮用水水源地保护条例»


/- 《长治市辛安泉饮用水水源地保护条例》
长治市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2024-12-05
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
-/

namespace LocalLaw.«山西省».«长治市».«长治市辛安泉饮用水水源地保护条例».Extra18

/- 原文
第十八条　生态环境主管部门定期对辛安泉饮用水水源保护区、水源补给区以及供水单位周边区域的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，并采取相应的风险防范措施。
-/

/- 生态环境主管部门对水源相关区域的职责。定期调查评估三类区域的环境状况和污染风险，筛查风险因素并采取相应防范措施 -/
inductive WaterSourceArea where
  | protectionZone | rechargeZone | waterSupplierSurroundings | other
  deriving DecidableEq

def art18DistinguishedArea (area : WaterSourceArea) : Bool :=
  area != .other

def art18DutySatisfied (area : WaterSourceArea)
    (periodicConditionAssessment periodicRiskAssessment screenedRiskFactors
      tookCorrespondingPrecautions : Bool) : Bool :=
  !art18DistinguishedArea area ||
    (periodicConditionAssessment && periodicRiskAssessment && screenedRiskFactors &&
      tookCorrespondingPrecautions)

theorem waterSupplierSurroundingsNeedScreening :
    art18DutySatisfied .waterSupplierSurroundings true true false true = false := rfl

example : art18DutySatisfied .protectionZone true true true true = true := rfl
example : art18DutySatisfied .rechargeZone true true true false = false := rfl

end LocalLaw.«山西省».«长治市».«长治市辛安泉饮用水水源地保护条例».Extra18
