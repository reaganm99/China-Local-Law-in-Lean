import Std

/- 《山西省哲学社会科学普及条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-03-22，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
-/

namespace LocalLaw.«山西省».«本级».«山西省哲学社会科学普及条例»

/- 原文
第二十二条　各级人民政府可以通过购买服务、项目补贴或者奖励等方式，支持社会组织和个人开展哲学社会科学普及活动。
鼓励社会组织和个人依法设立哲学社会科学普及基金会，或者依法采用捐赠、投资等形式支持哲学社会科学普及活动。
-/

/- 各级人民政府支持社会组织和个人开展哲学社会科学普及活动。对符合条款主体及活动范围的情形，购买服务、项目补贴和奖励是所列的可选支持方式 -/
inductive SupportRecipient
  | socialOrganization | individual | other
  deriving DecidableEq

inductive ListedSupportMethod
  | servicePurchase | projectSubsidy | award
  deriving DecidableEq

def listedGovernmentSupport (recipient : SupportRecipient) (outreach : Bool)
    (_method : ListedSupportMethod) : Bool :=
  match recipient with
  | .socialOrganization | .individual => outreach
  | .other => false

theorem listedSupportRequiresEligibleOutreach
    (recipient : SupportRecipient) (outreach : Bool) (method : ListedSupportMethod) :
    listedGovernmentSupport recipient outreach method = true ↔
      (recipient = .socialOrganization ∨ recipient = .individual) ∧ outreach = true := by
  cases recipient <;> cases outreach <;> cases method <;> decide

example : listedGovernmentSupport .individual true .award = true := by decide
example : listedGovernmentSupport .socialOrganization false .projectSubsidy = false := by decide
example : listedGovernmentSupport .other true .servicePurchase = false := by decide

/- 原文
第二十五条　哲学社会科学普及经费和捐赠款物应当专项使用，任何组织和个人不得侵占、截留、挪用。
-/

/- 哲学社会科学普及经费和捐赠款物。经费和捐赠款物须专项使用，并分别禁止侵占、截留和挪用 -/
def dedicatedFundUse (earmarked misappropriated withheld diverted : Bool) : Bool :=
  earmarked && !misappropriated && !withheld && !diverted

theorem fundUseRequirements (e m w d : Bool) :
    dedicatedFundUse e m w d = true ↔
      e = true ∧ m = false ∧ w = false ∧ d = false := by
  cases e <;> cases m <;> cases w <;> cases d <;> decide

example : dedicatedFundUse true false false false = true := by decide
example : dedicatedFundUse false false false false = false := by decide
example : dedicatedFundUse true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省哲学社会科学普及条例»
