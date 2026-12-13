import Std

/- 《马鞍山市养老服务促进条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市养老服务促进条例»

/- 原文
第二十七条　政府投资举办的养老机构应当坚持公益属性，在保障特困人员集中供养需求的前提下，优先为经济困难的失能老年人、计划生育特殊家庭老年人等政府养老扶助对象提供免费或者低收费托养服务，剩余床位可以向社会开放，收益全部用于公益性养老服务。
-/

/- 政府投资举办的养老机构开放剩余床位后的收益用途。在保障特困人员集中供养需求的前提下，优先提供免费或者低收费托养服务后剩余的床位可以向社会开放。模型仅检查已经开放这类剩余床位时的公益用途要求。 -/
def Art27RevenueCompliant (governmentRun surplusBedsOpened allRevenueForPublicWelfare : Bool) : Bool :=
  !(governmentRun && surplusBedsOpened) || allRevenueForPublicWelfare

theorem publicBedRevenueForPublicWelfare (useForPublicWelfare : Bool)
    (h : Art27RevenueCompliant true true useForPublicWelfare = true) :
    useForPublicWelfare = true := by
  simpa [Art27RevenueCompliant] using h

example : Art27RevenueCompliant true true true = true := by decide
example : Art27RevenueCompliant true true false = false := by decide
example : Art27RevenueCompliant true false false = true := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市养老服务促进条例»


/- 《马鞍山市养老服务促进条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2021-12-27，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市养老服务促进条例».Extra49

/- 原文
第四十九条　养老服务组织聘用的执业医师、注册护士和医技人员等专业技术人员，在职业等级评定、注册考核、职称评定以及职业技能水平评价等方面享受与其他医疗机构内执业的同类专业技术人员同等待遇。
-/

/- 养老服务组织聘用的执业医师、注册护士、医技人员及其他专业技术人员。相关人员在职业等级评定、注册考核、职称评定、职业技能水平评价等方面，享有与其他医疗机构内执业的同类人员同等待遇。 -/
inductive «人员类别» where
  | «执业医师» | «注册护士» | «医技人员» | «其他专业技术人员» | «非专业技术人员»
  deriving DecidableEq

inductive «待遇事项» where
  | «职业等级评定» | «注册考核» | «职称评定» | «职业技能水平评价»
  | «其他同类事项» | «无关事项»
  deriving DecidableEq

def «应享同等待遇» («养老服务组织聘用» : Bool) («人员» : «人员类别»)
    («对照者在其他医疗机构执业» «对照者同类» : Bool) («事项» : «待遇事项») : Prop :=
  «养老服务组织聘用» = true ∧ «人员» ≠ .«非专业技术人员» ∧
  «对照者在其他医疗机构执业» = true ∧ «对照者同类» = true ∧ «事项» ≠ .«无关事项»

theorem nurse_skill_evaluation_parity :
    «应享同等待遇» true .«注册护士» true true .«职业技能水平评价» := by
  unfold «应享同等待遇»
  decide

example : «应享同等待遇» true .«执业医师» true true .«职称评定» := by
  unfold «应享同等待遇»
  decide

example : ¬ «应享同等待遇» true .«医技人员» true false .«注册考核» := by
  unfold «应享同等待遇»
  decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市养老服务促进条例».Extra49
