import Std

/- 《江苏省企业技术进步条例》
江苏省人民代表大会常务委员会 · 索引公布日 2014-07-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
-/

namespace LocalLaw.«江苏省».«本级».«江苏省企业技术进步条例»

/- 原文
第十九条　企业独自设立或者联合建立的研究开发机构，被国家、省认定为企业技术中心、工程技术研究中心或者工程中心的，可以按照规定向有关部门申请资金支持和奖励。
-/

/- 研发机构资金支持和奖励申请。企业独设或联建的研发机构经国家或省认定为列举中心之一，可以按规定申请。 -/
inductive Article19Formation where
  | soleEnterprise | jointEnterprise | other

inductive Article19RecognizingAuthority where
  | national | provincial | other

inductive Article19Center where
  | enterpriseTechnology | engineeringResearch | engineering | other

def Article19MayApply (formation : Article19Formation)
    (authority : Article19RecognizingAuthority) (center : Article19Center) : Bool :=
  match formation, authority, center with
  | .other, _, _ | _, .other, _ | _, _, .other => false
  | _, _, _ => true

theorem jointProvincialEngineeringCenterMayApply :
    Article19MayApply .jointEnterprise .provincial .engineering = true := rfl

example : Article19MayApply .soleEnterprise .national .enterpriseTechnology = true := rfl
example : Article19MayApply .jointEnterprise .other .engineeringResearch = false := rfl

/- 原文
第二十一条　支持企业推广和应用新技术、新产品、新工艺，对重点示范应用工程项目给予奖励和补助。
纳入政府采购目录的重点推广应用的新技术、新产品，其性能、技术等指标能够满足政府采购需求的，政府采购应当优先购买；首次投放市场的，政府采购应当率先购买。
-/

/- 政府采购优先和率先购买。目录中的重点推广新技术或新产品满足采购需求时应优先购买，且首次投放市场时应率先购买。 -/
def Article21PriorityPurchase (listed promotedNewTechnologyOrProduct meetsDemand : Bool) : Bool :=
  listed && promotedNewTechnologyOrProduct && meetsDemand

def Article21FirstPurchase (listed promotedNewTechnologyOrProduct meetsDemand firstMarketEntry : Bool) : Bool :=
  Article21PriorityPurchase listed promotedNewTechnologyOrProduct meetsDemand && firstMarketEntry

theorem firstMarketEntryTriggersBothPurchasingDuties :
    Article21PriorityPurchase true true true = true ∧
      Article21FirstPurchase true true true true = true := by decide

example : Article21PriorityPurchase true true true = true := rfl
example : Article21FirstPurchase true true true false = false := rfl
example : Article21FirstPurchase true true false true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省企业技术进步条例»
