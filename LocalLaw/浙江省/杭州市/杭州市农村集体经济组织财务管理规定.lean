import Std

/- 《杭州市农村集体经济组织财务管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2023-10-12，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市农村集体经济组织财务管理规定»

/- 原文
第十一条　农村集体经济组织的资金往来实行在线支付、转账结算的方式，按照国家有关规定可以使用现金的除外。
推行农村集体经济组织大额存款竞争性存放制度。农村集体经济组织可以委托区、县（市）农业农村主管部门或者乡镇人民政府、街道办事处组织公开招投标，确定存储本集体经济组织大额存款的商业银行。
大额存款标准由区、县（市）人民政府确定。
-/

/- 资金往来的结算方式。在线支付和转账结算属于通常方式，现金结算须符合国家规定的例外。 -/
inductive SettlementMethod where
  | online
  | transfer
  | cash
  | other

def settlementAllowed (method : SettlementMethod) (cashAllowedByNationalRules : Bool) : Bool :=
  by
    cases method
    · exact true
    · exact true
    · exact cashAllowedByNationalRules
    · exact false

theorem settlementMethodsAndCashException (exception : Bool) :
    settlementAllowed .online exception = true ∧
      settlementAllowed .transfer exception = true ∧
      (settlementAllowed .cash exception = true ↔ exception = true) :=
  ⟨rfl, rfl, Iff.rfl⟩

example : settlementAllowed .cash true = true := rfl
example : settlementAllowed .cash false = false := rfl

/- 原文
第十八条　推行农村集体经济组织会计委托代理制度。农村集体经济组织可以依法委托经批准设立从事会计代理记帐业务的中介机构代理会计业务，但不得改变其资产所有权、使用权、审批权和监督权。
乡镇人民政府，街道办事处依法委托经批准设立从事会计代理记帐业务的中介机构或者聘用会计人员为农村集体经济组织提供会计服务的，相关经费纳入同级财政予以保障，具体标准由区、县（市）人民政府依法确定，并建立动态调整机制。
-/

/- 农村集体经济组织委托代理会计业务。委托须依法进行，受托中介须经批准设立并从事会计代理记账，且须保留集体资产的所有权、使用权、审批权和监督权。 -/
structure AssetRightsPreservation where
  ownership : Bool
  use : Bool
  approval : Bool
  oversight : Bool

def accountingAgencyAllowed
    (lawfulEntrustment approvedBookkeepingAgency : Bool)
    (rights : AssetRightsPreservation) : Prop :=
  lawfulEntrustment = true ∧ approvedBookkeepingAgency = true ∧
    rights.ownership = true ∧ rights.use = true ∧
    rights.approval = true ∧ rights.oversight = true

theorem accountingAgencyPreservesAssetRights
    (lawful approved : Bool) (rights : AssetRightsPreservation)
    (allowed : accountingAgencyAllowed lawful approved rights) :
    rights.ownership = true ∧ rights.use = true ∧
      rights.approval = true ∧ rights.oversight = true :=
  allowed.2.2

example : accountingAgencyAllowed true true ⟨true, true, true, true⟩ := by
  unfold accountingAgencyAllowed
  decide

example : ¬ accountingAgencyAllowed true true ⟨true, true, true, false⟩ := by
  unfold accountingAgencyAllowed
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市农村集体经济组织财务管理规定»
