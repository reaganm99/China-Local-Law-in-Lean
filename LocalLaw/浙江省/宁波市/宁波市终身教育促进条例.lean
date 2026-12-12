import Std

/- 《宁波市终身教育促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2014-12-09
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市终身教育促进条例»

/- 原文
第十三条　教育、人力资源和社会保障、经济和信息化等部门和工会组织等单位在职责范围内负责在职人员教育培训工作。
-/

/- 在职人员教育培训责任。适用部门和组织在自身职责范围内负责在职人员教育培训 -/
inductive TrainingBody
  | education | humanResourcesAndSocialSecurity | industryAndInformation
  | tradeUnion | other (covered : Bool)

def incumbentTrainingDuty (body : TrainingBody) (inRemit : Bool) : Bool :=
  inRemit &&
    (match body with
    | .other covered => covered
    | _ => true)

theorem outsideRemitNoDuty (body : TrainingBody) :
    incumbentTrainingDuty body false = false := rfl

example : incumbentTrainingDuty .tradeUnion true = true := rfl
example : incumbentTrainingDuty (.other false) true = false := rfl

/- 原文
第二十六条　图书馆、博物馆、文化馆、体育馆、科技馆、工人文化宫、美术馆等社会公共设施应当采取免费或者优惠的方式向市民开放，开展有益于提高市民素质的公益活动，满足市民接受终身教育的需求。
-/

/- 社会公共设施开放及公益活动。适用的设施须以免费或优惠方式向市民开放，并开展有益于提高市民素质的公益活动 -/
inductive PublicAdmission
  | closedToResidents | free | discounted | regularPrice

def fulfillsPublicFacilityDuties (admission : PublicAdmission)
    (beneficialPublicActivity : Bool) : Bool :=
  (match admission with
    | .free | .discounted => true
    | _ => false) && beneficialPublicActivity

theorem regularAdmissionFailsOpeningDuty (beneficialPublicActivity : Bool) :
    fulfillsPublicFacilityDuties .regularPrice beneficialPublicActivity = false := rfl

example : fulfillsPublicFacilityDuties .discounted true = true := rfl
example : fulfillsPublicFacilityDuties .free false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市终身教育促进条例»
