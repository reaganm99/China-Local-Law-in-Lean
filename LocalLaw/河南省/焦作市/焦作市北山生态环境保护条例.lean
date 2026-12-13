import Std

/- 《焦作市北山生态环境保护条例》
焦作市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市北山生态环境保护条例»

/- 原文
第二条　在焦作市北山从事生态环境保护以及与生态环境相关的活动，应当遵守本条例。
本条例所称北山，是指本市行政区域范围内的北部山区。具体范围：东至焦作市东部边界，西至焦作市西部边界，北至焦作市北部边界，南至焦辉路、南山路、影视路、焦克路、焦柳铁路以北。现有开发区除外。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 适用范围。在法定北山区域内从事生态环境保护或相关活动适用条例，区域判定时排除现有开发区。 -/
def beishanApplies (withinBoundaries outsideExistingDevelopmentZone ecologicalActivity : Bool) : Bool :=
  withinBoundaries && outsideExistingDevelopmentZone && ecologicalActivity
theorem beishanApplies_requires_withinBoundaries (outsideExistingDevelopmentZone ecologicalActivity : Bool) : beishanApplies false outsideExistingDevelopmentZone ecologicalActivity = false := by
  rfl
example : beishanApplies true true true = true := by decide
example : beishanApplies true false true = false := by decide

/- 原文
第三条　北山生态环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
-/

/- 保护原则。列举法定六项原则。 -/
inductive Principle where
  | prevention | systemicGovernance | ecologyFirst | greenDevelopment
  | participation | liabilityForDamage | other
def protectedPrinciple : Principle → Bool
  | .other => false
  | _ => true
theorem public_participation_principle : protectedPrinciple .participation = true := by rfl
example : protectedPrinciple .prevention = true := by decide
example : protectedPrinciple .other = false := by decide

/- 原文
第二十条　市、相关县（市）、区人民政府应当采取封育保护、禁牧禁采、人工种植、建立保护区、设立繁育基地和种质资源库等措施，扩大植被覆盖面积，涵养水源，保护生物多样性，维护和改善北山生态环境。
-/

/- 生态保护措施。市和相关县（市）、区人民政府应当采取包括建立保护区在内的措施，保护北山生态环境。 -/
def reserveMeasureDuty (coveredGovernment forBeishanProtection : Bool) : Bool :=
  coveredGovernment && forBeishanProtection
theorem reserveMeasureDuty_requires_coveredGovernment (forBeishanProtection : Bool) : reserveMeasureDuty false forBeishanProtection = false := by
  rfl
example : reserveMeasureDuty true true = true := by decide
example : reserveMeasureDuty false true = false := by decide

/- 原文
第二十七条　市、相关县（市）、区人民政府应当采取下列措施，加强北山的水污染防治：
（一）根据功能区水质保护要求，依法划定畜禽养殖的禁养区和限养区，并向社会公布；
（二）引导和鼓励发展生态农业，推广植物病虫害综合防治和配方施肥技术，防止造成水污染。
-/

/- 禁养区和限养区公布。市和相关县（市）、区政府依法划定畜禽禁养区和限养区后，应向社会公布。 -/
def publishZoningDuty (coveredGovernment statutoryLivestockZone : Bool) : Bool :=
  coveredGovernment && statutoryLivestockZone
theorem publishZoningDuty_requires_coveredGovernment (statutoryLivestockZone : Bool) : publishZoningDuty false statutoryLivestockZone = false := by
  rfl
example : publishZoningDuty true true = true := by decide
example : publishZoningDuty true false = false := by decide

/- 原文
第四十四条　阻挠行政执法人员依法执行公务，对行政执法人员或者举报人打击报复的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定处理。
-/

/- 公安机关依法处理。阻挠依法执行公务或对执法人员、举报人打击报复时，由公安机关依法处理。 -/
def policeHandling (coveredConduct policeAuthority : Bool) : Bool :=
  coveredConduct && policeAuthority
theorem policeHandling_requires_coveredConduct (policeAuthority : Bool) : policeHandling false policeAuthority = false := by
  rfl
example : policeHandling true true = true := by decide
example : policeHandling true false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市北山生态环境保护条例»
