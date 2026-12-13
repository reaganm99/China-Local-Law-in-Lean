import Std

/- 《武汉市中小学校安全条例》
武汉市人民代表大会常务委员会 · 索引公布日 2011-08-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市中小学校安全条例»

/- 原文
第十二条　文化部门应当依法禁止在学校周边二百米范围内设立互联网上网服务营业场所、营业性歌舞娱乐场所。
-/

/- 学校周边设立营业场所限制。文化部门依法禁止学校周边二百米范围内设立上网服务营业场所或营业性歌舞娱乐场所 -/
def schoolVicinityBusinessBanned (listedCommercialVenue : Bool) (distanceMeters : Nat) : Bool :=
  listedCommercialVenue && decide (distanceMeters ≤ 200)

theorem schoolBusinessBoundary :
    schoolVicinityBusinessBanned true 200 = true ∧ schoolVicinityBusinessBanned true 201 = false := by decide

example : schoolVicinityBusinessBanned true 199 = true := by decide
example : schoolVicinityBusinessBanned false 199 = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市中小学校安全条例»
