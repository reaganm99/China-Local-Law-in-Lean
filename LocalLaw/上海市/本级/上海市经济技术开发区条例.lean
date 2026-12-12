import Std

/- 《上海市经济技术开发区条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f478cb3491
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
-/

namespace LocalLaw.«上海市».«上海市经济技术开发区条例»

/- 原文
第十二条　外商投资企业应在中国人民银行批准的金融机构开立帐户。如需在国外或港澳地区的金融机构开立帐户的，应事先经国家外汇管理部门批准。
-/

/- 开发区外商投资企业的金融机构开户。普通开户须选择中国人民银行批准的金融机构；需在国外或港澳地区开户时，须事先取得国家外汇管理部门批准。 -/
def meetsAccountOpeningRequirement
    (foreignOrHongKongMacau institutionApproved priorExchangeApproval : Bool) : Bool :=
  if foreignOrHongKongMacau then priorExchangeApproval else institutionApproved

theorem institutionApprovalCannotReplacePriorApproval (institutionApproved : Bool) :
    meetsAccountOpeningRequirement true institutionApproved false = false := by rfl

example : meetsAccountOpeningRequirement true false true = true := by decide
example : meetsAccountOpeningRequirement false false true = false := by decide

/- 原文
第二十六条　开发区内可以建立保税仓库，为开发区内外的企业提供服务。经国家主管部门批准，还可以建立转口型保税仓库和保税加工区。
-/

/- 开发区保税仓库和保税加工区的设立。开发区内可以建立普通保税仓库；建立转口型保税仓库或保税加工区还须国家主管部门批准。 -/
inductive BondedFacility where
  | warehouse
  | reexportWarehouse
  | processingZone

def mayEstablishBondedFacility
    (inDevelopmentZone nationalApproval : Bool) (facility : BondedFacility) : Bool :=
  inDevelopmentZone && (match facility with
    | .warehouse => true
    | .reexportWarehouse | .processingZone => nationalApproval)

theorem processingZoneRequiresNationalApproval :
    mayEstablishBondedFacility true false .warehouse = true ∧
    mayEstablishBondedFacility true false .processingZone = false := by decide

example : mayEstablishBondedFacility true true .reexportWarehouse = true := by decide
example : mayEstablishBondedFacility false true .warehouse = false := by decide

end LocalLaw.«上海市».«上海市经济技术开发区条例»
