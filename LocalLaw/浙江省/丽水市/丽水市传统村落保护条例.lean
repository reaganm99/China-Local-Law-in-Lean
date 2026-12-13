import Std

/- 《丽水市传统村落保护条例》
丽水市人民代表大会常务委员会 · 索引公布日 2019-08-19，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市传统村落保护条例»

/- 原文
第二十三条　传统建筑的修缮由传统建筑工匠或者具有相应资质的单位施工，鼓励采用传统建造技术和既有传统建筑材料。
在保证结构安全和保持传统风貌、建筑形式不变的前提下，可以改善传统建筑通风采光、节能保温、给排水、环境卫生等生活设施。
-/

/- 第二款生活设施改善。由结构安全、传统风貌和建筑形式三项条件共同判定本款许可 -/
def facilityUpgradeAllowed (safeStructure preservedStyle unchangedForm : Bool) : Bool :=
  safeStructure && preservedStyle && unchangedForm

theorem facilityUpgradeRequiresUnchangedForm (safeStructure preservedStyle : Bool) :
    facilityUpgradeAllowed safeStructure preservedStyle false = false := by
  simp [facilityUpgradeAllowed]

example : facilityUpgradeAllowed true true true = true := by decide
example : facilityUpgradeAllowed true true false = false := by decide

/- 原文
第三十九条　传统村落被依法认定为历史文化名村的，适用历史文化名村相关法律、法规的规定。
在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，应当遵守文物保护、非物质文化遗产保护相关法律、法规的规定。
在传统村落以外纳入传统建筑名录的传统建筑的保护和利用，按照本条例传统建筑的有关规定执行。
本市行政区域内浙江省历史文化村落保护利用重点村的保护和利用，参照本条例执行。
-/

/- 第三款村落以外的建筑。在传统村落以外且列入传统建筑名录的传统建筑，在保护或利用中适用本条例有关规定 -/
inductive BuildingActivity where
  | protection
  | use

def listedOutsideCovered (traditionalBuilding outsideVillage listed : Bool)
    (_activity : BuildingActivity) : Bool :=
  traditionalBuilding && outsideVillage && listed

theorem listedOutsideCoveredForBothUses :
    listedOutsideCovered true true true .protection = true ∧
    listedOutsideCovered true true true .use = true := by
  decide

example : listedOutsideCovered true true true .use = true := by decide
example : listedOutsideCovered true true false .protection = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市传统村落保护条例»


/- 《丽水市传统村落保护条例》
丽水市人民代表大会常务委员会 · 索引公布日 2019-08-19，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市传统村落保护条例».Extra38

/- 原文
第三十八条　本条例所称历史环境要素，是指反映村落传统风貌、构成村落特征的要素，包括塔桥亭阁、井泉塘渠、壕沟寨墙、堤垣涵洞、古道驿站、码头驳岸、碑幢刻石、庭院园林、古树名木、传统产业遗存和历史上建造的用于生产、消防、防盗、防御的特殊设施等。
-/

/- 历史环境要素定义。以是否反映村落传统风貌并构成村落特征建模，保留列举的开放性。 -/
def historicalEnvironmentElement (traditionalStyle villageCharacter : Bool) : Bool :=
  traditionalStyle && villageCharacter

theorem traditionalFeaturesTogether : historicalEnvironmentElement true true = true := by decide

example : historicalEnvironmentElement true true = true := by decide
example : historicalEnvironmentElement true false = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市传统村落保护条例».Extra38
