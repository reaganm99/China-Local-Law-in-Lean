import Std

/- 《中山市前山河流域协同保护规定》
中山市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
-/

namespace LocalLaw.«广东省».«中山市».«中山市前山河流域协同保护规定»

/- 原文
第一条　前山河流经中山市和珠海市，为了加强前山河流域的跨区域协同保护，保护水资源，防治水污染，改善水生态，保障水安全，促进生态文明建设和经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的中的跨区域协同保护对象。规定以前山河流经中山市和珠海市为背景，旨在加强该流域的跨区域协同保护。 -/
inductive QianshanCity where
  | zhongshan | zhuhai
  deriving DecidableEq

def qianshanCrossCityPair (first second : QianshanCity) : Bool :=
  (decide (first = .zhongshan) && decide (second = .zhuhai)) ||
  (decide (first = .zhuhai) && decide (second = .zhongshan))

theorem qianshanPairEitherOrder (first second : QianshanCity) :
    qianshanCrossCityPair first second = qianshanCrossCityPair second first := by
  cases first <;> cases second <;> decide

example : qianshanCrossCityPair .zhongshan .zhuhai = true := by decide
example : qianshanCrossCityPair .zhongshan .zhongshan = false := by decide

end LocalLaw.«广东省».«中山市».«中山市前山河流域协同保护规定»
