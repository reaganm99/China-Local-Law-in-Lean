import Std

/- 《南通市畜禽养殖污染防治条例》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
-/

namespace LocalLaw.«江苏省».«南通市».«南通市畜禽养殖污染防治条例»

/- 原文
第五条　村（居）民委员会可以推动制定有关畜禽养殖污染防治的村规民约，发现畜禽养殖污染行为的，应当及时制止并向镇人民政府（街道办事处）或者生态环境主管部门报告。
-/

/- 村（居）民委员会发现污染行为后的行政协助。发现所述污染行为时应及时制止并向法定对象之一报告 -/
def article5Response (discovered stopped reportedToTownOrStreet reportedToEnvironment : Bool) : Bool :=
  !discovered || (stopped && (reportedToTownOrStreet || reportedToEnvironment))

theorem article5_discovery_requires_intervention_and_report
    (stopped reportedToTownOrStreet reportedToEnvironment : Bool) :
    article5Response true stopped reportedToTownOrStreet reportedToEnvironment = true ↔
      stopped = true ∧ (reportedToTownOrStreet = true ∨ reportedToEnvironment = true) := by
  simp [article5Response]

example : article5Response true true false true = true := rfl
example : article5Response true true false false = false := rfl
example : article5Response true false true false = false := rfl

/- 原文
第七条　县级人民政府应当依法组织划定畜禽禁止养殖区域、限制养殖区域，并向社会公布。
畜禽养殖专业户不得在畜禽禁止养殖区域内从事畜禽养殖活动。
畜禽限制养殖区域内不得新增畜禽养殖专业户，已有的畜禽养殖专业户不得扩大养殖规模。
畜禽禁止养殖区域内已有的畜禽养殖专业户，由县级人民政府依法组织关闭，致使其遭受经济损失的，依法予以补偿。
-/

/- 第一款县级人民政府的区域划定和公开职责。县级人民政府应依法组织划定禁止和限制区域，并向社会公布 -/
def article7GovernmentDuty (lawfullyDelimitedProhibited lawfullyDelimitedRestricted publiclyAnnounced : Bool) : Bool :=
  lawfullyDelimitedProhibited && lawfullyDelimitedRestricted && publiclyAnnounced

theorem article7_delimitation_without_publication_incomplete
    (lawfullyDelimitedProhibited lawfullyDelimitedRestricted : Bool) :
    article7GovernmentDuty lawfullyDelimitedProhibited lawfullyDelimitedRestricted false = false := by
  simp [article7GovernmentDuty]

example : article7GovernmentDuty true true true = true := rfl
example : article7GovernmentDuty true true false = false := rfl
example : article7GovernmentDuty true false true = false := rfl

end LocalLaw.«江苏省».«南通市».«南通市畜禽养殖污染防治条例»


/- 《南通市畜禽养殖污染防治条例》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
-/

namespace LocalLaw.«江苏省».«南通市».«南通市畜禽养殖污染防治条例».Extra13

/- 原文
第十三条　对染疫畜禽及其粪便、尸体等废弃物，应当依法进行无害化处理，不得随意处置。
-/

/- 法定处置义务。染疫畜禽及其粪便、尸体等废弃物须依法无害化处理并禁止随意处置。 -/
def animalWasteHandlingComplies (covered lawfulHarmlessTreatment arbitraryDisposal : Bool) : Bool :=
  !covered || (lawfulHarmlessTreatment && !arbitraryDisposal)

theorem coveredAnimalWasteRequiresLawfulDisposal (lawfulHarmlessTreatment arbitraryDisposal : Bool) :
    animalWasteHandlingComplies true lawfulHarmlessTreatment arbitraryDisposal = true ↔
      lawfulHarmlessTreatment = true ∧ arbitraryDisposal = false := by
  cases lawfulHarmlessTreatment <;> cases arbitraryDisposal <;> decide

example : animalWasteHandlingComplies true true false = true := by decide
example : animalWasteHandlingComplies true true true = false := by decide
example : animalWasteHandlingComplies true false false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市畜禽养殖污染防治条例».Extra13
