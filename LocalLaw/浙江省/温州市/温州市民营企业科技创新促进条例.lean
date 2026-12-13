import Std

/- 《温州市民营企业科技创新促进条例》
温州市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
-/

namespace LocalLaw.«浙江省».«温州市».«温州市民营企业科技创新促进条例»

/- 原文
第十二条　市、县（市、区）人民政府应当根据经济社会发展和民营企业科技创新实际需要，定期发布科技创新人才需求，支持民营企业通过市场化机制优先招引下列科技创新人才：
（一）对本市产业发展具有引领、驱动、支撑作用的领军人才、专家、工程师和高技能人才；
（二）科技金融、科技中介、知识产权运营和保护等科技创新高端服务业领域的人才；
（三）其他能够开创重大产业项目、延伸产业链或者掌握关键核心技术的科技创新人才。
-/

/- 优先招引的第三类人才。按重大产业项目、延伸产业链、关键核心技术三种能力择一建模 -/
def thirdTalentCategory (majorProject extendsChain coreTechnology : Bool) : Bool :=
  majorProject || extendsChain || coreTechnology

theorem coreTechnologyQualifies :
    thirdTalentCategory false false true = true := by decide

example : thirdTalentCategory true false false = true := by decide
example : thirdTalentCategory false false false = false := by decide

/- 原文
第十五条　鼓励科学技术研究开发机构（以下简称研究开发机构）、高等学校通过以下方式创新校地合作、校企合作模式，推进产教融合、科教融汇，提升服务经济社会发展质效：
（一）结合本市产业发展需要，优化学科、专业以及课程设置，培养符合民营企业需要的科技创新人才；
（二）以学科优势为基础，征集产业行业共性技术难题，联合民营企业等开展应用基础研究和关键核心技术攻关；
（三）与民营企业围绕重点产业紧缺人才合作办学或者共建实习实训基地，联合培养具有实践经验的专业技术人才和高技能人才；
（四）发挥学科优势建立产业创新机制，通过招引、孵化等方式，推动全产业链培育。
-/

/- 第三项合作培养途径。以重点产业紧缺人才需求为前提，联合培养具备实践经验的人才，并采用合作办学或共建实训基地 -/
def practicalTrainingRoute
    (shortageTalent jointPracticalTraining jointSchool sharedTrainingBase : Bool) : Bool :=
  shortageTalent && jointPracticalTraining && (jointSchool || sharedTrainingBase)

theorem jointPracticalTrainingRequired (shortage jointSchool sharedBase : Bool) :
    practicalTrainingRoute shortage false jointSchool sharedBase = false := by
  cases shortage <;> rfl

example : practicalTrainingRoute true true false true = true := by decide
example : practicalTrainingRoute true true false false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市民营企业科技创新促进条例»


/- 《温州市民营企业科技创新促进条例》
温州市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
-/

namespace LocalLaw.«浙江省».«温州市».«温州市民营企业科技创新促进条例».Extra8

/- 原文
第八条　市、县（市、区）人民政府支持民营企业参与瓯江实验室等国家、省、市实验室体系建设，聚焦重点产业领域开展应用基础研究和关键核心技术攻关，增强重点产业创新策源能力，推动科技成果的应用示范、成果转化和产业化。
-/

/- 政府创新支持。市县两级政府支持民企参与国家、省、市实验室体系建设，聚焦重点产业研究攻关、增强创新策源，推动应用示范、成果转化和产业化。 -/
def privateBusinessInnovationSupport (municipalAndCountyGovernments laboratorySystemParticipation keyIndustryAppliedBasicResearch keyTechnologyResearch innovationCapacity applicationDemonstration technologyTransfer industrialization : Bool) : Bool :=
  municipalAndCountyGovernments && laboratorySystemParticipation && keyIndustryAppliedBasicResearch && keyTechnologyResearch && innovationCapacity && applicationDemonstration && technologyTransfer && industrialization

theorem privateBusinessInnovationSupportIff (municipalAndCountyGovernments laboratorySystemParticipation keyIndustryAppliedBasicResearch keyTechnologyResearch innovationCapacity applicationDemonstration technologyTransfer industrialization : Bool) :
    privateBusinessInnovationSupport municipalAndCountyGovernments laboratorySystemParticipation keyIndustryAppliedBasicResearch keyTechnologyResearch innovationCapacity applicationDemonstration technologyTransfer industrialization = true ↔ municipalAndCountyGovernments = true ∧ laboratorySystemParticipation = true ∧ keyIndustryAppliedBasicResearch = true ∧ keyTechnologyResearch = true ∧ innovationCapacity = true ∧ applicationDemonstration = true ∧ technologyTransfer = true ∧ industrialization = true := by
  simp [privateBusinessInnovationSupport, Bool.and_eq_true, and_assoc]

example : privateBusinessInnovationSupport true true true true true true true true = true := by decide
example : privateBusinessInnovationSupport false true true true true true true true = false := by decide
example : privateBusinessInnovationSupport true false true true true true true true = false := by decide
example : privateBusinessInnovationSupport true true false true true true true true = false := by decide
example : privateBusinessInnovationSupport true true true false true true true true = false := by decide
example : privateBusinessInnovationSupport true true true true false true true true = false := by decide
example : privateBusinessInnovationSupport true true true true true false true true = false := by decide
example : privateBusinessInnovationSupport true true true true true true false true = false := by decide
example : privateBusinessInnovationSupport true true true true true true true false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市民营企业科技创新促进条例».Extra8
