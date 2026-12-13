import Std

/- 《河北省实施《中华人民共和国人民防空法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2022-05-27，施行日 2022-05-27
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国人民防空法》办法»

/- 原文
第十四条　除国家另有规定外，任何部门和个人不得批准减免应建防空地下室的建筑面积和易地建设费。
-/

/- 法定减免例外。国家没有另行规定时，不得批准减免应建面积或易地建设费 -/
def reductionApprovalProhibited (nationalException areaReduction feeReduction : Bool) : Bool :=
  !nationalException && (areaReduction || feeReduction)

theorem prohibitsReductionOfEitherBenefit (areaReduction feeReduction : Bool) :
    reductionApprovalProhibited false areaReduction feeReduction =
      (areaReduction || feeReduction) := rfl

example : reductionApprovalProhibited false false true = true := by decide
example : reductionApprovalProhibited false false false = false := by decide
example : reductionApprovalProhibited true true true = false := by decide

/- 原文
第三十一条　违反国家有关规定批准减免应建防空地下室建筑面积或者易地建设费的，由同级人民政府或者上一级人民政府审批部门予以撤销。建设单位应当按照规定补建或者补缴易地建设费。
对违反国家有关规定批准减免应建防空地下室建筑面积或者易地建设费的直接负责的主管人员和其他直接责任人员，由省人民政府人民防空主管部门提出处理建议，由其上级行政机关或者监察机关依法给予处分。
-/

/- 违规减免批准的撤销主体。违反国家有关规定的减免批准由同级人民政府或上一级人民政府审批部门撤销 -/
def qualifiesForReductionRevocation
    (violatesNationalRules sameLevelGovernment nextLevelApprovalOffice : Bool) : Bool :=
  violatesNationalRules && (sameLevelGovernment || nextLevelApprovalOffice)

theorem eitherListedAuthorityCanRevoke (illegal : Bool) :
    qualifiesForReductionRevocation illegal true false = illegal ∧
    qualifiesForReductionRevocation illegal false true = illegal := by
  cases illegal <;> decide

example : qualifiesForReductionRevocation true false true = true := by decide
example : qualifiesForReductionRevocation true false false = false := by decide
example : qualifiesForReductionRevocation false true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国人民防空法》办法»
