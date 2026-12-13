import Std

/- 《海口市城镇园林绿化条例》
海口市人民代表大会常务委员会 · 索引公布日 2021-06-11，施行日 2021-06-11
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
-/

namespace LocalLaw.«海南省».«海口市».«海口市城镇园林绿化条例»

/- 原文
第五十二条　本条例所称城镇绿地的含义：
（一）公园绿地：指向公众开放，以游憩为主要功能，兼具生态、景观、文教和应急避险等功能，有一定游憩和服务设施的绿地。包括综合公园、社区公园、专类公园（动物园、植物园、历史名园、遗址公园、游乐公园和其他专类公园）、游园等；
（二）防护绿地：指用地独立，具有卫生、隔离、安全、生态防护功能，游人不宜进入的绿地。主要包括卫生隔离防护绿地、道路及铁路防护绿地、高压走廊防护绿地、公用设施防护绿地等；
（三）广场用地：指以游憩、纪念、集会和避险等功能为主的城市公共活动场地。绿化占地比例宜大于百分之三十五，小于百分之六十五；
（四）附属绿地：指附属于各类城市建设用地（除"绿地与广场用地"）的绿化用地。包括居住用地、公共管理与公共服务设施用地，商业服务业设施用地、工业用地、物流仓储用地、道路与交通设施用地、公用设施用地中的绿地；
（五）区域绿地：指位于城市建设用地之外，具有城乡生态环境及自然资源和文化资源保护、游憩健身、安全防护隔离、物种保护、园林苗木生产等功能的绿地。包括风景名胜区、森林公园、湿地公园、郊野公园、其他风景游憩绿地、生态保育绿地、区域设施防护绿地、生产绿地等。
-/

/- 城镇绿地分类和广场绿化比例。按开放与游憩、防护、公共广场活动、建设用地附属、建成范围外区域等特征核对五类；广场的适宜绿化比例采用严格界值。 -/
inductive UrbanGreenSpace where
  | park | protection | square | attached | regional
def categoryRequirements (category : UrbanGreenSpace) (openPublic primaryRecreation recreationalFacilities
    independent protectiveFunction unsuitableForVisitors publicActivityGround attachedToOtherUrbanConstruction
    outsideUrbanConstruction regionalFunction : Bool) : Bool :=
  match category with
  | .park => openPublic && primaryRecreation && recreationalFacilities
  | .protection => independent && protectiveFunction && unsuitableForVisitors
  | .square => publicActivityGround
  | .attached => attachedToOtherUrbanConstruction
  | .regional => outsideUrbanConstruction && regionalFunction
def recommendedSquareGreenRatio (greenArea totalArea : Nat) : Bool :=
  decide (35 * totalArea < 100 * greenArea ∧ 100 * greenArea < 65 * totalArea)
theorem recommendedSquareGreenRatioIff (greenArea totalArea : Nat) :
    recommendedSquareGreenRatio greenArea totalArea = true ↔
    35 * totalArea < 100 * greenArea ∧ 100 * greenArea < 65 * totalArea := by
  simp [recommendedSquareGreenRatio]
example : recommendedSquareGreenRatio 50 100 = true := by decide
example : recommendedSquareGreenRatio 35 100 = false := by decide
example : recommendedSquareGreenRatio 65 100 = false := by decide
example : categoryRequirements .regional false false false false false false false false true true = true := by decide

end LocalLaw.«海南省».«海口市».«海口市城镇园林绿化条例»
