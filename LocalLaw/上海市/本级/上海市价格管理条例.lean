import Std

/- 《上海市价格管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285cc89f1c03
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
-/

namespace LocalLaw.«上海市».«本级».«上海市价格管理条例»

/- 原文
第四条　上海市物价局（以下简称市物价局）是本市的价格行政主管部门，负责本市的价格平衡工作，统一组织实施本市的价格管理和监督工作。
区、县人民政府价格行政主管部门受市物价局的业务指导，负责本行政区域内的价格监督管理工作。
市和区、县物价检查所是同级价格主管部门的监督检查机构，依法行使价格监督检查和处理价格违法行为的职责。
-/

/- 第四条，价格主管部门和检查所职责。区县价格主管部门负责本区域监督管理，市和区县检查所依法进行价格监督检查和处理价格违法行为。 -/
inductive PriceAuthority where
  | cityBureau | districtDepartment | cityInspectionOffice | districtInspectionOffice
  deriving DecidableEq

inductive PriceFunction where
  | administer | inspect | handleViolation
  deriving DecidableEq

def performsPriceFunction (actor : PriceAuthority) (role : PriceFunction)
    (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction && match actor, role with
  | .cityBureau, .administer | .districtDepartment, .administer => true
  | .cityInspectionOffice, .inspect | .cityInspectionOffice, .handleViolation
  | .districtInspectionOffice, .inspect | .districtInspectionOffice, .handleViolation => true
  | _, _ => false

theorem districtManagementIsTerritorial (withinJurisdiction : Bool) :
    performsPriceFunction .districtDepartment .administer withinJurisdiction =
      withinJurisdiction := by
  cases withinJurisdiction <;> rfl

example : performsPriceFunction .districtInspectionOffice .handleViolation true = true := by decide
example : performsPriceFunction .districtDepartment .administer false = false := by decide

/- 原文
第三十四条　本条例第三十三条所称情节严重，是指下列情形之一：
（一）违法金额在二十万元以上或者违法所得在二万元以上的；
（二）因价格违法行为受行政处罚未满一年又发生同类价格违法行为的；
（三）伪造、涂改、销毁账册等价格资料或者阻碍、抗拒价格监督检查的；
（四）给国家、消费者造成重大经济损失或者严重后果的。
-/

/- 第三十四条，情节严重的认定。按元计金额，以是否距既往价格违法行政处罚未满一年为输入。各项择一认定情节严重。 -/
def seriousPriceViolation (illegalAmount illegalProceeds : Nat)
    (priorPricePenaltyWithinYear repeatedSameViolation alteredPriceRecords
      obstructedInspection majorEconomicLoss seriousConsequence : Bool) : Bool :=
  decide (200000 ≤ illegalAmount) || decide (20000 ≤ illegalProceeds) ||
    (priorPricePenaltyWithinYear && repeatedSameViolation) ||
    alteredPriceRecords || obstructedInspection || majorEconomicLoss || seriousConsequence

theorem illegalAmountThresholdSuffices :
    seriousPriceViolation 200000 0 false false false false false false = true := by decide

example : seriousPriceViolation 199999 19999 false false false false false false = false := by decide
example : seriousPriceViolation 0 20000 false false false false false false = true := by decide
example : seriousPriceViolation 0 0 true false false false false false = false := by decide

end LocalLaw.«上海市».«本级».«上海市价格管理条例»


/- 《上海市价格管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285cc89f1c03
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
-/

namespace LocalLaw.«上海市».«本级».«上海市价格管理条例».Extra7

/- 原文
第七条　行业协会或者行业价格协调组织接受价格主管部门的指导、监督或者委托，配合价格主管部门依法做好本行业的价格协调和监督工作。
-/

/- 全文。行业组织受价格机关指导监督或委托，配合行业价格协调监督。 -/
def industryPriceCoordination7 (industryAssociation priceCoordinationOrganization guidance supervision entrustment supportsCoordination : Bool) : Bool := (industryAssociation || priceCoordinationOrganization) && (guidance || supervision || entrustment) && supportsCoordination
theorem industryPriceCoordination7Positive : industryPriceCoordination7 false true true false false true = true := rfl
example : industryPriceCoordination7 false true true false false true = true := rfl
example : industryPriceCoordination7 false true false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市价格管理条例».Extra7
