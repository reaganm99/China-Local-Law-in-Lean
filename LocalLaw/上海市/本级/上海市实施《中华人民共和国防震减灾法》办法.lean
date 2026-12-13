import Std

/- 《上海市实施《中华人民共和国防震减灾法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国防震减灾法》办法»

/- 原文
第一条　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本市实际，制定本办法。
-/

/- 立法目的与依据。本办法以防震减灾法和有关法律、行政法规为依据，结合本市实际制定。 -/
inductive EarthquakeBasis where
  | nationalEarthquakeLaw
  | localCircumstances

def isNamedEarthquakeBasis : EarthquakeBasis → Bool
  | .localCircumstances => false
  | _ => true

theorem EarthquakeNamed : isNamedEarthquakeBasis .nationalEarthquakeLaw = true := by decide

example : isNamedEarthquakeBasis .nationalEarthquakeLaw = true := by decide
example : isNamedEarthquakeBasis .localCircumstances = false := by decide

/- 原文
第十五条　本市新建、扩建、改建下列可能发生严重次生灾害的建设工程和对社会有重大价值或者重大影响的建设工程，应当进行地震安全性评价：
（一）沿海堤防；
（二）大型贮油、贮气工程；
（三）贮存易燃易爆或者剧毒、强腐蚀性物质的工程；
（四）三级以上病原微生物实验室；
（五）越江隧道、特大桥梁和轨道交通工程；
（六）机场的航站楼、航管楼，特大型铁路客运站、一级汽车客运站的候车楼；
（七）水源地水库工程；
（八）火力发电厂、超高压以上变电站和区域电力调度中心工程；
（九）市级广播中心、电视中心和电视调频广播发射台的主体建筑，通信枢纽建筑；
（十）法律、法规、规章和市人民政府规定的其他建设工程。
超限高层建设工程需要进行地震安全性评价的，由市地震工作管理部门会同市建设、发展改革等部门制定具体办法，报市人民政府批准后组织实施。
-/

/- 公共工程地震安全性评价。新建、扩建、改建的越江隧道、特大桥梁或轨道交通工程应进行地震安全性评价。 -/
def publicTransportAssessment (regulatedConstruction listedTransportProject : Bool) : Bool :=
  regulatedConstruction && listedTransportProject

theorem publicTransportAssessmentApplies : publicTransportAssessment true true = true := by decide

example : publicTransportAssessment true true = true := by decide
example : publicTransportAssessment false true = false := by decide

/- 原文
第二十六条　本市下列单位应当制定地震应急预案，并按照分级管理的原则，报市或者区地震工作管理部门或者机构备案：
（一）通信、供水、供电、排水、供气等城市基础设施的经营管理单位；
（二）铁路、机场、港口、轨道交通等交通运输经营管理单位；
（三）学校、托幼机构、医院、大型文体活动场馆、大型商场等人员密集场所的管理单位；
（四）石油化工、易燃易爆、有毒有害、强腐蚀性、放射性、核设施、三级以上病原微生物实验室等可能发生严重次生灾害的工程项目或者设施的管理单位；
（五）金融、广播电视、重要综合信息存储中心等单位；
（六）档案馆、博物馆、市级以上重点文物保护单位；
（七）因地震灾害可能产生严重后果或者影响的其他单位。
-/

/- 应急预案制定及备案。城市基础设施和交通运输经营管理单位应制定地震应急预案，并按分级管理报送备案。 -/
def infrastructurePlanFiled (cityUtilityOperator transportOperator : Bool) : Bool :=
  cityUtilityOperator || transportOperator

theorem infrastructurePlanFiledApplies : infrastructurePlanFiled false true = true := by decide

example : infrastructurePlanFiled false true = true := by decide
example : infrastructurePlanFiled false false = false := by decide

/- 原文
第二十七条　市和区地震工作管理部门或者机构应当按照分级管理的原则，指导有关部门和单位制定地震应急预案，并对其报送备案的地震应急预案进行审查。
-/

/- 应急预案审查。对应层级地震工作管理部门或机构审查报送备案的预案。 -/
def earthquakePlanReview (responsibleTier submittedForFiling : Bool) : Bool :=
  responsibleTier && submittedForFiling

theorem earthquakePlanReviewApplies : earthquakePlanReview true true = true := by decide

example : earthquakePlanReview true true = true := by decide
example : earthquakePlanReview true false = false := by decide

/- 原文
第三十三条　对违反本办法规定，有危害地震观测环境、未依法进行地震安全性评价等行为的，依照《中华人民共和国防震减灾法》和有关法律、法规的规定予以处理。
-/

/- 违法行为处理依据。违反本办法危害地震观测环境或未依法进行地震安全性评价的，转接相关法律法规处理。 -/
def referEarthquakeViolation (violatesMeasure harmsObservation omittedLegalAssessment : Bool) : Bool :=
  violatesMeasure && (harmsObservation || omittedLegalAssessment)

theorem referEarthquakeViolationApplies : referEarthquakeViolation true false true = true := by decide

example : referEarthquakeViolation true false true = true := by decide
example : referEarthquakeViolation false false true = false := by decide

/- 原文
第三十六条　本办法自2010年1月1日起施行。
-/

/- 施行日。原文明定自2010年1月1日起施行，以八位年月日排序比较有效日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def earthquakeStartReached (validCalendarDateKey : Nat) : Bool :=
  20100101 ≤ validCalendarDateKey

theorem earthquakeStartsOnJanuaryFirst : earthquakeStartReached 20100101 = true := by decide

example : earthquakeStartReached 20100101 = true := by decide
example : earthquakeStartReached 20091231 = false := by decide

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国防震减灾法》办法»
