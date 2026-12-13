import Std

/- 《蚌埠市公共资源交易监督管理条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市公共资源交易监督管理条例»

/- 原文
第十九条　公共资源交易综合监督管理部门、有关行业主管部门、监察机关、公安机关、审计机关应当加强协调配合，做好违法违规线索排查工作，依法查处专业陪标、操纵投标或者出借资质等违法违规行为。
-/

/- 列明机关协同排查。列明机关应协调配合排查违法违规线索。 -/
def meetsClueReviewRequirement (listedAgency coordinates screensClues : Bool) : Bool :=
  !listedAgency || (coordinates && screensClues)

theorem uncoordinatedReviewFails (screensClues : Bool) :
    meetsClueReviewRequirement true false screensClues = false := rfl

example : meetsClueReviewRequirement true true true = true := by decide
example : meetsClueReviewRequirement true true false = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市公共资源交易监督管理条例»
