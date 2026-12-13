import Std

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2026-04-17，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
-/

namespace LocalLaw.«山西省».«运城市».«运城市蒲津渡与蒲州故城遗址保护条例»

/- 原文
第四条　遗址按照依法划定和公布的区域确定保护范围和建设控制地带。遗址的保护范围为：东至蒲州故城东城墙遗迹外缘向东100米；南至蒲州故城南城墙遗迹外缘向南100米；西至除蒲津渡遗址划至蒲津渡围墙外，其余部分至蒲州故城西城墙遗迹外缘向西100米；北至蒲州故城北城墙遗迹外缘向北100米。遗址的建设控制地带为：东至蒲州故城遗址保护范围线向东延伸300米；南至蒲州故城遗址保护范围线向南延伸300米；西至除蒲津渡围墙向西550米至乡镇道路外，其余部分至蒲州故城遗址保护范围线向西延伸300米；北至蒲州故城遗址保护范围线向北延伸300米。
-/

/- 建设控制地带边界数值。一般边由保护范围线延伸三百米，蒲津渡西段由围墙向西五百五十米至乡镇道路 -/
inductive ControlBoundary where
  | east | south | ordinaryWest | pujinWest | north

def controlExtensionMeters : ControlBoundary → Nat
  | .pujinWest => 550
  | _ => 300

theorem westControlExtensionDifference :
    controlExtensionMeters .pujinWest = controlExtensionMeters .ordinaryWest + 250 := by
  decide

example : controlExtensionMeters .east = 300 := by decide
example : controlExtensionMeters .pujinWest ≠ 300 := by decide

/- 原文
第二十一条　对于遗址保护范围内已有的与遗址自然环境、历史风貌不相协调或者危害遗址安全的建筑物、构筑物，永济市人民政府应当逐步予以改造或者依法拆迁。对建筑物、构筑物所有人造成损失的，依法给予公平、合理的补偿。
-/

/- 改造或拆迁及所有人补偿。保护范围内已有建筑物或构筑物在不协调或危害安全时纳入改造或拆迁；造成所有人损失时依法补偿 -/
def needsStructureRemediation (insideProtectionArea existingStructure incompatible threatensSafety : Bool) : Bool :=
  insideProtectionArea && existingStructure && (incompatible || threatensSafety)

def needsOwnerCompensation (insideProtectionArea existingStructure incompatible threatensSafety ownerLoss : Bool) : Bool :=
  needsStructureRemediation insideProtectionArea existingStructure incompatible threatensSafety && ownerLoss

theorem noOwnerLossNoArticleCompensation (inside existingStructure incompatible threatensSafety : Bool) :
    needsOwnerCompensation inside existingStructure incompatible threatensSafety false = false := by
  unfold needsOwnerCompensation
  exact Bool.and_false _

example : needsOwnerCompensation true true false true true = true := by decide
example : needsOwnerCompensation false true true true true = false := by decide

end LocalLaw.«山西省».«运城市».«运城市蒲津渡与蒲州故城遗址保护条例»


/- 《运城市蒲津渡与蒲州故城遗址保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2026-04-17，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
-/

namespace LocalLaw.«山西省».«运城市».«运城市蒲津渡与蒲州故城遗址保护条例».Extra3

/- 原文
第三条　遗址的保护对象为：蒲津渡遗址、蒲州故城遗址、蒲州故城护城河遗址、黄河故道遗址及环境等组成的整体。其中，蒲津渡遗址包括埋藏于地下的河堤、石坝和抬升于地面的文物遗存；蒲州故城遗址包括西城和东城，西城包括地上地下的古城墙遗址、瓮城遗址、鼓楼遗址以及埋藏于地下的城内古街道体系和古建筑建筑遗址，东城包括地上地下的古城墙遗址、东城东北角角楼遗址以及埋藏于地下的城内古街道体系和古建筑建筑遗址等。
-/

/- 遗址保护对象。遗址及其环境作为整体，渡口和故城含所列遗存。 -/
inductive SitePart where
  | ferryEmbankment | ferryStoneDam | ferryRaisedRelics
  | westWalls | westBarbican | westDrumTower | westStreets | westBuildings
  | eastWalls | eastNortheastTower | eastStreets | eastBuildings
  | moat | formerYellowRiverChannel | setting | unrelated
def siteComplex : SitePart → Bool
  | .unrelated => false
  | _ => true
theorem stoneDamAndEastTowerProtected :
    siteComplex .ferryStoneDam && siteComplex .eastNortheastTower = true := rfl
example : siteComplex .moat && siteComplex .setting = true := rfl
example : siteComplex .unrelated = false := rfl

end LocalLaw.«山西省».«运城市».«运城市蒲津渡与蒲州故城遗址保护条例».Extra3
