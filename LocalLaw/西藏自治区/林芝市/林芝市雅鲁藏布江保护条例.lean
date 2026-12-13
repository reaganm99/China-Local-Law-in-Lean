import Std

/- 《林芝市雅鲁藏布江保护条例》
林芝市人民代表大会常务委员会 · 索引公布日 2023-04-03，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市雅鲁藏布江保护条例»

/- 原文
第二条　本条例适用于本市雅鲁藏布江流域生态和生物多样性保护、污染防治、绿色发展、跨区域协作等活动。
本条例所称雅鲁藏布江流域，是指本市行政区域内由雅鲁藏布江干流、支流、湖泊、湿地等形成的集水区域。
-/

/- 流域及条例适用范围。核对市内集水区域和流域保护、污染防治、绿色发展、跨区域协作的活动类型 -/
def article2 (withinCity catchment qualifyingActivity : Bool) : Bool :=
  withinCity && catchment && qualifyingActivity

theorem scopeIsLimitedToMunicipalCatchment (catchment activity : Bool) : article2 false catchment activity = false := by
  simp [article2]

example : article2 true true true = true := by decide
example : article2 true false true = false := by decide

/- 原文
第五条　雅鲁藏布江流域村(居)民委员会协助乡(镇)人民政府、街道办事处做好雅鲁藏布江流域生态和生物多样性保护具体工作。鼓励将雅鲁藏布江流域生态和生物多样性保护纳入村规民约、居民公约。
-/

/- 基层协助与自治公约。核对流域村居委会协助所列基层机关的职责，民约纳入另属鼓励事项 -/
structure CommitteeActions where
  assistanceSatisfied : Bool
  conventionEncouragementTaken : Bool

def article5 (basinCommittee assists includedInConvention : Bool) : CommitteeActions :=
  ⟨!basinCommittee || assists, basinCommittee && includedInConvention⟩

theorem localConventionDoesNotReplaceAssistance :
    (article5 true false true).assistanceSatisfied = false ∧
    (article5 true false true).conventionEncouragementTaken = true := by decide

example : (article5 true true false).assistanceSatisfied = true := by decide
example : (article5 true false true).assistanceSatisfied = false := by decide

/- 原文
第二十九条　雅鲁藏布江流域化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等运营、管理单位，应当采取防渗漏、防垮塌等措施，按照国家相关标准建设地下水水质监测井进行监测，防止地下水污染。
-/

/- 地下水污染防治义务。抽象核对流域内所列单位采取污染预防措施和开展符合标准的地下水监测 -/
def article29 (listedBasinOperator preventiveMeasures compliantMonitoring : Bool) : Bool :=
  !listedBasinOperator || (preventiveMeasures && compliantMonitoring)

theorem groundwaterMonitoringDoesNotReplacePrevention : article29 true false true = false := by
  decide

example : article29 true true true = true := by decide
example : article29 true true false = false := by decide

/- 原文
第三十二条　市、雅鲁藏布江流域县（区）人民政府农业农村等有关主管部门应当指导农业生产者科学合理施用化肥和农药，推广有机肥使用，推进农作物秸秆综合利用、农用薄膜与农业投入品包装等回收处置，防止农业面源污染。
市、雅鲁藏布江流域县(区)人民政府应当依法划定畜禽规模养殖禁养区，指导、监督养殖活动，推广生态养殖。畜禽规模养殖场、养殖小区应当根据污染防治需要，配套建设相应的设施或者委托他人对畜禽尸体、粪便、污水等废弃物进行综合利用和无害化处理。
-/

/- 农业投入品包装和农膜回收。市及流域县区有关主管部门推进所列农用材料回收处置 -/
def article32 (coveredDepartment promotesFilmRecycling promotesPackagingRecycling : Bool) : Bool :=
  !coveredDepartment || (promotesFilmRecycling && promotesPackagingRecycling)

theorem agriculturalRecyclingDutyAppliesToCoveredDepartments : article32 true true false = false := by
  decide

example : article32 true true true = true := by decide
example : article32 true false true = false := by decide

/- 原文
第三十三条　在雅鲁藏布江流域从事水产养殖应当保护水域生态环境，科学确定养殖密度,合理投饵和使用药物,防止污染水环境。
禁止从事对水体有污染的网箱、网栏养殖。
-/

/- 水体污染养殖的禁止范围。禁止流域内有水体污染的网箱或网栏养殖 -/
def article33 (inBasin cage enclosure polluting : Bool) : Bool :=
  inBasin && (cage || enclosure) && polluting

theorem pollutingNetEnclosureProhibited : article33 true false true true = true := by
  decide

example : article33 true true false true = true := by decide
example : article33 true false true false = false := by decide

/- 原文
第四十九条　雅鲁藏布江流域县（区）人民政府参照市级协作机制，建立相应的跨区域协作机制。
-/

/- 县区跨区域协作机制。流域县区政府须参照市级协作机制建立相应机制 -/
def article49 (basinCounty refersToMunicipal establishesMechanism : Bool) : Bool :=
  !basinCounty || (refersToMunicipal && establishesMechanism)

theorem municipalReferenceAloneIsInsufficient : article49 true true false = false := by
  decide

example : article49 true true true = true := by decide
example : article49 true true false = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市雅鲁藏布江保护条例»
