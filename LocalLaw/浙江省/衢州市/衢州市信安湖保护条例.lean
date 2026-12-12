import Std

/- 《衢州市信安湖保护条例》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市信安湖保护条例»

/- 原文
第十四条　禁止在信安湖新建入河排污口，但污水集中处理设施排放口除外。
入河排污口产权单位或者管理单位应当在排口设置规范的标志牌，公开名称、编号、汇入主要污染源、联系人和监督电话等信息。
-/

/- 信安湖新建入河排污口。新建入河排污口的禁令以污水集中处理设施排放口为例外，现有排污口标志义务另见该条第二款 -/
def newOutletProhibited
    (inLake isNewRiverSewageOutlet centralizedTreatmentOutlet : Bool) : Bool :=
  inLake && isNewRiverSewageOutlet && !centralizedTreatmentOutlet

theorem centralizedOutletExceptedFromNewOutletBan (inLake isNewRiverSewageOutlet : Bool) :
    newOutletProhibited inLake isNewRiverSewageOutlet true = false := by
  simp [newOutletProhibited]

example : newOutletProhibited true true false = true := by decide
example : newOutletProhibited true true true = false := by decide
example : newOutletProhibited true false false = false := by decide

/- 原文
第二十一条　在信安湖内，可以设立禁止游泳区域。禁止游泳区域的具体范围由水行政主管部门根据保护管理的实际需要划设，经市人民政府同意后，向社会公布。
-/

/- 信安湖禁止游泳区域划设。将区域位于信安湖、主管部门按实际需要划设、市政府同意后公布建模为程序要件 -/
def designationComplete
    (inLake drawnByWaterAuthorityBasedOnNeed cityApproved publishedAfterApproval : Bool) : Bool :=
  inLake && drawnByWaterAuthorityBasedOnNeed && cityApproved && publishedAfterApproval

theorem designationWithoutPublicationIsIncomplete
    (inLake drawnByWaterAuthorityBasedOnNeed cityApproved : Bool) :
    designationComplete inLake drawnByWaterAuthorityBasedOnNeed cityApproved false = false := by
  simp [designationComplete]

example : designationComplete true true true true = true := by decide
example : designationComplete true true true false = false := by decide
example : designationComplete true false true true = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市信安湖保护条例»
