import Std

/- 《宁波市养犬管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-04-09，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市养犬管理条例»

/- 原文
第二十五条　在重大节日或者举办大型活动期间，市和区县（市）人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域和时间，并设置明显标识。
-/

/- 临时禁犬区域和时段的划定权限及标识。重大节日或大型活动期间，市、区县（市）人民政府或经授权部门可以划定临时禁入区域及时间，并设置明显标识。 -/
inductive RestrictionAuthority where
  | cityGovernment | countyLevelGovernment | authorizedDepartment | other

def canDesignateTemporaryRestriction (authority : RestrictionAuthority)
    (majorHoliday largeEvent : Bool) : Bool :=
  (majorHoliday || largeEvent) && (match authority with
    | .other => false
    | _ => true)

def owesConspicuousSign (authority : RestrictionAuthority)
    (majorHoliday largeEvent areaDesignated timeDesignated : Bool) : Bool :=
  canDesignateTemporaryRestriction authority majorHoliday largeEvent &&
    areaDesignated && timeDesignated

theorem temporaryRestrictionNeedsOccasion (authority : RestrictionAuthority) :
    canDesignateTemporaryRestriction authority false false = false := rfl

example : owesConspicuousSign .authorizedDepartment false true true true = true := by decide
example : canDesignateTemporaryRestriction .other true false = false := by decide

/- 原文
第三十六条　犬只收容留检场所应当建立犬只领养制度。符合养犬准养登记条件的个人，可以领养经检疫合格的遗弃、无主、没收、养犬人自愿送交的犬只。
无人领养的犬只，犬只收容留检场所按照有关规定限期处理。
-/

/- 收容留检犬只的个人领养条件。符合准养登记条件的个人，可领养检疫合格的遗弃、无主、没收或自愿送交犬只。 -/
inductive ShelterDogOrigin where
  | abandoned | ownerless | confiscated | voluntarilySurrendered | other

def mayAdoptShelterDog (origin : ShelterDogOrigin)
    (eligibleIndividual quarantinePassed : Bool) : Bool :=
  (eligibleIndividual && quarantinePassed) && (match origin with
    | .other => false
    | _ => true)

theorem adoptionRequiresQuarantineClearance (origin : ShelterDogOrigin)
    (eligibleIndividual : Bool) :
    mayAdoptShelterDog origin eligibleIndividual false = false := by
  cases eligibleIndividual <;> rfl

example : mayAdoptShelterDog .voluntarilySurrendered true true = true := by decide
example : mayAdoptShelterDog .ownerless false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市养犬管理条例»
