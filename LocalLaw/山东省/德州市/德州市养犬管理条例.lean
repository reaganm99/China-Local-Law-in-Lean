import Std

/- 《德州市养犬管理条例》
德州市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
-/

namespace LocalLaw.«山东省».«德州市».«德州市养犬管理条例»

/- 原文
第十九条　在重点管理区内，养犬登记、续签应当向公安机关交纳养犬管理服务费。养犬管理服务费的收取按照有关规定报省有关部门批准后执行。
盲人饲养导盲犬、肢体重残人士饲养扶助犬，免收管理服务费。
-/

/- 重点管理区登记续签收费。重点管理区登记或续签时，按省有关部门批准执行收费，导盲犬和扶助犬按条款所列饲养人条件免收费 -/
def dogManagementFeeDue (keyArea registration renewal provincialApproval
    blindOwner guideDog severelyMobilityDisabledOwner assistanceDog : Bool) : Bool :=
  keyArea && (registration || renewal) && provincialApproval &&
    !((blindOwner && guideDog) || (severelyMobilityDisabledOwner && assistanceDog))

theorem assistanceDogFeeExemptions (key register renew approved blind guide disabled assistance : Bool)
    (exempt : (blind = true ∧ guide = true) ∨ (disabled = true ∧ assistance = true)) :
    dogManagementFeeDue key register renew approved blind guide disabled assistance = false := by
  rcases exempt with ⟨hb, hg⟩ | ⟨hd, ha⟩ <;> simp [dogManagementFeeDue, *]

example : dogManagementFeeDue true true false true false false false false = true := by decide
example : dogManagementFeeDue true false true true true true false false = false := by decide
example : dogManagementFeeDue true true false true false false true true = false := by decide
example : dogManagementFeeDue true true false false false false false false = false := by decide

/- 原文
第四十一条　在重点管理区内，养犬人因违反本条例规定，在两年内累计受到行政处罚三次以上或者具有违法饲养禁养犬只并伤害他人情形的，三年内不得办理养犬登记。
-/

/- 重点管理区登记限制。两年内条例违法行政处罚累计至少三次，或者违法饲养禁养犬并伤害他人的，适用三年不得办理养犬登记的限制 -/
def dogRegistrationBarred (keyArea insideThreeYearPeriod unlawfulProhibitedDogKeeping injuredAnother : Bool)
    (ordinancePenaltiesWithinTwoYears : Nat) : Bool :=
  keyArea && insideThreeYearPeriod &&
    (decide (3 ≤ ordinancePenaltiesWithinTwoYears) || (unlawfulProhibitedDogKeeping && injuredAnother))

theorem threePenaltiesBarDogRegistration (penaltyCount : Nat) (unlawfulKeeping injury : Bool)
    (threshold : 3 ≤ penaltyCount) :
    dogRegistrationBarred true true unlawfulKeeping injury penaltyCount = true := by
  simp [dogRegistrationBarred, threshold]

example : dogRegistrationBarred true true false false 3 = true := by decide
example : dogRegistrationBarred true true false false 2 = false := by decide
example : dogRegistrationBarred true true true true 0 = true := by decide
example : dogRegistrationBarred true false true true 3 = false := by decide

end LocalLaw.«山东省».«德州市».«德州市养犬管理条例»


/- 《德州市养犬管理条例》
德州市人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
-/

namespace LocalLaw.«山东省».«德州市».«德州市养犬管理条例».Extra37

/- 原文
第三十七条　犬只死亡的，养犬人应当按照动物防疫相关规定，及时送至无害化处理机构处理，不得出售、掩埋、丢弃或者混入垃圾。
-/

/- 养犬人对死亡犬只的处理义务及禁止行为。犬只死亡后，养犬人应按动物防疫相关规定及时交由无害化处理机构处理，并不得出售、掩埋、丢弃或者混入垃圾。合规事实作为输入。 -/
def dogDeathDutySatisfied (keeper dogDead timelyDeliveredToDesignatedProcessor
    followsAnimalPreventionRules sold buried discarded mixedWithWaste : Bool) : Bool :=
  !(keeper && dogDead) ||
    (timelyDeliveredToDesignatedProcessor && followsAnimalPreventionRules &&
      !(sold || buried || discarded || mixedWithWaste))

theorem mixingWithWasteViolatesDuty :
    dogDeathDutySatisfied true true true true false false false true = false := rfl

example : dogDeathDutySatisfied true true true true false false false false = true := rfl
example : dogDeathDutySatisfied true true false true false false false false = false := rfl
example : dogDeathDutySatisfied true true true false false false false false = false := rfl
example : dogDeathDutySatisfied true false false false false false false false = true := rfl

end LocalLaw.«山东省».«德州市».«德州市养犬管理条例».Extra37
