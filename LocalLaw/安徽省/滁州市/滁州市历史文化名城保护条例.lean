import Std

/- 《滁州市历史文化名城保护条例》
滁州市人民代表大会常务委员会 · 索引公布日 2023-10-07，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市历史文化名城保护条例»

/- 原文
第十四条　在历史文化街区、历史文化名镇、历史文化名村保护范围内进行建设活动，应当符合保护规划要求，不得损害历史文化遗产的真实性和完整性，不得对其传统格局和历史风貌构成破坏性影响，并遵守下列要求：
（一）在核心保护范围内，除必要基础设施和公共服务设施外，不得进行新建、扩建活动；进行必要的基础设施、公共服务设施建设的，应当将保护与改善民生相结合，鼓励采用传统工艺和传统材料，保护传统格局和历史风貌；
（二）在建设控制地带内进行新建、改建、扩建等建设活动的，应当符合建设控制要求，体现传统建筑及空间形态，严格控制建（构）筑物的形式、高度、体量、风格、色彩等，与核心保护范围的传统格局和历史风貌相协调。
-/

/- 保护范围通用规则和第一项例外。建设须符合规划并保护遗产真实性、完整性、传统格局和历史风貌，核心范围内新建扩建仅在必要基础设施或公共服务设施例外下可行，例外建设仍须将保护与改善民生相结合 -/
def protectedConstructionMeetsRequirements
    (planConforms preservesHeritage preservesCharacter inCore newOrExpanded
      necessaryInfrastructure necessaryPublicService combinesProtectionAndLivelihood : Bool) : Prop :=
  planConforms = true ∧ preservesHeritage = true ∧ preservesCharacter = true ∧
    (inCore = true → newOrExpanded = true →
      (necessaryInfrastructure = true ∨ necessaryPublicService = true) ∧
        combinesProtectionAndLivelihood = true)

theorem coreExpansionRequiresException (plan heritage character infrastructure publicService livelihood : Bool)
    (compliant : protectedConstructionMeetsRequirements plan heritage character true true
      infrastructure publicService livelihood) :
    (infrastructure = true ∨ publicService = true) ∧ livelihood = true :=
  compliant.2.2.2 rfl rfl

example : protectedConstructionMeetsRequirements true true true true true false true true :=
  ⟨rfl, rfl, rfl, fun _ _ => ⟨Or.inr rfl, rfl⟩⟩

example : ¬ protectedConstructionMeetsRequirements true true true true true false false true := by
  intro h
  rcases (coreExpansionRequiresException true true true false false true h).1 with bad | bad
  all_goals exact Bool.noConfusion bad

/- 原文
第二十一条　发现历史建筑存在损毁危险的，保护责任人应当及时履行维护、修缮责任；经鉴定为危险房屋的，市、县（市、区）住房和城乡建设主管部门应当督促保护责任人立即实施治理；保护责任人不具备维护和修缮能力的，市、县（市、区）人民政府应当采取措施进行保护。
历史建筑的维护、修缮费用由所有权人承担，市、县（市、区）人民政府可以给予补助。所有权人、使用人对于维护、修缮费用另有约定的，从其约定。
-/

/- 第二款维护和修缮费用承担。所有权人默认承担维护和修缮费用，所有权人与使用人另有约定的按约定承担，政府补助属裁量 -/
inductive RepairCostPayer where
  | owner | user | shared
  deriving DecidableEq

def responsibleForRepairCost (agreement : Option RepairCostPayer) : RepairCostPayer :=
  agreement.getD .owner

theorem repairCostAgreementOverridesOwnerDefault (agreedPayer : RepairCostPayer) :
    responsibleForRepairCost (some agreedPayer) = agreedPayer := rfl

example : responsibleForRepairCost none = .owner := rfl
example : responsibleForRepairCost (some .shared) ≠ .owner := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市历史文化名城保护条例»
