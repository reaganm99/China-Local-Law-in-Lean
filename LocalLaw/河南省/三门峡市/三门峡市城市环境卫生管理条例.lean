import Std

/- 《三门峡市城市环境卫生管理条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市城市环境卫生管理条例»

/- 原文
第十四条　环境卫生行政主管部门应当对环境卫生责任区和责任人制度的实施情况进行指导、监督、检查，监督、检查情况应当向社会公布。
-/

/- 监督与检查情况公开。环境卫生主管部门应当公开环境卫生责任区和责任人制度实施的监督及检查情况。 -/
def article14PublicationRequired (coveredSystem supervisionResults inspectionResults : Bool) : Bool :=
  coveredSystem && (supervisionResults || inspectionResults)

theorem inspectionResultsRequirePublication (supervisionResults : Bool) :
    article14PublicationRequired true supervisionResults true = true := by
  cases supervisionResults <;> decide

example : article14PublicationRequired true true false = true := by decide
example : article14PublicationRequired false true true = false := by decide

/- 原文
第十七条　城市道路、广场、商场、公园、会展中心、车站、码头等公共场所的公共厕所应当免费使用。
公共厕所应当设置统一的明显标志，由专人管理，按时冲刷、清掏，定期消毒，保持内外整洁、设施完好。
公共厕所使用人应当自觉维护公共厕所的清洁卫生，爱护公共卫生设施。
提倡、鼓励和支持沿街单位内部厕所对外开放使用。
-/

/- 第一款。公共场所的公共厕所应当免费使用。 -/
def article17FreeUseCompliant (publicVenue publicToilet chargesForUse : Bool) : Bool :=
  !(publicVenue && publicToilet && chargesForUse)

theorem chargingAtPublicToiletViolatesFreeUse :
    article17FreeUseCompliant true true true = false := by decide

example : article17FreeUseCompliant true true false = true := by decide
example : article17FreeUseCompliant true false true = true := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市城市环境卫生管理条例»
