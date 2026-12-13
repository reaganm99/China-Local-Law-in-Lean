import Std

/- 《山南市沙棘林保护条例》
山南市人民代表大会常务委员会 · 索引公布日 2023-04-03，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市沙棘林保护条例»

/- 原文
第一条　为了保护沙棘林资源，保护生物多样性，维护生态平衡，促进经济社会高质量发展和国家生态文明高地建设，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 沙棘林保护的生态目的。检验立法所列沙棘林资源、生物多样性和生态平衡三项目标。 -/
def article1EcologicalPurposes (forestResources biodiversity ecologicalBalance : Bool) : Bool :=
  forestResources && biodiversity && ecologicalBalance

theorem noEcologicalBalanceMeansIncomplete (forestResources biodiversity : Bool) :
    article1EcologicalPurposes forestResources biodiversity false = false := by
  cases forestResources <;> cases biodiversity <;> rfl

example : article1EcologicalPurposes true true true = true := rfl
example : article1EcologicalPurposes true false true = false := rfl

/- 原文
第九条　市、县（区）人民政府在不破坏地表植被、不影响生物多样性保护前提下，可以在沙棘林适度开展自然科普、森林康养、生态旅游和果实利用等活动。
-/

/- 市、县（区）人民政府适度开展生态旅游的条件。在沙棘林适度开展生态旅游以不破坏地表植被和不影响生物多样性保护为前提。 -/
def article9EcotourismPermitted (eligibleGovernment inForest moderate damagesVegetation affectsProtection : Bool) : Bool :=
  eligibleGovernment && inForest && moderate && !damagesVegetation && !affectsProtection

theorem biodiversityImpactBlocksTourism (eligibleGovernment inForest moderate damagesVegetation : Bool) :
    article9EcotourismPermitted eligibleGovernment inForest moderate damagesVegetation true = false := by
  cases eligibleGovernment <;> cases inForest <;> cases moderate <;> cases damagesVegetation <;> rfl

example : article9EcotourismPermitted true true true false false = true := rfl
example : article9EcotourismPermitted true true true true false = false := rfl

/- 原文
第十条　禁止在沙棘林保护范围内实施下列行为:
（一）毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为；
（二）擅自采伐、移植、转让买卖沙棘林古树；
（三）在幼林地内砍柴、毁苗、放牧；
（四）毁林采种和违反操作技术规程掘根、剥树皮、过度修枝等毁林行为；
（五）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成沙棘林林地污染的清淤底泥、尾矿、矿渣等；
（六）森林防火期内在森林防火区野外用火；
（七）擅自移动或者毁坏沙棘林保护设施和保护标志。
-/

/- 保护设施和保护标志。在保护范围内，禁止擅自移动或者毁坏保护设施和保护标志。 -/
def article10ProtectedInfrastructureBan (inScope protectionInfrastructureOrMarker unauthorized moving destroying : Bool) : Bool :=
  inScope && protectionInfrastructureOrMarker && unauthorized && (moving || destroying)

theorem eitherUnauthorizedActTriggersBan :
    article10ProtectedInfrastructureBan true true true true false = true ∧
    article10ProtectedInfrastructureBan true true true false true = true := by decide

example : article10ProtectedInfrastructureBan true true true false true = true := rfl
example : article10ProtectedInfrastructureBan false true true true false = false := rfl

end LocalLaw.«西藏自治区».«山南市».«山南市沙棘林保护条例»
