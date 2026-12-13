import Std

/- 《临沂市蒙山保护条例》
临沂市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市蒙山保护条例»

/- 原文
第三条　蒙山保护范围包括自然保护区、风景名胜区和其他区域。
自然保护区为特殊保护管理区域，省人民政府批准的蒙山风景名胜区为重点保护区，自然保护区、风景名胜区以外的其他区域为一般保护区。
-/

/- 保护分区。以已认定的自然保护区和经省人民政府批准的蒙山风景名胜区为界，两个区域之外属于一般保护区 -/
def isGeneralZone (natureReserve approvedScenicArea : Bool) : Bool :=
  !natureReserve && !approvedScenicArea

theorem reserveNotGeneral (approvedScenicArea : Bool) :
    isGeneralZone true approvedScenicArea = false := by rfl

example : isGeneralZone false false = true := by decide
example : isGeneralZone false true = false := by decide

/- 原文
第二十六条　蒙山保护范围内，严格限制使用剧毒、高毒、高残留农药，不得随意丢弃盛装农药的容器、包装物、过期报废农药和不可降解的农用薄膜，防止农业面源污染。
-/

/- 农用薄膜处置。蒙山保护范围内不得随意丢弃不可降解农用薄膜 -/
def prohibitedFilmDiscard (inProtectionArea nondegradable indiscriminateDiscard : Bool) : Bool :=
  inProtectionArea && nondegradable && indiscriminateDiscard

theorem nondegradableFilmDiscard : prohibitedFilmDiscard true true true = true := by decide

example : prohibitedFilmDiscard true true true = true := by decide
example : prohibitedFilmDiscard true true false = false := by decide

/- 原文
第三十六条　重点保护区内交通、服务等经营单位和个人，应当在指定地点和划定范围进行经营活动，不得欺诈和误导游客，不得有围追兜售、强买强卖、非法揽客等扰乱景区秩序的行为。
-/

/- 重点保护区经营地点。重点保护区内交通、服务等经营单位和个人应在指定地点及划定范围内经营 -/
def satisfiesOperatingLocation (atDesignatedSite withinDelimitedArea : Bool) : Bool :=
  atDesignatedSite && withinDelimitedArea

theorem designatedLocationRequired (withinDelimitedArea : Bool) :
    satisfiesOperatingLocation false withinDelimitedArea = false := by rfl

example : satisfiesOperatingLocation true true = true := by decide
example : satisfiesOperatingLocation true false = false := by decide

/- 原文
第三十八条　风景名胜区主管部门应当对重点保护区的规划实施情况、资源保护状况等进行监督检查和评估，对发现的问题，应当及时纠正、处理。
-/

/- 重点保护区监督检查后的处理。风景名胜区主管部门应对发现的问题及时纠正、处理 -/
def satisfiesProblemResponse (problemFound timelyCorrection timelyHandling : Bool) : Bool :=
  !problemFound || (timelyCorrection && timelyHandling)

theorem processingAlsoRequired : satisfiesProblemResponse true true false = false := by decide

example : satisfiesProblemResponse true true true = true := by decide
example : satisfiesProblemResponse true false true = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市蒙山保护条例»
