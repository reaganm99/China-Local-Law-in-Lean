import Std

/- 《张掖市社会信用体系建设促进条例》
张掖市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖市社会信用体系建设促进条例»

/- 原文
第三十五条　任何组织和个人不得实施以下行为：
（一）越权查询社会信用信息；
（二）窃取、篡改、虚构、隐匿、违规删除社会信用信息；
（三）泄露未经授权公开的社会信用信息；
（四）泄露涉及国家秘密、商业秘密、个人隐私的社会信用信息；
（五）违反国家规定获取或者出售社会信用信息；
（六）法律、法规和国家规定禁止的其他行为。
-/

/- 信用信息披露禁止情形。禁止泄露未经授权公开的信息及涉及国家秘密、商业秘密或个人隐私的信用信息。 -/
def creditDisclosureProhibited (unauthorized nationalSecret tradeSecret personalPrivacy : Bool) : Bool :=
  unauthorized || nationalSecret || tradeSecret || personalPrivacy

theorem creditDisclosureProhibitedCases : creditDisclosureProhibited false false false true = true ∧ creditDisclosureProhibited false false false false = false := by decide

example : creditDisclosureProhibited false false false true = true := by decide
example : creditDisclosureProhibited false false false false = false := by decide

/- 原文
第五十三条　公共信用信息管理部门、信用服务机构以及其他企业事业单位等在社会信用信息采集、归集、披露、使用等过程中侵犯信用主体合法权益的，依法承担民事责任。
-/

/- 社会信用信息处理中侵权的民事责任。所列主体在社会信用信息处理过程中侵犯信用主体合法权益的，依法承担民事责任。 -/
def creditCivilLiability (coveredActor creditProcessing rightsViolated : Bool) : Bool :=
  coveredActor && creditProcessing && rightsViolated

theorem creditCivilLiabilityCases : creditCivilLiability true true true = true ∧ creditCivilLiability true true false = false := by decide

example : creditCivilLiability true true true = true := by decide
example : creditCivilLiability true true false = false := by decide

end LocalLaw.«甘肃省».«张掖市».«张掖市社会信用体系建设促进条例»
