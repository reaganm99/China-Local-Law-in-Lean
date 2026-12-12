import Std

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2023-12-26，施行日 2023-12-26
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例»

/- 原文
第十二条　自治州和有关县（市）人民政府及其有关部门应当建立阿图什无花果品牌运营管理制度，完善品牌培育、推介、保护机制，依法保护阿图什无花果地理标志保护产品，加强阿图什无花果区域公用品牌建设，引导和扶持生产经营主体培育企业品牌和产品品牌，对获得国内外有机标准、全球良好农业规范GAP标准、区域公用品牌等认证的阿图什无花果生产经营主体，给予补助或者奖励。
-/

/- 认证补助或奖励。相关人民政府及其部门对获列明认证的阿图什无花果生产经营主体给予补助或奖励 -/
def owesCertifiedProducerSupport
    (figOperator organic gap regionalBrand otherRecognized : Bool) : Bool :=
  figOperator && (organic || gap || regionalBrand || otherRecognized)

theorem gapCertificationTriggersSupport (organic regionalBrand otherRecognized : Bool) :
    owesCertifiedProducerSupport true organic true regionalBrand otherRecognized = true := by
  cases organic <;> rfl

example : owesCertifiedProducerSupport true false false true false = true := by decide
example : owesCertifiedProducerSupport true false false false false = false := by decide

/- 原文
第十八条　自治州和有关县（市）人民政府应当将促进阿图什无花果产业发展经费列入财政预算，加大资本引入，统筹利用相关资金，支持无花果产业发展。
鼓励金融机构在信贷、投资等方面对无花果生产经营主体给予支持，鼓励保险机构根据无花果产业发展需要开发保险品种，扩大无花果产业保险覆盖面。
-/

/- 第一款政府财政安排。自治州和有关县（市）人民政府须将产业发展经费列入财政预算，加大资本引入并统筹利用相关资金 -/
def satisfiesFigFundingDuties
    (autonomousPrefecture relevantCountyOrCity budgeted capitalIncreased fundsCoordinated : Bool) : Bool :=
  !(autonomousPrefecture || relevantCountyOrCity) ||
    (budgeted && capitalIncreased && fundsCoordinated)

theorem coveredBudgetRequiresAppropriation (capitalIncreased fundsCoordinated : Bool) :
    satisfiesFigFundingDuties true false false capitalIncreased fundsCoordinated = false := by
  rfl

example : satisfiesFigFundingDuties false true true true true = true := by decide
example : satisfiesFigFundingDuties false true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例»
