import Std

/- 《上海市单用途预付消费卡管理规定》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
-/

namespace LocalLaw.«上海市».«本级».«上海市单用途预付消费卡管理规定»

/- 原文
第二十二条　经营者提供的格式条款或者发布的通知、声明、店堂告示、消费者须知等，不得包含概不退款、记名单用途卡不予补办、经营者有权单方变更合同实质性内容、解释权归经营者以及其他排除或者限制消费者权利、减轻或者免除经营者责任、加重消费者责任等不公平、不合理的规定。
格式条款、通知、声明、店堂告示、消费者须知等包含前款所列内容的，其内容无效。
-/

/- 全文。预付消费格式条款或告示含法定不公平内容的，该内容无效。 -/
def prepaidUnfairTermInvalid22 (operatorTermsOrNotice noRefund noReplacementForRegisteredCard unilateralMaterialChange exclusiveInterpretation otherUnfairBurden : Bool) : Bool := operatorTermsOrNotice && (noRefund || noReplacementForRegisteredCard || unilateralMaterialChange || exclusiveInterpretation || otherUnfairBurden)
theorem prepaidUnfairTermInvalid22Positive : prepaidUnfairTermInvalid22 true false false false true false = true := rfl
example : prepaidUnfairTermInvalid22 true false false false true false = true := rfl
example : prepaidUnfairTermInvalid22 false false false false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市单用途预付消费卡管理规定»
