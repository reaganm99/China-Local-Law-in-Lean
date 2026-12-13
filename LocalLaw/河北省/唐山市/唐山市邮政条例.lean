import Std

/- 《唐山市邮政条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市邮政条例»

/- 原文
第十九条　快递企业投递快件，应当告知收件人当面验收；收件人不能当面验收的，可以指定代收人验收。收件人或者收件人指定的代收人不能当面验收快件的，经营快递业务的企业应当与用户另行约定投递方式和确认收到快件方式。快递企业未经用户同意，不得代为确认收到快件或者将快件投递到智能快件箱、快递服务站等快递末端服务设施。
快件外包装完好的，收件人或指定代收人可以签字确认或者采用其他易于辨认、保存的明示方式确认收到快件。投递的快件注明为易碎品及外包装出现明显破损的，企业应当告知收件人先验收内件再签收。企业与寄件人另有约定的除外。
-/

/- 未经同意的确认和末端投递。快递企业未经用户同意不得代为确认收到快件或将快件投递到末端服务设施 -/
inductive DeliveryAction where
  | confirmReceiptOnBehalf
  | deliverToTerminalFacility
  deriving DecidableEq

def deliveryActionProhibited (consent : Bool) (_action : DeliveryAction) : Bool :=
  !consent

theorem noConsentProhibitsBothDeliveryActions :
    deliveryActionProhibited false .confirmReceiptOnBehalf = true ∧
      deliveryActionProhibited false .deliverToTerminalFacility = true := by decide

example : deliveryActionProhibited false .deliverToTerminalFacility = true := rfl
example : deliveryActionProhibited true .confirmReceiptOnBehalf = false := rfl

/- 原文
第三十一条　未经邮政管理部门批准，邮政企业停止办理或者限制办理普遍服务业务，或者撤销提供邮政普遍服务的邮政营业场所的，依照《中华人民共和国邮政法》第六十八条予以处罚。
-/

/- 未经批准改变普遍服务。未经邮政管理部门批准，停止或限制普遍服务业务或撤销提供普遍服务的营业场所的，依邮政法第六十八条处罚 -/
def triggersUniversalServicePenalty (approved stopped restricted closed : Bool) : Bool :=
  !approved && (stopped || restricted || closed)

theorem unapprovedRestrictionOrClosureTriggersPenalty (restricted closed : Bool)
    (h : restricted = true ∨ closed = true) :
    triggersUniversalServicePenalty false false restricted closed = true := by
  rcases h with rfl | rfl
  · rfl
  · cases restricted <;> rfl

example : triggersUniversalServicePenalty false false true false = true := rfl
example : triggersUniversalServicePenalty true true false true = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市邮政条例»


/- 《唐山市邮政条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市邮政条例».Extra25

/- 原文
第二十五条　本条例第十条、第十一条关于邮政企业安全生产和收寄实名制度、收寄验视制度的规定，适用于快递企业。
-/

/- 快递企业义务扩展。邮政企业安全生产、实名收寄和验视规定适用于快递企业。 -/
inductive PostalRule where
  | workSafety | realNameAcceptance | acceptanceInspection | other
  deriving DecidableEq
def postalRuleExtendsToExpress (expressEnterprise : Bool) (rule : PostalRule) : Bool :=
  expressEnterprise && (rule != .other)
theorem expressEnterpriseRuleExtension :
    postalRuleExtendsToExpress true .workSafety = true ∧
    postalRuleExtendsToExpress true .realNameAcceptance = true ∧
    postalRuleExtendsToExpress true .acceptanceInspection = true := by decide
example : postalRuleExtendsToExpress true .workSafety = true := by decide
example : postalRuleExtendsToExpress true .other = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市邮政条例».Extra25
