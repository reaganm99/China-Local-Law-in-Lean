import Std

/- 《白山市杨靖宇将军殉国地保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-09-03
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
-/

namespace LocalLaw.«吉林省».«白山市».«白山市杨靖宇将军殉国地保护条例»

/- 原文
第二十条　在保证杨靖宇将军等抗联遗址安全和不破坏历史风貌的前提下，可以依法有效整合东北抗联遗址资源，并利用遗址资源发展文化事业、红色旅游业。
-/

/- 全文。遗址资源整合与利用须符合法律规定，并以保证遗址安全、不破坏历史风貌为前提 -/
def Art20ResourceUse (lawful siteSafe preservesAppearance : Bool) : Bool :=
  lawful && siteSafe && preservesAppearance

theorem resourceUseMeetsConditions (lawful siteSafe preservesAppearance : Bool)
    (hl : lawful = true) (hs : siteSafe = true) (hp : preservesAppearance = true) :
    Art20ResourceUse lawful siteSafe preservesAppearance = true := by
  simp [Art20ResourceUse, hl, hs, hp]

example : Art20ResourceUse true true true = true := by decide
example : Art20ResourceUse true true false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市杨靖宇将军殉国地保护条例»
