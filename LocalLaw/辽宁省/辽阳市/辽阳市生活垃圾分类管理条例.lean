import Std

/- 《辽阳市生活垃圾分类管理条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市生活垃圾分类管理条例»

/- 原文
第二十二条　本市生活垃圾分类投放实行管理责任人制度。管理责任人按下列规定确定：
（一）住宅小区。实行物业服务的住宅小区，物业服务企业为管理责任人；单位自管的，自管单位为管理责任人；未实行物业服务的住宅小区，居民委员会为管理责任人；
（二）农村居住区，村民委员会为管理责任人；
（三）国家机关、企事业单位以及其他组织的办公和经营场所。实行物业服务的，物业服务企业为管理责任人；未实行物业服务的，本单位为管理责任人；
（四）集贸市场、商场、餐饮、酒店以及娱乐等经营性场所，经营管理者为管理责任人；
（五）火车站、长途客运站、公交场站，文化场馆、体育场馆、公园、旅游景点等公共场所，经营管理单位为管理责任人；
（六）建设工程的施工现场，施工单位为管理责任人；
（七）公路、城市道路及其人行过街天桥、地下过街通道等附属设施，住房和城乡建设部门为管理责任人。
按照上述规定不能确定生活垃圾分类投放管理责任人的，由所在地乡（镇）人民政府、街道办事处作为管理责任人或者由其指定管理责任人并公布。
-/

/- 办公经营场所及无法确定责任人时的处理。机关、企事业单位等办公经营场所按物业服务区分责任人，逐项适用规定后仍无法确定时适用属地兜底 -/
inductive OfficeWasteManager where
  | propertyServiceCompany | occupyingOrganization
  deriving DecidableEq

def officeWasteManager (hasPropertyService : Bool) : OfficeWasteManager :=
  if hasPropertyService then .propertyServiceCompany else .occupyingOrganization

def wasteFallbackSatisfied (listedManagerIdentifiable localBodyManages
    localBodyDesignates designationPublished : Bool) : Bool :=
  !listedManagerIdentifiable &&
    (localBodyManages || (localBodyDesignates && designationPublished))

theorem fallbackDesignationRequiresPublication (published : Bool) :
    wasteFallbackSatisfied false false true published = published := by
  cases published <;> decide

example : officeWasteManager true = .propertyServiceCompany := by decide
example : officeWasteManager false = .occupyingOrganization := by decide
example : wasteFallbackSatisfied false false true true = true := by decide
example : wasteFallbackSatisfied false false true false = false := by decide

/- 原文
第三十六条　对违反生活垃圾分类管理规定的行为，任何单位和个人可以向住房和城乡建设等相关部门投诉或者举报，相关部门应当及时处理，并将处理结果向投诉人、举报人反馈。
-/

/- 投诉举报的处理及结果反馈。对违反生活垃圾分类规定的行为，收到投诉或者举报的相关部门应及时处理并向该投诉人或举报人反馈结果 -/
def wasteComplaintDutiesMet (timelyHandling resultSentToComplainantOrReporter : Bool) :
    Bool :=
  timelyHandling && resultSentToComplainantOrReporter

theorem timelyHandlingAloneInsufficient :
    wasteComplaintDutiesMet true false = false := by decide

example : wasteComplaintDutiesMet true true = true := by decide
example : wasteComplaintDutiesMet false true = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市生活垃圾分类管理条例»
