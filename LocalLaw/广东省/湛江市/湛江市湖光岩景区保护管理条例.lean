import Std

/- 《湛江市湖光岩景区保护管理条例》
湛江市人民代表大会常务委员会 · 索引公布日 2019-03-28，施行日 2019-03-28
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市湖光岩景区保护管理条例»

/- 原文
第十二条　根据湖光岩景区总体规划，按照资源价值等级大小以及保护利用程度，湖光岩景区划分为一级保护区、二级保护区、三级保护区。
-/

/- 景区保护分级。依总体规划设一级、二级和三级保护区。 -/
inductive Article12ProtectionLevel where
  | first | second | third
  deriving DecidableEq

theorem a12_firstAndThirdDistinct :
    Article12ProtectionLevel.first ≠ Article12ProtectionLevel.third := by decide

example : Article12ProtectionLevel.first = Article12ProtectionLevel.first := by decide
example : Article12ProtectionLevel.second ≠ Article12ProtectionLevel.third := by decide

/- 原文
第十五条　三级保护区是除一级、二级保护区以外的区域，是湖光岩景区重要的环境背景区。
三级保护区内禁止下列行为：
（一）开山、采石、开矿;
（二）开荒、围垦；
（三）新建、维修加固坟墓和立碑；
（四）在景物或者设施上刻划、涂污；\
（五）乱扔垃圾；\
（六）捕捉、伤害野生动物；
（七）其他破坏、影响生态和景观的活动。
-/

/- 三级保护区禁止乱扔垃圾。三级保护区内乱扔垃圾属于禁止行为。 -/
def article15Applies (thirdZone littering : Bool) : Bool :=
  thirdZone && littering

theorem a15_litteringProhibited (thirdZone littering : Bool) (h_thirdZone : thirdZone = true) (h_littering : littering = true) :
    article15Applies thirdZone littering = true := by
  simp [article15Applies, h_thirdZone, h_littering]

example : article15Applies true true = true := by decide
example : article15Applies false true = false := by decide

/- 原文
第十七条　在湖光岩景区内从事本条例禁止范围以外的建设活动，应当经景区管理机构审核后，依照有关法律、法规的规定办理审批手续。
-/

/- 非禁止建设的审批程序。景区内非禁止建设活动须经管理机构审核并依法办结审批。 -/
def article17Applies (reviewed legallyApproved : Bool) : Bool :=
  reviewed && legallyApproved

theorem a17_constructionApproval (reviewed legallyApproved : Bool) (h_reviewed : reviewed = true) (h_legallyApproved : legallyApproved = true) :
    article17Applies reviewed legallyApproved = true := by
  simp [article17Applies, h_reviewed, h_legallyApproved]

example : article17Applies true true = true := by decide
example : article17Applies false true = false := by decide

/- 原文
第四十三条　本条例规定由有关行政主管部门实施的行政处罚，有关行政主管部门可以依法委托景区管理机构实施。
-/

/- 行政处罚委托。由行政主管部门实施的行政处罚可以依法委托景区管理机构实施。 -/
def article43Applies (assignedToAdministration delegatedLawfully toScenicAuthority : Bool) : Bool :=
  assignedToAdministration && delegatedLawfully && toScenicAuthority

theorem a43_penaltyDelegation (assignedToAdministration delegatedLawfully toScenicAuthority : Bool) (h_assignedToAdministration : assignedToAdministration = true) (h_delegatedLawfully : delegatedLawfully = true) (h_toScenicAuthority : toScenicAuthority = true) :
    article43Applies assignedToAdministration delegatedLawfully toScenicAuthority = true := by
  simp [article43Applies, h_assignedToAdministration, h_delegatedLawfully, h_toScenicAuthority]

example : article43Applies true true true = true := by decide
example : article43Applies true false true = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市湖光岩景区保护管理条例»
