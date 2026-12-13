import Std

/- 《山西省五台山文化景观保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-06-26
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
-/

namespace LocalLaw.«山西省».«本级».«山西省五台山文化景观保护条例»

/- 原文
第十七条　文物的保护和管理应当严格按照有关法律、法规进行；对未核定公布为文物保护单位的不可移动文物，由五台县人民政府、繁峙县人民政府、五台山管委会划定必要的保护范围，制定相应的保护措施，并公告施行。
-/

/- 未核定公布为保护单位的不可移动文物。主管机关须划定必要保护范围、制定相应措施并公告施行 -/
def unlistedSiteDutiesMet (immovable listed scopeSet measuresSet announced : Bool) : Bool :=
  !(immovable && !listed) || (scopeSet && measuresSet && announced)

theorem designationWithoutAnnouncementFails :
    unlistedSiteDutiesMet true false true true false = false := by decide

example : unlistedSiteDutiesMet true false true true true = true := by decide
example : unlistedSiteDutiesMet true false false true true = false := by decide
example : unlistedSiteDutiesMet true true false false false = true := by decide

/- 原文
第三十一条　五台山文化景观保护范围内产生的污水、废气，应当实现达标排放；生活垃圾应当按照国家和本省有关规定分类投放，并进行回收利用、资源化利用或者无害化处理，属于危险废物的，按照危险废物处理。
-/

/- 保护范围内非危险生活垃圾。按规定分类投放，并在回收利用、资源化利用、无害化处理三类方式中至少采取一种 -/
def ordinaryHouseholdWasteDutiesMet
    (sorted recycled resourceRecovered harmlesslyTreated : Bool) : Bool :=
  sorted && (recycled || resourceRecovered || harmlesslyTreated)

theorem sortingAloneInsufficient :
    ordinaryHouseholdWasteDutiesMet true false false false = false := by decide

example : ordinaryHouseholdWasteDutiesMet true false true false = true := by decide
example : ordinaryHouseholdWasteDutiesMet true false false true = true := by decide
example : ordinaryHouseholdWasteDutiesMet false true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省五台山文化景观保护条例»
