import Std

/- 《石家庄市公园管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2024-11-30，施行日 2024-12-31
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市公园管理条例»

/- 原文
第三十四条　公园内举办展览、宣传、咨询、演出等公益性活动的，应当符合有关管理规定，在指定范围和时间内进行，不得破坏公园设施和景观，并负责现场的安全保障。
除依法开展的配套服务经营活动外，严格控制在公园内举办商业性活动。
-/

/- 第一款公益性活动举办的指定范围和时间。将指定范围和指定时间作为须同时满足的两个条件。 -/
def withinActivityLimits (withinArea withinHours : Bool) : Bool :=
  withinArea && withinHours

theorem activityFailsIfEitherLimitMissed (withinArea withinHours : Bool)
    (outside : withinArea = false ∨ withinHours = false) :
    withinActivityLimits withinArea withinHours = false := by
  rcases outside with h | h
  · simp [withinActivityLimits, h]
  · simp [withinActivityLimits, h]

example : withinActivityLimits true true = true := by decide
example : withinActivityLimits true false = false := by decide

/- 原文
第四十五条　本条例中下列用语的含义是：
综合公园是指内容丰富，适合开展各类户外活动，具有完善的游憩和配套管理服务设施的场所，面积一般大于十万平方米。
社区公园是指用地独立，具有基本的游憩和服务设施，主要为一定社区范围内居民就近开展日常休闲活动服务的场所，面积一般在一万平方米以上十万平方米以下。
专类公园是指具有特定内容或者形式，有相应的游憩和服务设施的场所，如动物园、植物园、历史名园、遗址公园、游乐公园、其他专类公园等。
游园是指除以上公园绿地外，用地独立，规模较小或者形状多样，方便居民就近进入，具有一定游憩功能的场所，带状游园的宽度宜大于十二米，绿化占地比例应大于或者等于百分之六十五。
口袋公园是指面向公众开放、规模较小、形式多样、具有一定游憩功能的公园绿化活动场地，面积一般在四百至一万平方米之间，具有选址灵活、简洁实用、环境友好等特点。
广场是指以游憩、纪念、集会和避险等功能为主的城市公共活动场地，绿化占地比例宜大于或者等于百分之三十五。
风景游憩绿地是指位于城市建设用地之外，自然环境良好，向公众开放，以休闲游憩、旅游观光、娱乐健身、科学考察等为主要功能，具备游憩和服务设施的绿地，如森林公园、湿地公园、郊野公园等。
-/

/- 带状游园宽度建议与游园绿化比例。宽度宜大于十二米，按厘米表示。绿化占地比例应达到百分之六十五，以同一面积单位交叉相乘，并限定总占地为正。 -/
def followsLinearGardenWidth (widthCm : Nat) : Prop :=
  1200 < widthCm

def meetsGardenGreenShare (total green : Nat) : Prop :=
  0 < total ∧ 65 * total ≤ 100 * green

theorem widthAndGreenBoundary (blocks : Nat) (positive : 0 < blocks) :
    ¬ followsLinearGardenWidth 1200 ∧ meetsGardenGreenShare (100 * blocks) (65 * blocks) := by
  unfold followsLinearGardenWidth meetsGardenGreenShare
  omega

example : followsLinearGardenWidth 1201 ∧ meetsGardenGreenShare 100 65 := by
  unfold followsLinearGardenWidth meetsGardenGreenShare
  decide
example : ¬ meetsGardenGreenShare 100 64 := by unfold meetsGardenGreenShare; decide

end LocalLaw.«河北省».«石家庄市».«石家庄市公园管理条例»
