import Std

/- 《开封古城保护条例》
开封市人民代表大会常务委员会 · 索引公布日 2025-12-26，施行日 2025-12-26
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
-/

namespace LocalLaw.«河南省».«开封市».«开封古城保护条例»

/- 原文
第十三条　严格保护开封城墙、北宋东京城城墙遗址、明护城大堤、御街中山路城市中轴线、河湖水系组成的开封古城整体格局。
-/

/- 开封古城整体格局。以列明的五类组成部分均受到保护作为整体格局保护的核查条件。 -/
def protectsCityLayout (wall songWallSite mingEmbankment centralAxis waterways : Bool) : Bool :=
  wall && songWallSite && mingEmbankment && centralAxis && waterways

theorem unprotectedEmbankmentFails (wall songWallSite centralAxis waterways : Bool) :
    protectsCityLayout wall songWallSite false centralAxis waterways = false := by
  simp [protectsCityLayout]

example : protectsCityLayout true true true true true = true := by decide
example : protectsCityLayout true false true true true = false := by decide

/- 原文
第十八条　严格保护御街中山路城市中轴线的历史文化价值，重点发掘、保护、展示州桥、朱雀门和大南门瓮城等遗址，体现中轴线的历史风貌。
-/

/- 御街中山路城市中轴线和列明的重点遗址。核查中轴线历史文化价值保护、三个具名遗址的重点发掘保护展示，以及中轴线历史风貌的体现。 -/
structure PrioritySiteWork where
  excavated : Bool
  conserved : Bool
  displayed : Bool

def prioritySiteRequirements (site : PrioritySiteWork) : Bool :=
  site.excavated && site.conserved && site.displayed

def meetsAxisRequirements (historicalValueProtected historicalCharacterReflected : Bool)
    (zhouBridge zhuqueGate southGateBarbican : PrioritySiteWork) : Bool :=
  historicalValueProtected && historicalCharacterReflected &&
    prioritySiteRequirements zhouBridge && prioritySiteRequirements zhuqueGate &&
    prioritySiteRequirements southGateBarbican

theorem excavationAndProtectionWithoutDisplayFail :
    prioritySiteRequirements ⟨true, true, false⟩ = false := by decide

example : meetsAxisRequirements true true ⟨true, true, true⟩
    ⟨true, true, true⟩ ⟨true, true, true⟩ = true := by decide
example : meetsAxisRequirements true true ⟨true, true, true⟩
    ⟨true, true, true⟩ ⟨true, true, false⟩ = false := by decide

/- 原文
第二十一条　保护传统街巷的历史环境要素、传统格局和街巷的走向。保持现存传统街巷的界面、空间尺度、传统风貌和环境特色。
-/

/- 传统街巷与现存传统街巷。保护条件覆盖历史环境要素、传统格局和走向。对现存传统街巷另核查界面、空间尺度、传统风貌和环境特色。 -/
def meetsLaneRequirements (existing historicSetting layout direction frontage
    spatialScale traditionalCharacter environmentalFeatures : Bool) : Bool :=
  historicSetting && layout && direction &&
    (!existing || (frontage && spatialScale && traditionalCharacter && environmentalFeatures))

theorem existingLaneWithoutScaleFails
    (historicSetting layout direction frontage traditionalCharacter environmentalFeatures : Bool) :
    meetsLaneRequirements true historicSetting layout direction frontage false
      traditionalCharacter environmentalFeatures = false := by
  simp [meetsLaneRequirements]

example : meetsLaneRequirements true true true true true true true true = true := by decide
example : meetsLaneRequirements true true true true true true false true = false := by decide

end LocalLaw.«河南省».«开封市».«开封古城保护条例»
