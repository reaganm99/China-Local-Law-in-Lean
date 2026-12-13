import Std

/- 《新余市畜禽养殖污染防治条例》
新余市人民代表大会常务委员会 · 索引公布日 2018-08-01，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
-/

namespace LocalLaw.«江西省».«新余市».«新余市畜禽养殖污染防治条例»

/- 原文
第三条　本条例所称畜禽养殖污染是指畜禽养殖产生的粪便、污水以及畜禽尸体等对环境造成的危害和破坏。
-/

/- 污染定义中的来源和损害。列举的养殖废弃物必须来源于畜禽养殖，并对环境造成危害或破坏。 -/
def constitutesListedPollution (listedWasteFromLivestockFarming harmsOrDamagesEnvironment : Bool) : Bool := listedWasteFromLivestockFarming && harmsOrDamagesEnvironment
theorem constitutesListedPollutionBoth : constitutesListedPollution true true = true := rfl
example : constitutesListedPollution false true = false := rfl
example : constitutesListedPollution true false = false := rfl

/- 原文
第八条　任何单位和个人对违反畜禽养殖污染防治规定、污染和破坏环境的行为有权制止或检举，环境保护等有关部门接到举报后应当及时调查处理。
-/

/- 举报后的机关义务。有关部门接到举报后须及时调查并处理。 -/
def completesReportResponse (investigatesTimely handlesTimely : Bool) : Bool := investigatesTimely && handlesTimely
theorem completesReportResponseBoth : completesReportResponse true true = true := rfl
example : completesReportResponse false true = false := rfl
example : completesReportResponse true false = false := rfl

/- 原文
第十条　禁止在下列区域建设畜禽养殖场（户）：
（一）饮用水水源保护区、风景名胜区；
（二）自然保护区的核心区和缓冲区；
（三）城镇居民区、文化教育科学研究区等人口集中区域；
（四）农村村民集中居住区500米以内；
（五）铁路、高速公路、国道沿线500米以内；
（六）仙女湖区管委会辖区内和分宜县环仙女湖的乡镇(街道办事处)辖区内；
（七）孔目江沿岸2000米范围内；
（八）袁河、袁惠渠两岸500米范围内；
（九）小（一）型以上水库周边500米范围内；
（十）法律法规规定的其他区域。
-/

/- 第四项农村集中居住区距离。农村村民集中居住区500米以内禁止建设。 -/
def prohibitedNearVillageHousing (distanceMeters : Nat) : Bool :=
  decide (distanceMeters ≤ 500)
theorem boundaryAtFiveHundred : prohibitedNearVillageHousing 500 = true := by decide
example : prohibitedNearVillageHousing 499 = true := by decide
example : prohibitedNearVillageHousing 501 = false := by decide

/- 原文
第十二条　畜禽养殖场（户），应当符合畜牧业发展规划、畜禽养殖污染防治规划，满足动物防疫条件，并进行环境影响评价。
-/

/- 两项规划及环境影响评价。畜禽养殖场户须符合两项规划并开展环境影响评价。 -/
def meetsPlanningAndAssessment (industryPlan pollutionPlan assessed : Bool) : Bool :=
  industryPlan && pollutionPlan && assessed
theorem missingAssessmentIncomplete : meetsPlanningAndAssessment true true false = false := rfl
example : meetsPlanningAndAssessment true true true = true := rfl
example : meetsPlanningAndAssessment false true true = false := rfl

/- 原文
第二十五条　本条例所指的畜禽养殖场是指达到省级人民政府确定的养殖规模标准的畜禽集中饲养场所；养殖户是指年出栏生猪十头以上五百头以下的从事畜禽养殖活动的单位和个人；其他畜禽养殖量以折算成猪的当量确定养殖规模。
-/

/- 出栏生猪数量条件。养殖户的年出栏生猪数量条件为十头以上、五百头以下。 -/
def meetsHouseholdPigCount (annualMarketedPigs : Nat) : Bool :=
  decide (10 ≤ annualMarketedPigs ∧ annualMarketedPigs ≤ 500)
theorem pigCountEndpointsIncluded :
    meetsHouseholdPigCount 10 = true ∧ meetsHouseholdPigCount 500 = true := by decide
example : meetsHouseholdPigCount 9 = false := by decide
example : meetsHouseholdPigCount 501 = false := by decide

end LocalLaw.«江西省».«新余市».«新余市畜禽养殖污染防治条例»


/- 《新余市畜禽养殖污染防治条例》
新余市人民代表大会常务委员会 · 索引公布日 2018-08-01，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
-/

namespace LocalLaw.«江西省».«新余市».«新余市畜禽养殖污染防治条例».Extra15

/- 原文
第十五条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照有关法律、法规和国务院农牧主管部门的规定，进行无害化处理，不得随意处置。
-/

/- 法定处置责任。染疫畜禽及相关废弃物、病死或死因不明畜禽尸体应按法律法规和农牧主管部门规定无害化处理，禁止随意处置。 -/
inductive LivestockWaste where
  | infectedAnimal | infectedAnimalExcrement | infectedAnimalProduct | deceasedFromDisease
  | unknownCauseOfDeath | otherCoveredHazardousWaste | unrelated
  deriving DecidableEq
def livestockWasteComplies (category : LivestockWaste) (lawfullyTreated arbitraryDisposal : Bool) : Bool :=
  (category == .unrelated) || (lawfullyTreated && !arbitraryDisposal)
theorem unknownCauseLivestockWasteIff (lawfullyTreated arbitraryDisposal : Bool) :
    livestockWasteComplies .unknownCauseOfDeath lawfullyTreated arbitraryDisposal = true ↔
    lawfullyTreated = true ∧ arbitraryDisposal = false := by
  cases lawfullyTreated <;> cases arbitraryDisposal <;> decide
example : livestockWasteComplies .infectedAnimalProduct true false = true := by decide
example : livestockWasteComplies .infectedAnimalProduct true true = false := by decide

end LocalLaw.«江西省».«新余市».«新余市畜禽养殖污染防治条例».Extra15
