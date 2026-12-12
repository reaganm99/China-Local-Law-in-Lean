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
