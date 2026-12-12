import Std

/- 《新疆维吾尔自治区红十字会条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2023-11-27
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区红十字会条例»

/- 原文
第十二条　县级以上红十字会开展公开募捐，应当依法向同级民政部门申领公开募捐资格证书、制定募捐方案，并在开展募捐活动前报同级民政部门备案。
县级以上红十字会可以授权红十字会基层组织协助开展募捐和接受捐赠工作。
县级以上红十字会应当充分、高效使用捐赠财产，开展人道救助工作所产生的实际成本，可以通过捐赠协议、公告等方式向捐赠人事前明示，按照有关规定据实列支。
-/

/- 县级以上红十字会公开募捐。公开募捐须具备同级民政部门的资格证书、募捐方案和活动前同级备案。 -/
def publicFundraisingReady (certificateFromPeerCivilAffairs plan priorFilingWithPeerCivilAffairs : Bool) : Bool :=
  certificateFromPeerCivilAffairs && plan && priorFilingWithPeerCivilAffairs

theorem publicFundraisingRequiresPriorFiling (certificate plan : Bool) :
    publicFundraisingReady certificate plan false = false := by
  cases certificate <;> cases plan <;> decide

example : publicFundraisingReady true true true = true := by decide
example : publicFundraisingReady true true false = false := by decide

/- 原文
第十三条　县级以上红十字会应当建立健全财务管理制度，将财政拨款资金和社会捐赠资金、会员会费等分别设置专项账户核算管理，专款专用。
县级以上红十字会应当依法依规对财产的收入和使用情况进行监督，及时向社会公布，并依法接受审计等部门监督和社会监督；红十字会接受社会捐赠及其使用情况，还应当依法接受民政部门的监督。
-/

/- 县级以上红十字会专项账户。财政拨款、社会捐赠与会员会费须分别设置专项账户核算管理，并专款专用。 -/
def specialAccountCompliance (fiscalDonationSeparate fiscalDuesSeparate donationDuesSeparate dedicatedUse : Bool) : Bool :=
  fiscalDonationSeparate && fiscalDuesSeparate && donationDuesSeparate && dedicatedUse

theorem separateAccountsRequireDedicatedUse :
    specialAccountCompliance true true true false = false := by decide

example : specialAccountCompliance true true true true = true := by decide
example : specialAccountCompliance true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区红十字会条例»
