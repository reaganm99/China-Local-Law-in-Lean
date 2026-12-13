import Std

/- 《郑州市城市房地产开发经营管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2009-11-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市房地产开发经营管理条例»

/- 原文
第十七条　商品房预售款应专款用于该预售项目的开发建设，并按工程进度使用。
-/

/- 商品房预售款的专项用途及进度。预售款限用于本预售项目开发建设并按工程进度使用 -/
def housingPresaleFundsEarmarked (commercialHousingPresaleFunds spentOnSameProject disbursementTracksProgress : Bool) : Bool :=
  commercialHousingPresaleFunds && spentOnSameProject && disbursementTracksProgress

theorem housingPresaleFundsEarmarkedBoundary :
    housingPresaleFundsEarmarked true true true = true ∧ housingPresaleFundsEarmarked true true false = false := by decide

example : housingPresaleFundsEarmarked true true true = true := by decide
example : housingPresaleFundsEarmarked true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城市房地产开发经营管理条例»
