import Std

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例»

/- 原文
第十一条　登记证和备案卡应当记载经营者姓名、性别、生产经营项目、生产经营地址、有效期、编号、监督管理机构、监督管理人员、投诉举报电话以及发证日期和发证部门等内容。登记证的有效期限为三年，备案卡的有效期限为一年。
任何单位和个人不得伪造、变造、冒用、出租、出借或者以其他形式转让登记证或者备案卡。
核发登记证、备案卡不得收取任何费用。
-/

/- 证卡期限及核发费用。登记证有效期三年，备案卡有效期一年，核发不得收费。 -/
inductive StallCredential where
  | registration
  | filing

def credentialTerm : StallCredential → Nat
  | .registration => 3
  | .filing => 1

def compliantIssue (credential : StallCredential) (years fee : Nat) : Prop :=
  years = credentialTerm credential ∧ fee = 0

theorem filingCardHasOneYearAndNoIssueFee (years fee : Nat)
    (h : compliantIssue .filing years fee) : years = 1 ∧ fee = 0 := h

example : compliantIssue .registration 3 0 := by unfold compliantIssue; decide
example : ¬ compliantIssue .filing 1 1 := by unfold compliantIssue; decide

/- 原文
第二十三条　食品小作坊应当建立批发记录台帐，如实记录批发食品的名称、规格、数量、购货者名称及联系方式、销售日期等内容，或者保留载有相关信息的销售票据。记录、票据的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
-/

/- 批发记录及保存期限。如实留存批发台账或含相关信息的销售票据；明确保质期的至少保存至期满后六个月，否则至少保存二年。 -/
def wholesaleRecordCompliant (ledgerComplete receiptComplete : Bool)
    (monthsToExpiry : Option Nat) (retainedMonths : Nat) : Prop :=
  (ledgerComplete = true ∨ receiptComplete = true) ∧
    (match monthsToExpiry with
     | some months => months + 6
     | none => 24) ≤ retainedMonths

theorem retentionWithoutSpecifiedShelfLife (ledger receipt : Bool) (retained : Nat)
    (h : wholesaleRecordCompliant ledger receipt none retained) : 24 ≤ retained :=
  h.2

example : wholesaleRecordCompliant false true (some 8) 14 := by
  unfold wholesaleRecordCompliant
  decide

example : ¬ wholesaleRecordCompliant true false none 23 := by
  unfold wholesaleRecordCompliant
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例»
