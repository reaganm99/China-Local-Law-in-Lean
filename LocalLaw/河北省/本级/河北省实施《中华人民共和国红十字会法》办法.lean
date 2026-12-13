import Std

/- 《河北省实施《中华人民共和国红十字会法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2018-07-27，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国红十字会法》办法»

/- 原文
第九条　红十字会应当将财政拨款资金和社会捐赠资金分开管理。
红十字会使用捐赠资金开展人道救助工作所产生的实际成本，可以从捐赠资金中按照有关规定据实列支。
-/

/- 捐赠资金列支。使用捐赠资金开展人道救助所产生的实际成本，可以按有关规定从捐赠资金据实列支 -/
def canChargeDonationFunds
    (usesDonationsForHumanitarianAid actualCost compliantAccounting : Bool) : Bool :=
  usesDonationsForHumanitarianAid && actualCost && compliantAccounting

theorem donationCostAllowedWhenQualified :
    canChargeDonationFunds true true true = true := by decide

example : canChargeDonationFunds true false true = false := by decide
example : canChargeDonationFunds true true false = false := by decide

/- 原文
第十一条　红十字会依法接受自然人、法人以及其他组织捐赠的款物，应当向捐赠人开具由财政部门统一监（印）制的公益事业捐赠票据。捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。
-/

/- 匿名捐赠或放弃票据的记录义务。红十字会依法接受捐赠款物时，捐赠人匿名或者放弃接受票据的，应做好相关记录 -/
def mustRecordDonation (lawfullyAccepted anonymous waivedReceipt : Bool) : Bool :=
  lawfullyAccepted && (anonymous || waivedReceipt)

theorem recordsRequiredForAnonymousOrWaivedReceipt
    (anonymous waivedReceipt : Bool) (h : (anonymous || waivedReceipt) = true) :
    mustRecordDonation true anonymous waivedReceipt = true := by
  simpa [mustRecordDonation] using h

example : mustRecordDonation true true false = true := by decide
example : mustRecordDonation true false true = true := by decide
example : mustRecordDonation true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国红十字会法》办法»
