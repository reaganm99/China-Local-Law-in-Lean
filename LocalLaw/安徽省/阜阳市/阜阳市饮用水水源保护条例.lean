import Std

/- 《阜阳市饮用水水源保护条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市饮用水水源保护条例»

/- 原文
第十九条　在地下水饮用水水源保护区内，从事生产经营、开发建设和其他活动，应当采取防护措施，维持地下水合理水位，防止地下水体污染，并遵守下列规定：
（一）人工回灌补给地下水，不得恶化地下水水质；
（二）农田灌溉水的水质，应当符合国家标准；
（三）兴建地下工程设施或者进行地下勘探、采矿等活动，应当采取防止地下水污染的措施；
（四）对地下水饮用水水源保护区内停止使用的取水口，有关单位应当及时封闭；
（五）禁止利用高压水井、渗井、渗坑、矿井、矿坑、裂隙等排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
（六）禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物；
（七）禁止修建、铺设输送污水的渠道、管道或者输油管道通过一级保护区；
（八）法律、法规和国家其他有关规定。
-/

/- 地下水饮用水水源保护区内活动的一般义务及第一至四、七、八项。在保护区内开展活动须采取防护措施、维持合理水位、防止地下水污染。回灌、灌溉、地下工程等活动以及停用取水口分别触发对应义务。新建污水输送设施或输油管道不得穿越一级保护区，并须符合其他适用规定。 -/
structure GroundwaterProtectionFacts where
  inProtectionZone : Bool
  hasProtectiveMeasures : Bool
  maintainsReasonableWaterLevel : Bool
  preventsPollution : Bool
  rechargeWorsensQuality : Bool
  irrigationWaterViolatesNationalStandard : Bool
  undergroundWorkLacksPollutionPrecautions : Bool
  retiredIntakeNotTimelyClosed : Bool
  prohibitedNewConveyanceCrossesPrimaryZone : Bool
  satisfiesOtherApplicableRules : Bool

def groundwaterProtectionRequirements (facts : GroundwaterProtectionFacts) : Bool :=
  !facts.inProtectionZone ||
    (facts.hasProtectiveMeasures && facts.maintainsReasonableWaterLevel &&
     facts.preventsPollution && !facts.rechargeWorsensQuality &&
     !facts.irrigationWaterViolatesNationalStandard &&
     !facts.undergroundWorkLacksPollutionPrecautions &&
     !facts.retiredIntakeNotTimelyClosed &&
     !facts.prohibitedNewConveyanceCrossesPrimaryZone && facts.satisfiesOtherApplicableRules)

theorem unclosedIntakeFailsRequirements (facts : GroundwaterProtectionFacts)
    (inZone : facts.inProtectionZone = true)
    (notClosed : facts.retiredIntakeNotTimelyClosed = true) :
    groundwaterProtectionRequirements facts = false := by
  simp [groundwaterProtectionRequirements, inZone, notClosed]

example : groundwaterProtectionRequirements
    ⟨true, true, true, true, false, false, false, false, false, true⟩ = true := by decide
example : groundwaterProtectionRequirements
    ⟨true, true, true, true, false, false, false, false, true, true⟩ = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市饮用水水源保护条例»
