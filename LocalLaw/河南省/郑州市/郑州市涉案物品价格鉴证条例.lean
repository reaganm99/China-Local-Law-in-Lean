import Std

/- 《郑州市涉案物品价格鉴证条例》
郑州市人民代表大会常务委员会 · 索引公布日 2002-08-22
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市涉案物品价格鉴证条例»

/- 原文
第十四条　涉案物品价格鉴证机构和价格鉴证人员，对出具的涉案物品价格鉴证结论的合法性、正确性和公正性负责。对在业务活动中取得和了解的资料，负责保守秘密。
-/

/- 全文。鉴证机构及人员对结论合法正确公正负责，并忠实保密。 -/
def valuationDuties14 (agency appraiser lawful correct fair confidential : Bool) : Bool := (agency || appraiser) && lawful && correct && fair && confidential
theorem valuationDuties14Positive : valuationDuties14 false true true true true true = true := rfl
example : valuationDuties14 false true true true true true = true := rfl
example : valuationDuties14 false true true true true false = false := rfl

/- 原文
第十六条　涉案物品价格鉴证机构依法作出的价格鉴证结论，是司法机关、行政执法机关、仲裁机构办理案件的证据。
-/

/- 全文。鉴证机构依法作出的结论可作为司法、执法和仲裁办案证据。 -/
def valuationEvidence16 (legalValuation issuedByValuationAgency judicial administrativeEnforcement arbitration : Bool) : Bool := legalValuation && issuedByValuationAgency && (judicial || administrativeEnforcement || arbitration)
theorem valuationEvidence16Positive : valuationEvidence16 true true false false true = true := rfl
example : valuationEvidence16 true true false false true = true := rfl
example : valuationEvidence16 false true true true true = false := rfl

end LocalLaw.«河南省».«郑州市».«郑州市涉案物品价格鉴证条例»
