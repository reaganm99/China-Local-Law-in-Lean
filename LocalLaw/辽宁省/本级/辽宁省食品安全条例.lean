import Std

/- 《辽宁省食品安全条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省食品安全条例»

/- 原文
第二十四条　销售进口食品、食品添加剂的食品经营者应当查验所经营的进口食品、食品添加剂的入境货物检验检疫证明，核对产品名称、规格、数量、生产日期或者生产批号等内容与入境货物检验检疫证明是否一致。
-/

/- 进口食品和食品添加剂经营者的证明查验及所列字段核对。查验证明并核对名称、规格、数量以及生产日期或生产批号 -/
def importDocumentCheck
    (certificateChecked nameMatches specMatches qtyMatches dateMatches batchMatches : Bool) :
    Bool :=
  (dateMatches || batchMatches) && certificateChecked &&
    nameMatches && specMatches && qtyMatches

theorem dateOrBatchNeeded (checked name spec qty : Bool) :
    importDocumentCheck checked name spec qty false false = false := rfl

example : importDocumentCheck true true true true false true = true := rfl
example : importDocumentCheck false true true true true false = false := rfl

/- 原文
第七十九条　市场监督管理部门发现已取得许可证或者登记备案卡的食品小作坊、小餐饮、小食杂店、食品摊贩，不符合许可或者登记备案条件的，应当责令限期整改；拒不改正或者整改后仍达不到规定条件的，由原发证部门吊销许可证或者注销登记备案卡。
-/

/- 已取得许可或备案的列举经营主体及后续整改处置。发现不符合条件时责令限期整改，拒不改正或整改后仍不符合条件时由原发证部门吊销或注销 -/
def rectificationRequired (coveredBusiness hasLicenseOrCard deficient : Bool) : Bool :=
  coveredBusiness && hasLicenseOrCard && deficient

def cancellationTrigger (coveredBusiness hasLicenseOrCard deficient
    refused stillDeficientAfterRectification : Bool) : Bool :=
  (refused || stillDeficientAfterRectification) &&
    rectificationRequired coveredBusiness hasLicenseOrCard deficient

theorem curedDeficiencyDoesNotTriggerCancellation (covered licensed deficient : Bool) :
    cancellationTrigger covered licensed deficient false false = false := rfl

example : cancellationTrigger true true true false true = true := rfl
example : cancellationTrigger true false true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省食品安全条例»
