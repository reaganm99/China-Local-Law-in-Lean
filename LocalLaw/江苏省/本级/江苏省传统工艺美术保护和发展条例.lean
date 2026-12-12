import Std

/- 《江苏省传统工艺美术保护和发展条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
-/

namespace LocalLaw.«江苏省».«本级».«江苏省传统工艺美术保护和发展条例»

/- 原文
第二条　本省行政区域内传统工艺美术保护、发展以及相关管理活动，适用本条例。传统工艺美术被列入非物质文化遗产代表性项目名录的，还应当适用非物质文化遗产保护相关法律、法规的规定。
本条例所称传统工艺美术，是指历史悠久、技艺精湛、世代相传，有完整的工艺流程，主要采用天然或者传统的原材料制作，具有鲜明的民族风格和地方特色，在国内外享有声誉的手工艺品种和技艺。
-/

/- 本省传统工艺美术保护、发展及相关管理活动的法律适用。以活动在本省且属于本条所列事项为适用前提，按是否列入非物质文化遗产代表性项目名录区分法律适用。 -/
inductive CraftProtection where
  | outsideScope
  | provincialRegulation
  | both
  deriving DecidableEq

def craftProtection (inProvince coveredActivity listed : Bool) : CraftProtection :=
  if inProvince && coveredActivity then
    if listed then .both else .provincialRegulation
  else .outsideScope

theorem listedCraftReceivesBothProtections (inProvince coveredActivity listed : Bool)
    (hProvince : inProvince = true) (hActivity : coveredActivity = true)
    (hListed : listed = true) :
    craftProtection inProvince coveredActivity listed = .both := by
  simp [craftProtection, hProvince, hActivity, hListed]

example : craftProtection true true true = .both := by decide
example : craftProtection true true false ≠ .both := by decide
example : craftProtection false true true = .outsideScope := by decide

/- 原文
第二十三条　省工艺美术大师、省工艺美术名人应当通过下列方式在传统工艺美术保护和发展中发挥引领带动作用：
（一）开展技艺传授、艺术创作、学术研究等活动；
（二）收集、整理、保存与传统工艺美术品种和技艺相关的实物、资料；
（三）参加传统工艺美术传承发展的社会公益性活动。
-/

/- 省工艺美术大师和省工艺美术名人的引领带动义务。按三项分别记录所列活动的履行情况，第一项可由所列例示及同类活动满足，第二项整体记录对相关实物和资料的收集、整理及保存。 -/
inductive CraftTitle where
  | provincialMaster
  | provincialNotable
  deriving DecidableEq

def fulfillsCraftLeadership (_title : CraftTitle)
    (professionalActivity preservesMaterials publicService : Bool) : Bool :=
  professionalActivity && preservesMaterials && publicService

theorem omittingPublicServiceLeavesLeadershipIncomplete (title : CraftTitle)
    (professionalActivity preservesMaterials : Bool) :
    fulfillsCraftLeadership title professionalActivity preservesMaterials false = false := by
  simp [fulfillsCraftLeadership]

example : fulfillsCraftLeadership .provincialMaster true true true = true := by decide
example : fulfillsCraftLeadership .provincialNotable true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省传统工艺美术保护和发展条例»
