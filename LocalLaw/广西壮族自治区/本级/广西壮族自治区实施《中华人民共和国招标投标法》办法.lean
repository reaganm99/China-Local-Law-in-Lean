import Std

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2015-12-10
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国招标投标法》办法»

/- 原文
第十一条　依法必须进行招标的工程建设项目进行施工招标，应当具备下列条件：
（一）招标人已经依法成立；
（二）招标项目需要履行审批手续的，已经批准；
（三）招标范围、招标方式和招标组织形式应当履行审批、核准手续的，已经审批、核准；
（四）有相应资金或者资金来源已经落实；
（五）有招标所需的设计图纸以及技术资料。
-/

/- 依法必须招标的工程建设项目施工招标。依法成立、所需项目审批、所需招标事项审批核准、相应资金或落实的资金来源以及所需图纸和技术资料须满足。 -/
def constructionTenderReady
    (established projectApprovalRequired projectApproved tenderApprovalRequired tenderApproved
      funds fundingSource drawings technicalMaterials : Bool) : Bool :=
  established && (!projectApprovalRequired || projectApproved) &&
    (!tenderApprovalRequired || tenderApproved) && (funds || fundingSource) &&
    drawings && technicalMaterials

theorem projectApprovalRequiredButMissing
    (established tenderApprovalRequired tenderApproved funds fundingSource drawings technicalMaterials : Bool) :
    constructionTenderReady established true false tenderApprovalRequired tenderApproved
      funds fundingSource drawings technicalMaterials = false := by
  simp [constructionTenderReady]

example : constructionTenderReady true false false true true false true true true = true := by decide
example : constructionTenderReady true true false true true true false true true = false := by decide

/- 原文
第十八条　投标文件有下列情形之一的,招标人应当拒收:
(一)投标文件逾期送达或者未送达指定地点的;
(二)投标文件未按照招标文件要求密封的;
(三)提交投标文件的申请人未通过资格预审的。
-/

/- 投标文件的拒收。逾期送达、未送达指定地点、未按要求密封或提交人未通过资格预审时应拒收。 -/
def tenderMustBeRejected (late wrongPlace improperlySealed failedPrequalification : Bool) : Bool :=
  late || wrongPlace || improperlySealed || failedPrequalification

theorem wrongDeliveryPlaceRequiresRejection (late improperlySealed failedPrequalification : Bool) :
    tenderMustBeRejected late true improperlySealed failedPrequalification = true := by
  simp [tenderMustBeRejected]

example : tenderMustBeRejected false true false false = true := by decide
example : tenderMustBeRejected false false false true = true := by decide
example : tenderMustBeRejected false false false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国招标投标法》办法»
