import Std

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
江苏省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
-/

namespace LocalLaw.«江苏省».«本级».«江苏省推进长三角区域社会保障卡居民服务一卡通规定»

/- 原文
第十条　社会保障卡可以作为办理公共服务、政务服务以及住宿登记等事项的有效身份凭证，法律、行政法规另有规定的除外。
-/

/- 社会保障卡作为身份凭证。公共服务、政务服务及住宿登记等事项原则上可使用社会保障卡作为有效身份凭证，法律或行政法规另有规定时，排除本条的一般许可。 -/
inductive IdentityUse where
  | publicService | governmentService | lodgingRegistration | otherListedMatter | outsideScope

def cardCredentialAllowed (matter : IdentityUse) (otherwiseProvided : Bool) : Bool :=
  match matter with
  | .outsideScope => false
  | _ => !otherwiseProvided

theorem governmentServiceCredentialUnlessOtherwiseProvided (otherwiseProvided : Bool) :
    cardCredentialAllowed .governmentService otherwiseProvided = true ↔
      otherwiseProvided = false := by
  cases otherwiseProvided <;> decide

example : cardCredentialAllowed .lodgingRegistration false = true := by decide
example : cardCredentialAllowed .governmentService true = false := by decide
example : cardCredentialAllowed .outsideScope false = false := by decide

/- 原文
第十三条　长三角区域社会保障卡持卡人可以凭已加载交通功能的社会保障卡，乘坐公共汽车、电车、轨道交通、轮渡等公共交通工具。
-/

/- 公共交通用卡。长三角区域社会保障卡持卡人可以凭已加载交通功能的卡乘坐公共交通工具。 -/
def canUseCardForPublicTransit (regionalCardholder transitEnabled : Bool) : Bool :=
  regionalCardholder && transitEnabled

theorem transitFunctionRequired (regionalCardholder : Bool) :
    canUseCardForPublicTransit regionalCardholder false = false := by
  cases regionalCardholder <;> decide

example : canUseCardForPublicTransit true true = true := by decide
example : canUseCardForPublicTransit true false = false := by decide
example : canUseCardForPublicTransit false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省推进长三角区域社会保障卡居民服务一卡通规定»
