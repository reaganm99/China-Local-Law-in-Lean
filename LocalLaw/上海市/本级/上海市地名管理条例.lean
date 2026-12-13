import Std

/- 《上海市地名管理条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128534c6c12ea
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
-/

namespace LocalLaw.«上海市».«本级».«上海市地名管理条例»

/- 原文
第二十一条　因自然变化消失的地名，由区、县地名办报市地名办注销；因区划调整、城市建设而消失的地名，由主管部门或者建设单位报区、县地名办注销，区、县地名办报市地名办备案。
被注销的地名一般不再用作新的同类地名。
-/

/- 全文。自然变化由区县报市注销；区划建设原因由主管部门或建设单位报区县注销并市备案。 -/
def placeNameCancellation21 (naturalDisappearance districtReportsCity constructionOrRedistricting sponsorReportsDistrict municipalFiling : Bool) : Bool := (naturalDisappearance && districtReportsCity) || (constructionOrRedistricting && sponsorReportsDistrict && municipalFiling)
theorem placeNameCancellation21Positive : placeNameCancellation21 false false true true true = true := rfl
example : placeNameCancellation21 false false true true true = true := rfl
example : placeNameCancellation21 false false true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市地名管理条例»
