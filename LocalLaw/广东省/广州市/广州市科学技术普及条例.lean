import Std

/- 《广州市科学技术普及条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
-/

namespace LocalLaw.«广东省».«广州市».«广州市科学技术普及条例»

/- 原文
第二十八条　每年五月第三个星期六为本市“科技开放日”。政府投资建设的科普基地，高等学校、科研机构、企业和其他组织具有科普功能、非涉密的实验室、陈列室等场所、设施，在开放日应当向公众免费开放。
-/

/- 科技开放日和免费范围。五月第三个星期六为开放日，政府投建科普基地及具科普功能非涉密场所设施免费开放。 -/
def scienceOpenDay (month saturdayOrdinal : Nat) : Bool := (month == 5) && (saturdayOrdinal == 3)
def scienceFreeAccessRequired (openDay governmentFundedScienceBase publicEducationFunction nonSecret : Bool) : Bool :=
  openDay && (governmentFundedScienceBase || (publicEducationFunction && nonSecret))
theorem scienceOpenDayFreeAccessIff (governmentFundedScienceBase publicEducationFunction nonSecret : Bool) :
    scienceFreeAccessRequired true governmentFundedScienceBase publicEducationFunction nonSecret = true ↔
    governmentFundedScienceBase = true ∨ (publicEducationFunction = true ∧ nonSecret = true) := by
  simp [scienceFreeAccessRequired, Bool.and_eq_true, Bool.or_eq_true]
example : scienceFreeAccessRequired (scienceOpenDay 5 3) false true true = true := by decide
example : scienceFreeAccessRequired (scienceOpenDay 5 2) true true true = false := by decide

end LocalLaw.«广东省».«广州市».«广州市科学技术普及条例»
