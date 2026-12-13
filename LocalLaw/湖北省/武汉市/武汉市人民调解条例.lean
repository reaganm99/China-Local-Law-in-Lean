import Std

/- 《武汉市人民调解条例》
武汉市人民代表大会常务委员会 · 索引公布日 2008-12-27，施行日 2009-02-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市人民调解条例»

/- 原文
第一条　为了规范和加强人民调解工作，及时化解民间纠纷，促进社会和谐稳定，根据宪法和有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。规范并加强工作、及时化解民间纠纷、促进社会和谐稳定。 -/
def isMediationPurpose (purpose : Nat) : Bool := purpose == 1 || purpose == 2 || purpose == 3
theorem isMediationPurposeRule : isMediationPurpose 2 = true := by rfl
example : isMediationPurpose 3 = true := by decide
example : isMediationPurpose 4 = false := by decide

/- 原文
第二十条　人民调解委员会受理调解公民之间、公民与法人和其他社会组织之间的下列民间纠纷：
（一）婚姻、家庭、邻里纠纷；
（二）人身侵权、损害赔偿、债权债务纠纷；
（三）土地承包、生产经营纠纷；
（四）劳动争议纠纷；
（五）涉及民事权利义务的其他纠纷。
-/

/- 纠纷受理的正面范围。须符合条文列明的当事人范围和纠纷类型。 -/
def withinMediationScope (eligibleParties civilDispute : Bool) : Bool := eligibleParties && civilDispute
theorem withinMediationScopeRule : withinMediationScope true false = false := by rfl
example : withinMediationScope true true = true := by decide
example : withinMediationScope true false = false := by decide

/- 原文
第二十一条　人民调解委员会不得受理调解下列纠纷：
（一）法律、法规规定只能由专门机关管辖处理的，或者是法律、法规禁止采用民间调解方式解决的；
（二）人民法院、公安机关或者其他行政机关已经受理或者解决的。
-/

/- 不予受理。专属管辖、法定禁用民间调解或指定机关已受理或解决，任一即不得受理。 -/
def barredFromMediation (exclusive prohibited alreadyHandled : Bool) : Bool := exclusive || prohibited || alreadyHandled
theorem barredFromMediationRule : barredFromMediation false false true = true := by rfl
example : barredFromMediation false true false = true := by decide
example : barredFromMediation false false false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市人民调解条例»
