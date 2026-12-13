import Std

/- 《辽宁省惩戒严重失信行为规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省惩戒严重失信行为规定»

/- 原文
第三条　政务严重失信行为包括下列情形：
在招商引资、人才引进、鼓励创新创业等活动中，对符合法律、法规和国家有关政策的优惠条件承诺或者合同约定，不兑现或者不履行；
在政府投资项目建设活动中，不履行或者以未竣工验收、审核工程量等为由拖延履行合同约定；
在购买服务活动中，不履行或者拖延履行合同约定；
在土地供应活动中，违反土地供应合同约定或者承诺；
因国家利益、社会公共利益或者其他法定事由改变政府承诺或者合同约定，未依法对相关企业和投资人财产损失予以补偿；
在招投标活动中，与招标代理机构、投标人串通损害国家利益、社会公共利益或者他人合法权益；
违法帮助企业获得、滥用市场支配地位；
有能力履行而拒不履行、逃避执行司法机关作出的生效判决或者决定；
授意、指使、强令金融机构违规发放贷款或者阻挠收回贷款和利息；不依法履行金融机构出资人或者实际控制人责任；帮助企业逃废金融债务；违规举债或者担保；
仲裁机构枉法裁决；
拖延向省信用信息共享平台上传严重失信行为主体信息；不履行或者不正确履行严重失信行为认定、联合惩戒职责；
法律、法规和国家有关规定明确的其他政务严重失信行为情形。
-/

/- 仅核对政府购买服务及土地供应两项列举，其他情形和严重性认定另核。同一交易中，购买服务不履行或拖延履行合同，与土地供应违反合同或承诺分开核实。 -/
def listedConduct (procurement landSupply failed delayed breachedContract breachedPromise : Bool) : Bool :=
  (procurement && (failed || delayed)) || (landSupply && (breachedContract || breachedPromise))

theorem other_transaction_not_matched (a b c d : Bool) : listedConduct false false a b c d = false := by
  simp [listedConduct]

example : listedConduct true false false true false false = true := rfl
example : listedConduct true false false false false true = false := rfl
example : listedConduct false true false false false true = true := rfl
example : listedConduct false true false true false false = false := rfl

/- 原文
第八条　对纳入联合惩戒对象名单的政务严重失信行为主体、司法领域严重失信行为主体，除按照法律、行政法规和国家有关规定给予惩处外，还应当实施以下联合惩戒：
（一）对法定代表人、主要负责人和直接责任人，限制晋升或者担任重要职务，停发、扣减或者取消绩效奖金；
（二）对有能力履行而拒不履行、逃避执行司法机关作出的生效判决或者决定的法定代表人、主要负责人和直接责任人，限制审批出国（境）申请；
（三）因政务严重失信行为受到严重警告以上纪律处分、记大过以上政务处分或者刑事处罚的公职人员，限制审批出国（境）
申请。
-/

/- 仅核对第三项中的对象、原因与处分条件，同一名单、因果关系及处分等级另核。列入本条名单的公职人员因政务严重失信受到严重警告以上纪律处分、记大过以上政务处分或刑事处罚时，核对限制审批这一分支。 -/
def travelApprovalRestriction (listed publicServant dueToGovernmentBreach disciplinaryThreshold administrativeThreshold criminalPenalty : Bool) : Bool :=
  listed && publicServant && dueToGovernmentBreach &&
    (disciplinaryThreshold || administrativeThreshold || criminalPenalty)

theorem sanction_cause_required (a b c : Bool) :
    travelApprovalRestriction true true false a b c = false := by
  simp [travelApprovalRestriction]

example : travelApprovalRestriction true true true false true false = true := rfl
example : travelApprovalRestriction true true true false false false = false := rfl
example : travelApprovalRestriction false true true true true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省惩戒严重失信行为规定»
