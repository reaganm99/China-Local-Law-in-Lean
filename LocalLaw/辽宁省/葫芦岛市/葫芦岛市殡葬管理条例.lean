import Std

/- 《葫芦岛市殡葬管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2017-12-19，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市殡葬管理条例»

/- 原文
第十一条　禁止在下列地区建造坟墓：
（一）耕地、林地；
（二）城市公园、风景名胜区和文物保护区；
（三）水库及河流堤坝附近和水源保护区；
（四）铁路、公路主干线两侧；
前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，民政部门应当公告限期迁移或者深埋，不得留坟头墓碑。
-/

/- 第二款所列现有坟墓。禁建区域内的既有坟墓适用公告限期迁移或者深埋规则，受国家保护的特定墓地除外 -/
def requiresGraveNotice (listedArea existing protectedSite : Bool) : Bool :=
  listedArea && existing && !protectedSite

theorem protectedGraveExempt (listedArea existing : Bool) :
    requiresGraveNotice listedArea existing true = false := by
  simp [requiresGraveNotice]

example : requiresGraveNotice true true false = true := by decide
example : requiresGraveNotice true true true = false := by decide

/- 原文
第十八条　死者的继承人为其丧事承办人。没有继承人的，其遗赠抚养人、供养机构、生前所在单位或者临终居住地的村（居）民委员会是其丧事承办人。
按照前款规定无法确定丧事承办人的，遗体由民政部门按照有关规定处理。
-/

/- 丧事承办人的确定。先看是否有继承人，其次看是否可按第一款认定其他承办人，均无法确定时由民政部门处理 -/
inductive FuneralHandler where
  | heir | otherEligible | civilAffairs
  deriving DecidableEq

def funeralHandler (hasHeir hasOtherEligible : Bool) : FuneralHandler :=
  if hasHeir then .heir else if hasOtherEligible then .otherEligible else .civilAffairs

theorem heirTakesPrecedence (hasOtherEligible : Bool) :
    funeralHandler true hasOtherEligible = .heir := by
  rfl

example : funeralHandler false true = .otherEligible := by decide
example : funeralHandler false false ≠ .otherEligible := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市殡葬管理条例»
