import Std

/- 《吕梁市水污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2019-12-02，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市水污染防治条例»

/- 原文
第十四条　市、县（市、区）人民政府及其有关部门应当采取下列措施，防治工业水污染：
（一）合理确定产业布局，禁止新建、扩建高污染、高耗能、高耗水、高风险项目；
（二）合理布局开发区、工业聚集区产业和规模，新建、改建、扩建项目充分考虑园区环境容量的承载能力，引导企业项目有序进入和退出园区；
(三）依法对水污染较重的企业实施技术改造或者关闭、搬迁、转产；
（四）依法淘汰严重污染水环境的落后工艺和设备。
-/

/- 第二项的园区环境容量要求。对新建、改建或扩建项目建模，检查是否已充分考虑园区环境容量 -/
inductive ParkProject where
  | newBuild | modification | expansion | other

def capacityReviewSatisfied (project : ParkProject) (reviewed : Bool) : Bool :=
  match project with
  | .newBuild | .modification | .expansion => reviewed
  | .other => true

theorem expansionRequiresCapacityReview (reviewed : Bool)
    (satisfied : capacityReviewSatisfied .expansion reviewed = true) :
    reviewed = true := satisfied

example : capacityReviewSatisfied .modification true = true := by decide
example : capacityReviewSatisfied .newBuild false = false := by decide

/- 原文
第十五条　工业企业应当遵守下列规定，防治工业废水污染：
（一）依法设置排污口；
（二）采取有效措施，收集和处理产生的全部废水；
（三）工业污水进行预处理后，达到行业水污染排放标准的，方可向集中处理设施排放；
（四）含有毒有害污染物的工业废水分类收集和处理，不得稀释排放；
（五）化工企业、涉重金属企业对废水分道收集、单管输送和单独处置；
（六）不得利用渗井、渗坑、裂隙、溶洞灌注或者私设暗管等方式排放水污染物；
（七）不得通过篡改、伪造、毁灭监测数据或者不正常运行防治污染设施等逃避监管的方式排放水污染物；
（八）工业企业、工业集聚区外排废水达到水污染物综合排放地方标准。
-/

/- 第三项的集中处理设施排放条件。将预处理和达到行业水污染排放标准作为排放至集中处理设施的两个必要条件 -/
def meetsCentralDischargeConditions (pretreated meetsIndustryStandard : Bool) : Bool :=
  pretreated && meetsIndustryStandard

theorem standardAloneInsufficient (meetsIndustryStandard : Bool) :
    meetsCentralDischargeConditions false meetsIndustryStandard = false := rfl

example : meetsCentralDischargeConditions true true = true := by decide
example : meetsCentralDischargeConditions true false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市水污染防治条例»


/- 《吕梁市水污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2019-12-02，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市水污染防治条例».Extra19

/- 原文
第十九条　规模化畜禽养殖场（小区）、屠宰场应当配套建设畜禽粪便、污水综合利用或者无害化处理设施，并保障其正常运行，保证污水达标排放。
-/

/- 规模化畜禽养殖场（小区）及屠宰场的配套环保义务。应配建畜禽粪便和污水综合利用或无害化处理设施，保障正常运行及污水达标排放。 -/
def article19DutyMet (reuseFacility treatmentFacility operational compliantDischarge : Bool) :
    Bool :=
  (reuseFacility || treatmentFacility) && operational && compliantDischarge

theorem facilityAlternativeRequiresOperationAndCompliantDischarge
    (reuseFacility treatmentFacility : Bool) :
    article19DutyMet reuseFacility treatmentFacility true true =
      (reuseFacility || treatmentFacility) ∧
    article19DutyMet reuseFacility treatmentFacility false true = false ∧
    article19DutyMet reuseFacility treatmentFacility true false = false := by
  cases reuseFacility <;> cases treatmentFacility <;> decide

example : article19DutyMet false true true true = true := rfl
example : article19DutyMet true false true false = false := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市水污染防治条例».Extra19
