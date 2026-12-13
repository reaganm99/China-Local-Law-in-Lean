import Std

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2015-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区国有土地上房屋征收与补偿条例»

/- 原文
第十六条　设区的市人民政府确定由市辖区人民政府作出房屋征收决定的，市辖区人民政府在作出房屋征收决定前，应当将社会稳定风险评估报告、征收补偿方案、补偿资金和产权调换房源落实情况等相关资料报设区的市人民政府后，方可作出征收决定。
-/

/- 由市辖区作出征收决定时的事前报送。在设区的市确定由市辖区作出征收决定的情形下，所列相关资料应在决定作出前报送。 -/
def listedReportsFiledBeforeDecision
    (riskAssessment compensationPlan funds exchangeHousing : Bool) : Bool :=
  riskAssessment && compensationPlan && funds && exchangeHousing

theorem missingResourceReportPrecludesDecision
    (riskAssessment compensationPlan funds : Bool) :
    listedReportsFiledBeforeDecision riskAssessment compensationPlan funds false = false := by
  cases riskAssessment <;> cases compensationPlan <;> cases funds <;> decide

example : listedReportsFiledBeforeDecision true true true true = true := rfl
example : listedReportsFiledBeforeDecision true true false true = false := rfl

/- 原文
第二十五条　被征收房屋的性质和面积以房屋权属证书标明的为准；被征收房屋没有房屋权属证书的，以房屋登记簿的记载为准。房屋权属证书与房屋登记簿的记载不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。
房屋征收范围内未经产权登记的房屋，应当由设区的市人民政府、旗县级人民政府组织住房和城乡建设、规划、国土资源等有关部门依法进行调查、认定和处理。对违法建筑和超过批准期限的临时建筑，不予补偿。
-/

/- 房屋性质和面积依据。无权属证书时采用登记簿记载。权属证书与登记簿冲突时，如无证据证明登记簿确有错误，采用登记簿。 -/
inductive PropertyRecordBasis where
  | ownershipCertificate
  | register
  | investigate
  | resolveRegisterError
  deriving DecidableEq

def propertyRecordBasis
    (certificate register disagree registerErrorProved : Bool) : PropertyRecordBasis :=
  match certificate, register with
  | false, false => .investigate
  | false, true => .register
  | true, false => .ownershipCertificate
  | true, true =>
      if disagree then
        if registerErrorProved then .resolveRegisterError else .register
      else .ownershipCertificate

theorem unrebuttedRegisterControlsConflict :
    propertyRecordBasis true true true false = .register := rfl

example : propertyRecordBasis false true false false = .register := rfl
example : propertyRecordBasis true true true true ≠ .register := by decide

/- 原文
第二十八条　被征收房屋属于公有住房，公有住房承租人符合房改政策的，可以按照房改政策购买被征收房屋，设区的市人民政府、旗县级人民政府应当对其按照被征收人予以补偿。
-/

/- 符合房改政策的公有住房承租人。被征收房屋为公有住房且承租人符合房改政策时，承租人可以按该政策购买，并应按被征收人获得补偿。 -/
def qualifiesForPublicTenantTreatment
    (publicHousing eligibleTenant : Bool) : Bool :=
  publicHousing && eligibleTenant

theorem housingReformEligibilityNeedsPublicHousing (eligibleTenant : Bool) :
    qualifiesForPublicTenantTreatment false eligibleTenant = false := rfl

example : qualifiesForPublicTenantTreatment true true = true := rfl
example : qualifiesForPublicTenantTreatment true false = false := rfl

/- 原文
第三十条　被征收人住宅房屋建筑面积低于五十平方米，且在本市(镇)只有该套住房的，产权调换面积不得低于五十平方米，五十平方米以内不找差价；选择货币补偿的，最低补偿金额不得低于房地产价格评估机构确定的类似新建商品住宅市场价格平均售价购买五十平方米住宅的金额。
-/

/- 唯一小面积住宅的最低补偿。适用对象的建筑面积须严格小于五十平方米，且为其在本市镇唯一住房。选择货币补偿时，最低金额为评估单价乘五十平方米。面积输入单位为百分之一平方米，价格和补偿金额使用同一货币单位。 -/
def minimumCashForSmallSoleHome
    (areaInHundredths unitPricePerSquareMetre : Nat) (soleHome : Bool) : Option Nat :=
  if areaInHundredths < 5000 && soleHome then some (50 * unitPricePerSquareMetre)
  else none

theorem exactlyFiftyOutsideMinimum (price : Nat) :
    minimumCashForSmallSoleHome 5000 price true = none := rfl

example : minimumCashForSmallSoleHome 4999 3000 true = some 150000 := rfl
example : minimumCashForSmallSoleHome 4999 3000 false = none := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区国有土地上房屋征收与补偿条例»
