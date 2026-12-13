import Std

/- 《吕梁市河道管理条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2020-08-04，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市河道管理条例»

/- 原文
第二十一条　在河道管理范围内，禁止从事下列活动：
（一）建设或者弃置妨碍行洪的建筑物、构筑物；
（二）设置拦河渔具；
（三）倾倒、堆放、掩埋矿渣、石渣、煤灰、垃圾；
（四）清洗装贮过油类或者有毒污染物的车辆、容器；
（五）超标排放污水；
（六）影响河势稳定、危害河岸堤防安全、妨碍河道行洪的其他活动。
在行洪河道内，禁止种植阻碍行洪的高秆作物、林木（堤防防护林、河道防浪林除外）。
在河道水面，禁止布设妨碍行洪、影响水环境的光能风能发电、餐饮娱乐、旅游等设施。
-/

/- 第二款林木种植。行洪河道内禁止种植阻碍行洪的林木，堤防防护林和河道防浪林除外 -/
def treePlantingProhibited
    (inFloodChannel obstructsFlood leveeForest waveForest : Bool) : Bool :=
  inFloodChannel && obstructsFlood && !leveeForest && !waveForest

theorem ordinaryTreesProhibitedInFloodChannel (inside obstructs levee wave : Bool) :
    treePlantingProhibited inside obstructs levee wave = true ↔
      inside = true ∧ obstructs = true ∧ levee = false ∧ wave = false := by
  cases inside <;> cases obstructs <;> cases levee <;> cases wave <;> decide

example : treePlantingProhibited true true false false = true := rfl
example : treePlantingProhibited true true true false = false := rfl
example : treePlantingProhibited true true false true = false := rfl

/- 原文
第二十三条　在堤防和护堤地，禁止建房、安装设施（河道和水工程管理设施除外）、放牧、开渠、打井、耕种、挖窖、葬坟、晒粮、存放物料（防汛物料除外）、开采地下资源、考古发掘以及开展集市贸易活动。
在堤防保护范围内，禁止从事危害堤防安全的活动。
-/

/- 第一款物料存放。在堤防或者护堤地禁止存放物料，防汛物料除外 -/
def materialStorageProhibited (onLevee onProtectedLand forFloodControl : Bool) : Bool :=
  (onLevee || onProtectedLand) && !forFloodControl

theorem storageExceptionsApplyAtBothSites (levee protectedLand floodControl : Bool) :
    materialStorageProhibited levee protectedLand floodControl = true ↔
      (levee = true ∨ protectedLand = true) ∧ floodControl = false := by
  cases levee <;> cases protectedLand <;> cases floodControl <;> decide

example : materialStorageProhibited false true false = true := rfl
example : materialStorageProhibited true false true = false := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市河道管理条例»


/- 《吕梁市河道管理条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2020-08-04，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市河道管理条例».Extra12

/- 原文
第十二条　对河道管理范围内阻水障碍物，按照“谁设障、谁清除”的原则，由设障者承担清除责任。
-/

/- 河道管理范围内阻水障碍物。阻水障碍物由设障者负责清除。 -/
def article12ResponsibleParty (placer : Nat) (withinManagedArea obstructsFlow : Bool) :
    Option Nat :=
  if withinManagedArea && obstructsFlow then some placer else none

theorem obstructionRemovalAssignedToPlacer (placer : Nat) :
    article12ResponsibleParty placer true true = some placer := rfl

example : article12ResponsibleParty 10 true true = some 10 := rfl
example : article12ResponsibleParty 10 false true = none := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市河道管理条例».Extra12
