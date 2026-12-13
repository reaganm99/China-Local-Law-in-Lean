import Std

/- 《山西省土壤污染防治条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
-/

namespace LocalLaw.«山西省».«本级».«山西省土壤污染防治条例»

/- 原文
第二十八条　建设用地地块有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查:
（一）用途拟变更为住宅、公共管理与公共服务用地的；
（二）用途拟变更为食品加工储存用地或者农用地的；
（三）土壤污染重点监管单位生产经营用地用途拟变更或者土地使用权拟收回、转让的；
（四）焦化、钢铁、化工、煤焦油加工、火力发电、燃气生产和供应、垃圾焚烧、有色金属矿采选、有色金属冶炼、电镀、制革、铅蓄电池、农药等企业关停、搬迁的；
（五）垃圾填埋场、污泥处置场、危险废物填埋场等关闭或者封场的;
（六）土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的；
（七）法律法规规定的其他情形。
-/

/- 建设用地调查义务第一至七项。建设用地出现任一列明情形，土地使用权人应当按规定进行土壤污染状况调查。 -/
def investigationRequired (constructionLand residentialOrPublicUse foodOrAgriculturalUse
    regulatedSiteDisposition listedEnterpriseShutdownOrMove listedFacilityClosure
    documentedRisk otherLegalTrigger : Bool) : Bool :=
  constructionLand &&
    (residentialOrPublicUse || foodOrAgriculturalUse || regulatedSiteDisposition ||
      listedEnterpriseShutdownOrMove || listedFacilityClosure || documentedRisk || otherLegalTrigger)

theorem documentedRiskRequiresInvestigation (residentialOrPublicUse foodOrAgriculturalUse
    regulatedSiteDisposition listedEnterpriseShutdownOrMove listedFacilityClosure otherLegalTrigger : Bool) :
    investigationRequired true residentialOrPublicUse foodOrAgriculturalUse
      regulatedSiteDisposition listedEnterpriseShutdownOrMove listedFacilityClosure true
      otherLegalTrigger = true := by
  simp [investigationRequired]

example : investigationRequired true false true false false false false false = true := rfl
example : investigationRequired true false false false false false false false = false := rfl
example : investigationRequired false true false false false false false false = false := rfl

/- 原文
第三十八条　生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门，有权对从事可能造成土壤污染活动的企业事业单位和其他生产经营者进行现场检查、取样，要求被检查者提供有关资料、就有关问题作出说明。
-/

/- 土壤污染防治现场监督权限。生态环境主管部门及其环境执法机构和其他负有相应监督管理职责的部门，可以对从事可能造成土壤污染活动的法定对象现场检查、取样，并要求提供资料或作出说明。 -/
def mayExerciseSoilOversight (environmentDepartment environmentalEnforcement otherResponsibleDepartment
    enterpriseOrInstitution otherOperator possiblyPollutingActivity : Bool) : Bool :=
  (environmentDepartment || environmentalEnforcement || otherResponsibleDepartment) &&
    (enterpriseOrInstitution || otherOperator) && possiblyPollutingActivity

theorem soilOversightRequiresApplicableScope (department enforcement otherDepartment institution operator activity : Bool)
    (h : mayExerciseSoilOversight department enforcement otherDepartment institution operator activity = true) :
    (department || enforcement || otherDepartment) = true ∧
      (institution || operator) = true ∧ activity = true := by
  simp [mayExerciseSoilOversight] at h ⊢
  exact ⟨h.1.1, h.1.2, h.2⟩

example : mayExerciseSoilOversight false true false false true true = true := rfl
example : mayExerciseSoilOversight false false false true false true = false := rfl
example : mayExerciseSoilOversight true false false true false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省土壤污染防治条例»
