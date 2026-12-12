import Std

/- 《常州市促进智能制造发展条例》
常州市人民代表大会常务委员会 · 索引公布日 2025-08-06，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
-/

namespace LocalLaw.«江苏省».«常州市».«常州市促进智能制造发展条例»

/- 原文
第三十四条　支持企业等经营主体依法依规进行数据处理，形成数据产品和服务，促进数据高效使用。
鼓励相关主体开展大数据与人工智能技术的协同研发，研制数据相关的专业工具和系列标准，建设面向人工智能训练的大数据实验室，构建高质量数据集。
市工业和信息化、发展改革、数据等部门应当协同开展人工智能产业数据资源调查，加强对重点领域、重点企业可用数据资源的梳理，汇总行业重点数据资源。
-/

/- 人工智能产业数据资源调查。工业和信息化、发展改革、数据等部门协同调查，梳理重点领域和重点企业可用数据资源，并汇总行业重点数据资源 -/
def industryDataReviewCompleted
    (jointSurvey inventoriesKeyFields inventoriesKeyEnterprises
      aggregatesKeyIndustryResources : Bool) : Bool :=
  jointSurvey && inventoriesKeyFields && inventoriesKeyEnterprises &&
    aggregatesKeyIndustryResources

theorem industryDataReviewNeedsEnterpriseInventory (survey fields aggregates : Bool) :
    industryDataReviewCompleted survey fields false aggregates = false := by
  simp [industryDataReviewCompleted]

example : industryDataReviewCompleted true true true true = true := rfl
example : industryDataReviewCompleted true true false true = false := rfl

/- 原文
第四十五条　市、县级市（区）人民政府及其有关部门应当创新监管理念和方式，对智能制造领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管。
-/

/- 智能制造包容审慎监管。将智能制造领域的新技术、新产业、新业态、新模式纳入本条规定的包容审慎监管范围 -/
inductive RegulatorySubject where
  | newTechnology
  | newIndustry
  | newBusinessForm
  | newModel
  | other

def inclusivePrudentRegulationApplies
    (inSmartManufacturing : Bool) (subject : RegulatorySubject) : Bool :=
  inSmartManufacturing &&
    match subject with
    | .newTechnology | .newIndustry | .newBusinessForm | .newModel => true
    | .other => false

theorem outsideSmartManufacturingIsOutsideRegulatoryScope (subject : RegulatorySubject) :
    inclusivePrudentRegulationApplies false subject = false := rfl

example : inclusivePrudentRegulationApplies true .newBusinessForm = true := rfl
example : inclusivePrudentRegulationApplies false .newTechnology = false := rfl
example : inclusivePrudentRegulationApplies true .other = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市促进智能制造发展条例»
