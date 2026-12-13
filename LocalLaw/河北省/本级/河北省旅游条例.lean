import Std

/- 《河北省旅游条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281edc3b603e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
-/

namespace LocalLaw.«河北省».«本级».«河北省旅游条例»

/- 原文
第二十六条　旅游者与旅游经营者发生争议或者认为其合法权益受到侵害时，可以通过下列途径解决:
（一）双方协商；
（二）向消费者协会、旅游投诉受理机构或者有关调解组织申请调解；
（三）向旅游、工商行政、价格和公安等主管部门投诉；
（四）旅游合同中约定有仲裁条款或者有书面仲裁协议的，提请仲裁机构仲裁；
（五）向人民法院提起诉讼。
-/

/- 旅游争议的仲裁途径。发生争议或旅游者认为权益受到侵害时，合同仲裁条款或者书面仲裁协议任一存在即可满足该条所列仲裁条件。 -/
def tourismArbitrationAvailable (dispute claimedInfringement
    contractClause writtenAgreement : Bool) : Bool :=
  (dispute || claimedInfringement) && (contractClause || writtenAgreement)

theorem writtenAgreementSufficesForDispute (contractClause : Bool) :
    tourismArbitrationAvailable true false contractClause true = true := by
  simp [tourismArbitrationAvailable]

example : tourismArbitrationAvailable false true true false = true := by decide
example : tourismArbitrationAvailable true true false false = false := by decide
example : tourismArbitrationAvailable false false true true = false := by decide

/- 原文
第二十九条　旅游者在接受旅行社提供服务过程中，由于其他旅游经营者原因致使合法权益受到损害，有下列情形之一，旅行社应当先行赔偿旅游者的损失，经协商可以当场处理的除外：
（一）旅行社安排的住宿，因住宿经营者原因低于合同约定等级档次的；
（二）旅行社安排的交通工具，因交通运输经营者原因低于合同约定等级档次的；
（三）旅行社安排的景区，因景区原因不能游览的；
（四）旅行社安排的餐饮，因餐饮经营者原因造成质价不符的；
（五）在与旅行社书面合同约定的购物场所购买的是假冒、不合格、过期、变质商品的。
-/

/- 旅行社先行赔偿及当场处理例外。接受旅行社服务期间因其他旅游经营者原因受损，且属于所列五类情形之一的，旅行社应先行赔偿，经协商可当场处理的除外。 -/
def travelAgencyAdvanceCompensation (receivingService harmedByOtherOperator
    lodgingBelowContract transportBelowContract scenicSiteUnavailable
    mealValueMismatch defectiveGoodsAtAgreedShop negotiableOnSite : Bool) : Bool :=
  receivingService && harmedByOtherOperator &&
    (lodgingBelowContract || transportBelowContract || scenicSiteUnavailable ||
      mealValueMismatch || defectiveGoodsAtAgreedShop) && !negotiableOnSite

theorem negotiatedImmediateResolutionExcepts (lodging transport scenic meal shopping : Bool) :
    travelAgencyAdvanceCompensation true true lodging transport scenic meal shopping true =
      false := by
  simp [travelAgencyAdvanceCompensation]

example : travelAgencyAdvanceCompensation true true false true false false false false =
    true := by decide
example : travelAgencyAdvanceCompensation true true false true false false false true =
    false := by decide
example : travelAgencyAdvanceCompensation true false true false false false false false =
    false := by decide

end LocalLaw.«河北省».«本级».«河北省旅游条例»
