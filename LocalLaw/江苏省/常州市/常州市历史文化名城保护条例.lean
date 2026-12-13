import Std

/- 《常州市历史文化名城保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2017-01-25，施行日 2017-06-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
-/

namespace LocalLaw.«江苏省».«常州市».«常州市历史文化名城保护条例»

/- 原文
第九条　未公布为历史文化街区，具有下列条件之一的，市、辖市人民政府可以确定公布为历史地段：
（一）具有比较完整的传统格局和历史风貌，并有一定规模的区域；
（二）具有典型性和鲜明性，能够反映一定历史时期的民族、地方特色的区域；
（三）具有丰富的历史文化遗存，并有一定规模的区域。
-/

/- 历史地段确定公布的候选条件。未公布为历史文化街区并满足三类条件中至少一类的，市、辖市人民政府可以确定公布为历史地段。 -/
def mayDesignateHistoricArea
    (publishedDistrict traditionalPattern sufficientScale distinctiveCharacter richRemains : Bool) :
    Bool :=
  !publishedDistrict &&
    ((traditionalPattern && sufficientScale) || distinctiveCharacter ||
      (richRemains && sufficientScale))

theorem publishedDistrictExcludedFromHistoricAreaRoute
    (traditionalPattern sufficientScale distinctiveCharacter richRemains : Bool) :
    mayDesignateHistoricArea true traditionalPattern sufficientScale distinctiveCharacter
      richRemains = false := rfl

example : mayDesignateHistoricArea false false false true false = true := rfl
example : mayDesignateHistoricArea false false false false true = false := rfl

/- 原文
第十九条　经批准的保护规划，不得擅自修改；确需修改的，组织编制机关应当提出修改论证报告，经原审批机关同意后，按照原审批程序报送审批。
-/

/- 经批准保护规划的修改报批。确需修改时，由组织编制机关提出修改论证报告，经原审批机关同意，再按原审批程序报送。 -/
def maySubmitApprovedPlanAmendment
    (necessary reportFromOrganizingBody originalAuthorityConsent originalProcedure : Bool) : Bool :=
  necessary && reportFromOrganizingBody && originalAuthorityConsent && originalProcedure

theorem planAmendmentRequiresOriginalAuthorityConsent (originalProcedure : Bool) :
    maySubmitApprovedPlanAmendment true true false originalProcedure = false := rfl

example : maySubmitApprovedPlanAmendment true true true true = true := rfl
example : maySubmitApprovedPlanAmendment true false true true = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市历史文化名城保护条例»


/- 《常州市历史文化名城保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2017-01-25，施行日 2017-06-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
-/

namespace LocalLaw.«江苏省».«常州市».«常州市历史文化名城保护条例».Extra11

/- 原文
第十一条　经国家、省、市人民政府批准公布的保护对象，直接列入保护名录。
其他保护对象由市城乡规划、文物等行政主管部门在征求利害关系人和社会公众意见，并经专家论证、社会公示等程序，报市人民政府批准后列入保护名录。
-/

/- 保护对象列入保护名录。国家、省、市政府批准公布的对象直接列入。其他对象经相关市级主管部门征求两类意见、专家论证、社会公示等程序并报市政府批准后列入。 -/
structure OtherListingProcedure where
  handledByCompetentMunicipalDepartments : Bool
  stakeholdersConsulted : Bool
  publicConsulted : Bool
  expertsReviewed : Bool
  publiclyNotified : Bool
  otherRequiredStepsCompleted : Bool
  municipalApproval : Bool

def entersProtectionList (approvedAndPublishedByEligibleGovernment : Bool)
    (procedure : OtherListingProcedure) : Bool :=
  approvedAndPublishedByEligibleGovernment ||
    (procedure.handledByCompetentMunicipalDepartments &&
     procedure.stakeholdersConsulted && procedure.publicConsulted &&
     procedure.expertsReviewed && procedure.publiclyNotified &&
     procedure.otherRequiredStepsCompleted && procedure.municipalApproval)

theorem publishedProtectionObjectListed (procedure : OtherListingProcedure) :
    entersProtectionList true procedure = true := rfl

example : entersProtectionList false ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : entersProtectionList false ⟨true, true, false, true, true, true, true⟩ = false := rfl

end LocalLaw.«江苏省».«常州市».«常州市历史文化名城保护条例».Extra11
