import Std

/- 《衢州市矛盾纠纷预防和多元化解条例》
衢州市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市矛盾纠纷预防和多元化解条例»

/- 原文
第十一条　各级人民政府及有关部门应当依法及时、准确地公开政府信息，对重大政策、突发事件等进行针对性、权威性的解读和宣传，发现引发或者可能引发矛盾纠纷的虚假或者不完整、不准确信息的，应当发布准确的政府信息予以澄清。
-/

/- 政府信息澄清。将存在真实性、完整性或准确性问题且已引发或可能引发纠纷的信息纳入澄清规则 -/
def clarificationRequired (discovered falseInfo incomplete inaccurate
    actualDispute potentialDispute : Bool) : Bool :=
  discovered && (falseInfo || incomplete || inaccurate) && (actualDispute || potentialDispute)

theorem potentialDisputeFromIncompleteInformation :
    clarificationRequired true false true false false true = true := by decide

example : clarificationRequired true false false true true false = true := by decide
example : clarificationRequired true false true false false false = false := by decide

/- 原文
第二十一条　当事人可以通过县（市、区）社会治安综合治理机构和乡（镇）、街道矛盾纠纷受理平台提出矛盾纠纷化解申请，也可以向有关单位直接提出。
县（市、区）社会治安综合治理机构和乡（镇）、街道矛盾纠纷受理平台或者有关单位接到申请后，应当告知当事人相关矛盾纠纷化解方式的成本和风险，引导其选择成本较低、对抗性较弱、有利于修复关系的方式化解矛盾纠纷。
-/

/- 接收化解申请后的告知。受理平台、县级综合治理机构或有关单位接到申请后，应告知成本和风险 -/
inductive DisputeApplicationRecipient where
  | countyGovernance | localPlatform | relevantUnit | other

def applicationNoticeRequired (recipient : DisputeApplicationRecipient) (received : Bool) : Bool :=
  match recipient with
  | .countyGovernance | .localPlatform | .relevantUnit => received
  | .other => false

def applicationNoticeSatisfied (recipient : DisputeApplicationRecipient)
    (received costDisclosed riskDisclosed : Bool) : Bool :=
  !applicationNoticeRequired recipient received || (costDisclosed && riskDisclosed)

theorem directRecipientOwesNotice (cost risk : Bool) :
    applicationNoticeSatisfied .relevantUnit true cost risk = (cost && risk) := rfl

example : applicationNoticeSatisfied .localPlatform true true true = true := by decide
example : applicationNoticeSatisfied .countyGovernance true true false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市矛盾纠纷预防和多元化解条例»
