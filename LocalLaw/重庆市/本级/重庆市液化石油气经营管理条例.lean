import Std

/- 《重庆市液化石油气经营管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
-/

namespace LocalLaw.«重庆市».«本级».«重庆市液化石油气经营管理条例»

/- 原文
第四十一条　本条例自2007年2月1日起施行。
-/

/- 施行日。条文本身载明2007年2月1日起施行，归档版题录另列修正日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def lpgOrdinanceOriginalCommencement (day : Nat) : Bool := decide (20070201 ≤ day)
theorem lpgOrdinanceOriginalCommencementBoundary : lpgOrdinanceOriginalCommencement 20070201 = true ∧ lpgOrdinanceOriginalCommencement 20070131 = false := by decide
example : lpgOrdinanceOriginalCommencement 20070201 = true := by decide
example : lpgOrdinanceOriginalCommencement 20070131 = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市液化石油气经营管理条例»
