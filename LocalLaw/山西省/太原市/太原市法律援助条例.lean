import Std

/- 《太原市法律援助条例》
太原市人民代表大会常务委员会 · 施行日 2014-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
-/

namespace LocalLaw.«山西省».«太原市».«太原市法律援助条例»

/- 原文
第十一条　法律援助的对象：
（一）因经济困难无力支付法律服务费用的公民，即家庭成员人均年收入不高于当地人民政府批准的最低生活保障标准二倍的人员；
（二）其他符合法定条件的公民。
农民工请求支付劳动报酬、工伤赔偿，公民因维护公共利益、公共安全等原因提起公益诉讼以及因见义勇为致使自身合法权益受到损害申请法律援助的，不受经济困难标准限制。
-/

/- 经济困难标准及农民工劳动报酬和工伤赔偿请求的例外。收入等于两倍标准时通过经济条件，农民工提出所列请求时免受该标准限制 -/
def economicConditionMet (perCapitaAnnualIncome localMinimumStandard : Nat)
    (migrantWorker wageClaim workInjuryClaim : Bool) : Bool :=
  decide (perCapitaAnnualIncome ≤ 2 * localMinimumStandard) ||
    (migrantWorker && (wageClaim || workInjuryClaim))

theorem migrantWageClaimExempt (income standard : Nat) :
    economicConditionMet income standard true true false = true := by
  simp [economicConditionMet]

example : economicConditionMet 200 100 false false false = true := by decide
example : economicConditionMet 201 100 false true false = false := by decide

/- 原文
第十七条　申请人持有下列证件、证明材料的，无需提交经济困难证明：
（一）城市居民最低生活保障证或者农村居民最低生活保障证；
（二）农村“五保”供养证；
（三）人民法院给予申请人司法救助的决定；
（四）在社会福利机构中，由政府出资供养或者由慈善机构出资供养的证明材料；
（五）残疾证及申请人住所地或者经常居住地的居（村）民委员会出具的无固定生活来源的证明材料；
（六）依靠政府或者单位给付抚恤金生活的证明材料；
（七）因自然灾害等原因导致生活出现暂时困难，正在接受政府临时救济的证明材料；
（八）法律、法规及省、市人民政府规定的能够证明法律援助申请人经济困难的其他证件、证明材料。
-/

/- 第一项及第五项的经济困难证明免交条件。城乡低保证任一项可触发免交，第五项同时要求残疾证和适格居村委会出具的无固定生活来源证明 -/
def separateProofWaived (urbanMinimumAllowanceCertificate ruralMinimumAllowanceCertificate
    disabilityCertificate qualifyingNoFixedIncomeCertificate : Bool) : Bool :=
  urbanMinimumAllowanceCertificate || ruralMinimumAllowanceCertificate ||
    (disabilityCertificate && qualifyingNoFixedIncomeCertificate)

theorem certificateRoutes :
    separateProofWaived true false false false = true ∧
    separateProofWaived false true false false = true ∧
    separateProofWaived false false true false = false := by decide

example : separateProofWaived false false true true = true := by decide
example : separateProofWaived false false false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市法律援助条例»
