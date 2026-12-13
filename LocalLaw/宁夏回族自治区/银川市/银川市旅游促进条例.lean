import Std

/- 《银川市旅游促进条例》
银川市人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-09-28
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市旅游促进条例»

/- 原文
第二十三条　旅游经营者有权拒绝下列行为：
1.  强行推销商品、乱收费、乱罚款和各种摊派；
（二）无合法证件人员的检查。
-/

/- 全文。旅游经营者可拒绝强行推销、乱收费罚款、摊派及无合法证件检查。 -/
def tourOperatorRightToRefuse23 (tourOperator forcedSale arbitraryFee arbitraryFine forcedApportionment inspection lackingCredential : Bool) : Bool := tourOperator && (forcedSale || arbitraryFee || arbitraryFine || forcedApportionment || (inspection && lackingCredential))
theorem tourOperatorRightToRefuse23Positive : tourOperatorRightToRefuse23 true false false false false true true = true := rfl
example : tourOperatorRightToRefuse23 true false false false false true true = true := rfl
example : tourOperatorRightToRefuse23 true false false false false true false = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市旅游促进条例»
