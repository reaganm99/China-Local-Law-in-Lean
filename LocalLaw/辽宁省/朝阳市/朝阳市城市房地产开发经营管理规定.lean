import Std

/- 《朝阳市城市房地产开发经营管理规定》
朝阳市人民代表大会常务委员会 · 索引公布日 2021-07-01，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市城市房地产开发经营管理规定»

/- 原文
第十一条　房地产开发企业应当在申请施工许可前依法足额缴纳城市基础设施配套费；拒不缴纳的，由相关行政主管部门依法列入失信名单，通过“信用中国”公示系统向社会公示。
-/

/- 申请施工许可前缴纳城市基础设施配套费。仅编码前段缴费义务，以同一货币单位的自然数及可排序时间表示足额与先后。 -/
def feePaidBeforeApplication (owed paid paymentTime applicationTime : Nat) : Prop :=
  owed ≤ paid ∧ paymentTime < applicationTime

theorem sameTimePaymentInsufficient (owed paid time : Nat) :
    ¬ feePaidBeforeApplication owed paid time time := by
  intro h
  exact (Nat.lt_irrefl time) h.2

example : feePaidBeforeApplication 100 100 3 4 := by unfold feePaidBeforeApplication; decide
example : ¬ feePaidBeforeApplication 100 99 3 4 := by unfold feePaidBeforeApplication; decide

/- 原文
第十五条　实行房屋网签合同备案制度。住房和城乡建设行政主管部门应当完善网签备案系统，房屋交易当事人和房屋未经核验或者不具备交易条件的，不得网上录入交易合同。
开发建设项目涉及征收回迁或者代建保障性住房的，在办理房屋网签备案前，征收回迁安置等有关部门应当将回迁安置及代建保障性住房等具体情况书面通知住房和城乡建设行政主管部门。
房屋网签备案信息应当与法院、自然资源、金融、税务、公安、公积金等部门及银行业金融机构共享。
-/

/- 房屋交易合同网上录入。仅编码第一款录入门槛。交易当事人和房屋均经核验，并具备交易条件，才通过本款门槛。 -/
def onlineEntryGate (partiesVerified propertyVerified tradeEligible : Bool) : Bool :=
  partiesVerified && propertyVerified && tradeEligible

theorem propertyVerificationNecessary (partiesVerified tradeEligible : Bool) :
    onlineEntryGate partiesVerified false tradeEligible = false := by
  simp [onlineEntryGate]

example : onlineEntryGate true true true = true := rfl
example : onlineEntryGate true false true = false := rfl

end LocalLaw.«辽宁省».«朝阳市».«朝阳市城市房地产开发经营管理规定»
