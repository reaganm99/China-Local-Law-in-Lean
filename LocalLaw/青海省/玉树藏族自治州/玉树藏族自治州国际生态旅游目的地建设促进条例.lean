import Std

/- 《玉树藏族自治州国际生态旅游目的地建设促进条例》
玉树藏族自治州人民代表大会常务委员会 · 索引公布日 2022-12-30，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州国际生态旅游目的地建设促进条例»

/- 原文
第十四条　县（市）人民政府有关部门应当在城镇道路、公路上设置标准化的旅游交通标识牌、景区（点）指示牌和未开发、未开放区域警示牌。
景区（点）管理机构应当在景区（点）设置标准化的标识牌、说明牌、安全警示牌和国际标准的旅游公共信息图形符号，并在显著位置公示服务项目、收费标准和旅游咨询、救助、投诉电话及微信公众号等。
标识标牌应当同时使用藏文、中文和英文。有国际通用标识的，优先使用国际通用标识。
-/

/- 第三款。标识标牌同时使用藏文、中文和英文；有国际通用标识时优先使用。 -/
def signageMeetsRequirements (tibetan chinese english internationalAvailable internationalPreferred : Bool) : Bool :=
  tibetan && chinese && english && (!internationalAvailable || internationalPreferred)

theorem internationalSymbolDoesNotReplaceLanguages (tibetan chinese english : Bool)
    (compliant : signageMeetsRequirements tibetan chinese english true true = true) :
    tibetan = true ∧ chinese = true ∧ english = true := by
  cases tibetan <;> cases chinese <;> cases english <;>
    simp_all [signageMeetsRequirements]

example : signageMeetsRequirements true true true false false = true := by decide
example : signageMeetsRequirements true true true true false = false := by decide

/- 原文
第十九条　州、县（市）人民政府应当按照国际生态旅游标准和国家生态空间管控要求，依据资源禀赋、地理环境、市场潜力和生态旅游景区开发与经营管理规范，依法建设国际生态旅游重点景区（点）。
国际生态旅游重点景区（点）应当将接待游客的数量控制在景区主管部门核定的最大承载量以内。
-/

/- 第二款。国际生态旅游重点景区（点）的接待人数不得超过景区主管部门核定的最大承载量。 -/
def visitorCountWithinCapacity (visitors approvedCapacity : Nat) : Prop :=
  visitors ≤ approvedCapacity

theorem approvalCapacityBoundary (capacity : Nat) :
    visitorCountWithinCapacity capacity capacity ∧
      ¬ visitorCountWithinCapacity (capacity + 1) capacity := by
  constructor
  · exact Nat.le_refl capacity
  · exact Nat.not_succ_le_self capacity

example : visitorCountWithinCapacity 800 800 := by unfold visitorCountWithinCapacity; decide
example : ¬ visitorCountWithinCapacity 801 800 := by unfold visitorCountWithinCapacity; decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州国际生态旅游目的地建设促进条例»
