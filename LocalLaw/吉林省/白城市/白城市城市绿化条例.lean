import Std

/- 《白城市城市绿化条例》
白城市人民代表大会常务委员会 · 索引公布日 2026-10-12，施行日 2026-10-12
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
-/

namespace LocalLaw.«吉林省».«白城市».«白城市城市绿化条例»

/- 原文
第十三条　城市绿化应选用适应本市自然条件、符合本市地域特色、经济合理的植物种类，优先选用抗性强的乡土树种，均衡配置乔木、亚乔木、灌木、地被植物及花卉，推广使用下沉式绿地，注重植物群落的多样性、合理性。
城市绿化行政主管部门应组织有关机构和专家，编制适合本市生长的树种名录，引进植物品种应当防止有害植物入侵。
-/

/- 树种名录编制。城市绿化行政主管部门组织有关机构和专家编制树种名录。 -/
def catalogPreparationComplete (institutions experts : Bool) : Bool :=
  institutions && experts

theorem catalogRequiresBothParticipants (institutions experts : Bool)
    (complete : catalogPreparationComplete institutions experts = true) :
    institutions = true ∧ experts = true := by
  cases institutions <;> cases experts <;> simp_all [catalogPreparationComplete]

example : catalogPreparationComplete true true = true := by decide
example : catalogPreparationComplete true false = false := by decide

/- 原文
第十七条　城市绿化管理责任按下列规定划分：
（一）公共绿地、道路绿化中的树木和绿地，由城市绿化行政主管部门的所属机构或者委托的相关单位负责；
（二）居住区绿地，实行物业管理的，由业主委托的物业服务企业负责；未实行物业管理的，由街道办事处、乡镇人民政府负责，或者由城市绿化行政主管部门根据实际情况确定的单位负责；
（三）单位附属绿地由该单位负责；
（四）铁路、公路、河流、水库等用地范围内的绿地，由有关单位负责；
（五）建设工程范围内保留的绿地，在建设期间由建设单位负责；
（六）苗圃、草圃等生产绿地，由经营者负责；
（七）权属不明的绿地和树木，由所在市、县（市、区）人民政府确定的责任单位负责。
-/

/- 绿化管理责任中的工程保留绿地。建设工程范围内保留的绿地，在建设期间由建设单位负责。 -/
def constructionUnitResponsible (retainedWithinProject duringConstruction : Bool) : Bool :=
  retainedWithinProject && duringConstruction

theorem constructionUnitResponsibleForRetainedGreenSpace (duringConstruction : Bool) :
    constructionUnitResponsible true duringConstruction = true ↔ duringConstruction = true := by
  simp [constructionUnitResponsible]

example : constructionUnitResponsible true true = true := by decide
example : constructionUnitResponsible true false = false := by decide

/- 原文
第二十六条　禁止使用未经检疫或者检疫不合格的植物进行城市绿化。
城市绿化行政主管部门和植物检疫机构应当按照有关法律规定，做好绿化植物的检疫和有害生物防治工作。建立有害生物疫情监测预报网络，制定有害生物灾害事件应急预案，健全有害生物预警预防控制体系。
-/

/- 城市绿化用植物的检疫状态。未经检疫或检疫不合格，均触发条文规定的使用禁令。 -/
def quarantineUseBan (inspected passed : Bool) : Bool :=
  !inspected || !passed

theorem failedQuarantineBarsUse (inspected : Bool) :
    quarantineUseBan inspected false = true := by
  simp [quarantineUseBan]

example : quarantineUseBan false true = true := by decide
example : quarantineUseBan true true = false := by decide

/- 原文
第三十五条　阻碍或者妨碍城市绿化行政主管部门和其他部门工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》规定予以处罚。
-/

/- 阻碍或者妨碍依法执行职务的处理机关。阻碍或妨碍有关部门工作人员依法执行职务的，由公安机关依照所引法律规定予以处罚。 -/
def policeHandlingApplies (lawfulDuty obstructs interferes : Bool) : Bool :=
  lawfulDuty && (obstructs || interferes)

theorem eitherInterferenceTriggersPoliceHandling (obstructs interferes : Bool) :
    policeHandlingApplies true obstructs interferes = true ↔
      obstructs = true ∨ interferes = true := by
  simp [policeHandlingApplies, Bool.or_eq_true]

example : policeHandlingApplies true false true = true := by decide
example : policeHandlingApplies false true true = false := by decide

/- 原文
第三十七条　本条例所称城市绿地是指城市建设用地范围内用于城市绿化的土地，包括公园绿地、广场用地、防护绿地和附属绿地。
-/

/- 城市绿地的定义要件。城市绿地位于城市建设用地范围内并用于城市绿化。 -/
def isUrbanGreenSpace (withinUrbanConstructionLand usedForUrbanGreening : Bool) : Bool :=
  withinUrbanConstructionLand && usedForUrbanGreening

theorem urbanGreenSpaceRequiresLandBoundary (withinUrbanConstructionLand usedForUrbanGreening : Bool)
    (greenSpace : isUrbanGreenSpace withinUrbanConstructionLand usedForUrbanGreening = true) :
    withinUrbanConstructionLand = true := by
  cases withinUrbanConstructionLand <;> simp_all [isUrbanGreenSpace]

example : isUrbanGreenSpace true true = true := by decide
example : isUrbanGreenSpace false true = false := by decide

end LocalLaw.«吉林省».«白城市».«白城市城市绿化条例»
