import Std

/- 《重庆市慈善条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-07-22，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
-/

namespace LocalLaw.«重庆市».«重庆市慈善条例»

/- 原文
第十条　慈善组织通过互联网开展公开募捐的，应当在国务院民政部门指定的信息平台发布公开募捐信息，并可以同时在其网站、移动客户端等网络平台发布公开募捐信息。
鼓励慈善组织运用大数据、云计算、区块链等技术，创新慈善活动载体，开发网络慈善项目，增强慈善募捐能力。
市、区县（自治县）民政部门应当依法加强对慈善组织利用互联网平台发布公开募捐信息的监督管理。
-/

/- 互联网公开募捐信息发布。必须在指定平台发布，同时可在组织自己的网站或客户端等发布。 -/
def onlinePublication (designatedPlatform _ownPlatform : Bool) : Bool :=
  designatedPlatform
theorem ownPlatformInsufficient : onlinePublication false true = false := rfl
example : onlinePublication true false = true := by decide
example : onlinePublication false false = false := by decide

/- 原文
第十四条　慈善组织应当按照募捐方案或者捐赠协议依法使用捐赠财产。
慈善组织确需变更募捐方案规定的捐赠财产用途的，应当报民政部门备案。
慈善组织确需变更捐赠协议约定的捐赠财产用途的，应当事先征得捐赠人的同意；无法联系到捐赠人的，应当将变更捐赠财产用途等信息在全国慈善信息公开平台上公告，公告时间不得少于六十日。捐赠财产有保质期限要求的，视情况缩短公告时间。
-/

/- 确需变更捐赠财产用途。募捐方案变更须备案。协议变更须事先取得同意，无法联系时须在全国平台公告至少六十日，有保质期限要求时可视情况缩短。 -/
def planChange (filed : Bool) : Bool := filed

def agreementChange (priorConsent unreachable nationalNotice shortenedForShelfLife : Bool)
    (days : Nat) : Bool :=
  priorConsent || (unreachable && nationalNotice &&
    (decide (60 ≤ days) || shortenedForShelfLife))
theorem ordinaryNoticeThreshold (days : Nat) :
    agreementChange false true true false days = decide (60 ≤ days) := by
  simp [agreementChange]
example : agreementChange false true true false 60 = true := by decide
example : agreementChange false true true false 59 = false := by decide
example : agreementChange false true true true 45 = true := by decide

/- 原文
第十六条　慈善组织应当合理设计慈善项目，科学控制运行成本，优化管理和监督流程。对已完成的慈善项目可以委托第三方专业机构或者自行组织开展项目评估，评估结果应当在慈善组织年度工作报告中载明，并向社会公开。
民政部门可以对前款规定的慈善项目开展评估。
-/

/- 已完成慈善项目的评估结果。可以委托第三方或自行评估。评估结果应载入年度工作报告并向社会公开。 -/
def assessmentDisclosure (assessed annualReport publicDisclosure : Bool) : Bool :=
  !assessed || (annualReport && publicDisclosure)
theorem reportAloneInsufficient :
    assessmentDisclosure true true false = false := rfl
example : assessmentDisclosure true true true = true := by decide
example : assessmentDisclosure true false true = false := by decide
example : assessmentDisclosure false false false = true := by decide

/- 原文
第十九条　慈善组织应当在全国慈善信息公开平台依法公布基本信息、年度工作报告和财务会计报告、公开募捐情况、慈善项目有关情况、慈善信托有关情况、重大资产变动及投资、重大交换交易及资金往来、关联交易行为以及法律法规要求公开的其他信息。信息公开不得侵犯国家秘密、商业秘密和个人隐私。具有公开募捐资格的慈善组织的财务会计报告须经审计。
具有公开募捐资格的慈善组织应当通过全国慈善信息公开平台定期向社会公开募捐情况和慈善项目实施情况。
-/

/- 公开募捐资格组织的附加披露事项。具有公开募捐资格的慈善组织须审计财务会计报告，并通过全国平台定期公开募捐和项目实施情况。 -/
def additionalDisclosure (qualified audited fundraisingUpdates projectUpdates : Bool) : Bool :=
  !qualified || (audited && fundraisingUpdates && projectUpdates)
theorem qualifiedDisclosureRequirements (fundraising projects : Bool) :
    additionalDisclosure true true fundraising projects = (fundraising && projects) := rfl
example : additionalDisclosure true true true true = true := by decide
example : additionalDisclosure true false true true = false := by decide

/- 原文
第二十五条　经受益人同意，捐赠人对其捐赠的慈善项目可以冠名纪念，法律法规规定需要批准的，适用其规定。
捐赠人可以与受益人、接受捐赠的慈善组织等依法签订书面协议，对冠名捐赠的设立和取消条件、方式、期限等作出约定。
-/

/- 冠名纪念的同意和审批。受益人同意是冠名纪念的条件，法律法规规定须批准时还应获批准。 -/
def commemorativeNaming (consent approvalRequired approved : Bool) : Bool :=
  consent && (!approvalRequired || approved)
theorem approvalWhenRequired (approved : Bool) :
    commemorativeNaming true true approved = approved := rfl
example : commemorativeNaming true false false = true := by decide
example : commemorativeNaming false true true = false := by decide

end LocalLaw.«重庆市».«重庆市慈善条例»
