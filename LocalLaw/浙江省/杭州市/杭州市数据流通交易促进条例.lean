import Std

/- 《杭州市数据流通交易促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-23，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市数据流通交易促进条例»

/- 原文
第十一条　因合法处理行为对数据内容、数据价值产生实质性影响的，数据处理者对处理生成的数据和数据产品享有持有、使用、经营的权益。法律、法规另有规定或者当事人另有约定的除外。
在不损害公共利益和他人合法权益的前提下，数据处理者可以对依法收集的已合法公开的数据进行处理。
-/

/- 处理生成的数据和数据产品。合法处理对内容或价值有实质影响，且法律法规与当事人约定均无例外时，处理者享有持有、使用和经营权益 -/
def generatedRights (lawful contentImpact valueImpact legalException agreedException : Bool) : Bool :=
  lawful && (contentImpact || valueImpact) && !(legalException || agreedException)

theorem generatedRightsFromValue (contentImpact : Bool) :
    generatedRights true contentImpact true false false = true := by
  cases contentImpact <;> decide

example : generatedRights true true false false false = true := by decide
example : generatedRights true false false false false = false := by decide
example : generatedRights true true true false true = false := by decide

/- 原文
第十二条　受托处理数据的，数据处理者对受托处理的原始数据、处理过程中产生的中间数据和结果数据不享有使用、经营的权益。法律、法规另有规定或者与委托人另有约定的除外。
受托处理结束后，数据处理者应当按照约定或者根据委托人要求返还、删除数据。
-/

/- 受托处理结束后的数据处置。受托处理结束后，按约定或委托人要求返还、删除数据 -/
def entrustedDisposalRequired (ended byAgreement byPrincipalRequest : Bool) : Bool :=
  ended && (byAgreement || byPrincipalRequest)

theorem entrustedDisposalOnRequest (byAgreement : Bool) :
    entrustedDisposalRequired true byAgreement true = true := by
  cases byAgreement <;> decide

example : entrustedDisposalRequired true true false = true := by decide
example : entrustedDisposalRequired false true true = false := by decide
example : entrustedDisposalRequired true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市数据流通交易促进条例»
