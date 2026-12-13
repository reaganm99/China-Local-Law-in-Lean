import Std

/- 《武威市大气污染防治条例》
武威市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市大气污染防治条例»

/- 原文
第三条　大气污染防治坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，建立政府主导、企业主体、公众参与、全民共治的防治机制。
-/

/- 防治机制。机制由政府主导，落实企业主体责任，吸收公众参与并实行全民共治。 -/
def art3Requirements (governmentLed enterpriseResponsibility publicParticipation sharedGovernance : Bool) : Bool :=
  governmentLed && enterpriseResponsibility && publicParticipation && sharedGovernance

theorem mechanismNeedsGovernmentLeadership (enterpriseResponsibility publicParticipation sharedGovernance : Bool) :
    art3Requirements false enterpriseResponsibility publicParticipation sharedGovernance = false := by
  simp [art3Requirements]

example : art3Requirements true true true true = true := by decide
example : art3Requirements false true true true = false := by decide

/- 原文
第二十九条　下列产生含挥发性有机物废气的活动，应当在密闭空间或者设备中进行，并按照规定安装、使用大气污染防治设施；无法密闭的，应当采取措施减少废气排放：
（一）煤炭加工与转化、石油化工生产；
（二）燃油、溶剂的储存、运输和销售；
（三）涂料、油墨、胶粘剂、农药等以挥发性有机物为原材料的生产；
（四）涂装、印刷、粘合和工业清洗；
（五）其他产生含挥发性有机物废气的活动。
-/

/- 挥发性有机物废气控制。对产生所列废气的活动，可密闭时应密闭并按规定安装、使用防治设施，无法密闭时应减少废气排放。 -/
def vocControlsMet (canEnclose enclosed installed used reduced : Bool) : Bool :=
  if canEnclose then enclosed && installed && used else reduced

theorem impossibleEnclosureRequiresEmissionReduction (enclosed installed used : Bool) :
    vocControlsMet false enclosed installed used false = false := by rfl

example : vocControlsMet true true true true false = true := by decide
example : vocControlsMet true true true false true = false := by decide
example : vocControlsMet false false false false true = true := by decide

/- 原文
第四十一条　城市道路园林绿化作业应当符合下列要求：
（一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，进行覆盖、洒水降尘；
（二）栽植行道树，所挖树穴在二十四小时内不能栽植的，种植土和树穴采取覆盖、洒水等抑尘措施；
（三）道路中心隔离带、分车带及路边绿化时，回填土边缘低于道牙三至五厘米；
（四）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。
-/

/- 道路园林绿化回填土高度。道路中心隔离带、分车带及路边绿化时，回填土边缘须低于道牙三至五厘米。 -/
def backfillDepthAllowed (centimeters : Int) : Bool :=
  decide (3 ≤ centimeters ∧ centimeters ≤ 5)

theorem backfillIncludesBothEndpoints :
    backfillDepthAllowed 3 = true ∧ backfillDepthAllowed 5 = true := by decide

example : backfillDepthAllowed 4 = true := by decide
example : backfillDepthAllowed 2 = false := by decide
example : backfillDepthAllowed 6 = false := by decide

/- 原文
第四十六条　禁止在人口集中或者活动频繁的区域对树木、花草喷洒剧毒、高毒农药。
园林绿化部门以及其他行政机关、企业事业单位、物业小区等在防治树木、花草病虫害时应当合理安排施药时间，并在一定范围内进行公示。
-/

/- 防治病虫害的公示程序。开展条文所列树木、花草病虫害防治时，应合理安排施药时间，并在一定范围内公示。 -/
def art46Requirements (reasonablyScheduled publicizedWithinScope : Bool) : Bool :=
  reasonablyScheduled && publicizedWithinScope

theorem disclosureAloneDoesNotSatisfyScheduling (publicizedWithinScope : Bool) :
    art46Requirements false publicizedWithinScope = false := by
  simp [art46Requirements]

example : art46Requirements true true = true := by decide
example : art46Requirements false true = false := by decide

/- 原文
第五十一条　科学教育、医疗保健、餐饮住宿、娱乐购物、文化体育、交通运输等公共场所建筑物以及办公楼、居民住宅的室内外装修应当选用符合国家有关规范和标准的建筑和装饰材料，鼓励选用绿色环保材料，预防和控制环境污染。
-/

/- 装修材料标准。适用场所的室内外装修应选用符合国家有关规范和标准的建筑及装饰材料。 -/
def art51ObligationMet (coveredRenovation materialsMeetNationalStandards : Bool) : Bool :=
  !coveredRenovation || materialsMeetNationalStandards

theorem coveredRenovationRequiresStandardMaterials :
    art51ObligationMet true false = false := by decide

example : art51ObligationMet true true = true := by decide
example : art51ObligationMet false false = true := by decide

/- 原文
第五十六条　城市人民政府应当加强对生产、运输、经营和燃放烟花爆竹的管理，确定并公布限制或者禁止燃放烟花爆竹的时段、区域和种类。
禁止生产、销售和燃放不符合质量标准的烟花爆竹。任何单位和个人不得在城市人民政府禁止的时段和区域内燃放烟花爆竹。
-/

/- 政府确定并公布管理范围。政府应确定并公布涉及限制或者禁止燃放的时段、区域和种类。 -/
def art56Requirements (periodsPublished areasPublished typesPublished : Bool) : Bool :=
  periodsPublished && areasPublished && typesPublished

theorem publicationNeedsTimePeriods (areasPublished typesPublished : Bool) :
    art56Requirements false areasPublished typesPublished = false := by
  simp [art56Requirements]

example : art56Requirements true true true = true := by decide
example : art56Requirements false true true = false := by decide

end LocalLaw.«甘肃省».«武威市».«武威市大气污染防治条例»
