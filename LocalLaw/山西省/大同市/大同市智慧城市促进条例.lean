import Std

/- 《大同市智慧城市促进条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
-/

namespace LocalLaw.«山西省».«大同市».«大同市智慧城市促进条例»

/- 原文
第十七条　市、县（区）人民政府应当以政府大数据平台建设为基础，完善政务部门数据共享开放机制，推进“互联网+政务服务”,促进部门间信息共享，形成全市统一的政府网站集约化门户，统一政务服务热线和在线办事平台，建立以城乡居民需求为中心的办事流程，实现政务服务一窗受理、一网通办。
-/

/- 市、县（区）人民政府推进互联网政务服务的服务渠道。本条要求形成全市统一政府网站集约化门户，并统一政务服务热线和在线办事平台。 -/
def unifiedServiceChannels (portal hotline onlinePlatform : Bool) : Bool :=
  portal && hotline && onlinePlatform

theorem onlinePlatformStillRequired (onlinePlatform : Bool) :
    unifiedServiceChannels true true onlinePlatform = onlinePlatform := by
  rfl

example : unifiedServiceChannels true true true = true := by decide
example : unifiedServiceChannels true false true = false := by decide

/- 原文
第三十六条　市、县（区）人民政府应当鼓励大型互联网企业和基础电信企业向小微企业和创业团队开放平台入口、数据信息、计算能力等资源，支持创新工场、创客空间、社会实验室、智慧小企业创业基地等众创空间发展，推动大众创业、万众创新。
-/

/- 市、县（区）人民政府鼓励企业开放创业资源。开放倡导所涉企业包括大型互联网企业和基础电信企业，受益主体包括小微企业和创业团队。 -/
def fallsWithinResourceOpeningEncouragement
    (largeInternet basicTelecom smallMicro startupTeam : Bool) : Bool :=
  (largeInternet || basicTelecom) && (smallMicro || startupTeam)

theorem beneficiaryAloneDoesNotQualifyProvider (smallMicro startupTeam : Bool) :
    fallsWithinResourceOpeningEncouragement false false smallMicro startupTeam = false := by
  rfl

example : fallsWithinResourceOpeningEncouragement false true false true = true := by decide
example : fallsWithinResourceOpeningEncouragement true false false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市智慧城市促进条例»
