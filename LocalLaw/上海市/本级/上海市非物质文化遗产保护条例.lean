import Std

/- 《上海市非物质文化遗产保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2015-12-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
-/

namespace LocalLaw.«上海市».«本级».«上海市非物质文化遗产保护条例»

/- 原文
第二十七条　基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。
-/

/- 全文。非遗所生著作权、商标及其他知识产权依法保护。 -/
def heritageIntellectualProperty27 (derivedFromIntangibleHeritage copyright trademark otherIntellectualProperty legallyProtected : Bool) : Bool := derivedFromIntangibleHeritage && (copyright || trademark || otherIntellectualProperty) && legallyProtected
theorem heritageIntellectualProperty27Positive : heritageIntellectualProperty27 true false true false true = true := rfl
example : heritageIntellectualProperty27 true false true false true = true := rfl
example : heritageIntellectualProperty27 false false true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市非物质文化遗产保护条例»
