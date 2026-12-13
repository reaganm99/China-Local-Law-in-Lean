import Std

/- 《上海市养老服务条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
-/

namespace LocalLaw.«上海市».«本级».«上海市养老服务条例»

/- 原文
第二十九条　乡镇人民政府、街道办事处应当开设社区食堂、老年助餐点等社区助餐服务场所，为有需求的老年人提供膳食加工配制、外送及集中用餐等服务，并保证膳食质量。
本市通过政府购买服务、合作共建等方式，支持社会餐饮企业、商业零售企业和网络订餐平台等，为老年人提供社区助餐服务。鼓励符合条件的养老机构或者机关、企业事业单位的食堂，为老年人提供社区助餐服务。
-/

/- 第一款。以乡镇政府、街道办的社区助餐义务为范围，区分设置服务场所、服务内容和膳食质量。 -/
def communityMealDuties (site preparation delivery sharedDining quality : Bool) : Bool :=
  site && preparation && delivery && sharedDining && quality

theorem mealServicesStillRequireFoodQuality (site prep delivery dining quality : Bool)
    (h : communityMealDuties site prep delivery dining quality = true) :
    quality = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : communityMealDuties true true true true true = true := by decide
example : communityMealDuties true true true true false = false := by decide

/- 原文
第八十七条　营利性养老服务机构与非营利性养老服务机构提供同等基本养老服务的，在建设补助、运营补贴等方面享受同等待遇；政府投资建设的养老服务设施交由企业运营，与交由社会服务机构运营享受同等待遇。
-/

/- 全条。将同等基本服务的机构补助待遇与政府投资设施委托运营待遇的两项平等待遇规则分别编码。 -/
def elderCareParity (sameBasicServices publicInvestment equalSubsidies equalOperators : Bool) :
    Prop :=
  (sameBasicServices = true → equalSubsidies = true) ∧
    (publicInvestment = true → equalOperators = true)

theorem publicFacilityParityIndependentOfBasicServices
    (sameBasic publicInvestment subsidies operators : Bool)
    (hp : publicInvestment = true)
    (h : elderCareParity sameBasic publicInvestment subsidies operators) :
    operators = true :=
  h.2 hp

example : elderCareParity false true false true := ⟨by simp, fun _ => rfl⟩
example : ¬ elderCareParity false true false false := by
  intro h
  cases publicFacilityParityIndependentOfBasicServices false true false false rfl h

end LocalLaw.«上海市».«本级».«上海市养老服务条例»
