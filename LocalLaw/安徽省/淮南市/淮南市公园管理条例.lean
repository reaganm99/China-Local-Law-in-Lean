import Std

/- 《淮南市公园管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2017-11-20，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市公园管理条例»

/- 原文
第二十二条　在公园开展体育健身、文化娱乐等活动应当在规定的区域进行，所产生的环境噪声不得超过区域环境噪声排放标准。
-/

/- 公园内体育健身、文化娱乐等活动的区域及噪声要求。活动须在规定区域内开展，且所产生的环境噪声不得高于该区域的排放标准。以同单位的自然数表示噪声和限值。 -/
def parkActivityComplies (inDesignatedArea : Bool) (noise regionalLimit : Nat) : Bool :=
  inDesignatedArea && decide (noise ≤ regionalLimit)

theorem parkActivityAtNoiseLimitRequiresDesignatedArea (inDesignatedArea : Bool)
    (regionalLimit : Nat) :
    parkActivityComplies inDesignatedArea regionalLimit regionalLimit = true ↔
      inDesignatedArea = true := by
  simp [parkActivityComplies]

example : parkActivityComplies true 60 60 = true := by decide
example : parkActivityComplies true 61 60 = false := by decide
example : parkActivityComplies false 59 60 = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市公园管理条例»
