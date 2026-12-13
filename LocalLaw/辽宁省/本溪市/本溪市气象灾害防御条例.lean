import Std

/- 《本溪市气象灾害防御条例》
本溪市人民代表大会常务委员会 · 索引公布日 2019-08-26，施行日 2019-08-26
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市气象灾害防御条例»

/- 原文
第十二条　市、县（区）人民政府应当组织有关部门按照气象灾害防御规划，在气象灾害易发区域和气象灾害重点防御区域，建立气象灾害监测站点、在气象灾害易发地段设立警示标志；在农村暴雨和地质灾害易发区域建设自动气象站；在工矿区、产业园区、生物医药基地、学校、医院、车站、高速公路、旅游景点等人员密集场所，根据需要建设气象灾害预警信息接收、播发设施。
在建设气象灾害监测、预警信息专用传播等基础设施时,有关单位应当予以支持并提供便利条件。
-/

/- 气象灾害监测站点和警示标志。在气象灾害易发区域及重点防御区域设置监测站点，在气象灾害易发地段设置警示标志。 -/
def localRequirements (proneArea priorityArea proneSite station warning : Bool) : Prop :=
  ((proneArea = true ∨ priorityArea = true) → station = true) ∧
    (proneSite = true → warning = true)
theorem warningIndependentlyRequired (proneArea proneSite warning : Bool) :
    localRequirements proneArea true proneSite true warning ↔ (proneSite = true → warning = true) := by
  simp [localRequirements]
example : localRequirements false true true true true := by simp [localRequirements]
example : ¬ localRequirements false true true true false := by simp [localRequirements]

/- 原文
第二十一条　县级以上气象主管机构应当根据城乡规划编制需要，组织对下列规划建设项目进行气候可行性论证。气候可行性论证应当作为编制规划的重要依据：
（一）城乡（镇）规划；
（二）国家、省、市重点建设工程及其他重大建设工程；
（三）重大区域性经济开发、区域农（牧）业结构调整项目；
（四）大型太阳能、风能等气候资源开发利用项目；
（五）其他应当进行气候可行性论证的项目。
-/

/- 气候可行性论证项目。仅核对第二项。在县级以上气象主管机构履职的前提下，有城乡规划编制需要且属国家、省、市重点建设工程或其他重大建设工程时，触发该项论证要求。其他项目另核。 -/
def constructionReviewRequired (planningNeed keyProject otherMajorProject : Bool) : Prop :=
  planningNeed = true ∧ (keyProject = true ∨ otherMajorProject = true)
theorem climateReviewForMajorConstruction (keyProject otherMajorProject : Bool) :
    constructionReviewRequired true keyProject otherMajorProject ↔
      keyProject = true ∨ otherMajorProject = true := by
  simp [constructionReviewRequired]
example : constructionReviewRequired true false true := by simp [constructionReviewRequired]
example : ¬ constructionReviewRequired false true false := by simp [constructionReviewRequired]

end LocalLaw.«辽宁省».«本溪市».«本溪市气象灾害防御条例»
