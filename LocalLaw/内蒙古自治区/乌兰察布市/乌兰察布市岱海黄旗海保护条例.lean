import Std

/- 《乌兰察布市岱海黄旗海保护条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市岱海黄旗海保护条例»

/- 原文
第十六条　两湖保护主管机构应当会同市人民政府生态环境主管部门，加强湖泊水质状况监测，监测结果及时报告当地人民政府，对发现的问题应当及时治理。
-/

/- 两湖湖泊水质监测。监测结果须及时报告，发现问题须及时治理 -/
def monitoringFollowup (resultAvailable problemFound timelyReport timelyRemediation : Bool) : Bool :=
  (!resultAvailable || timelyReport) && (!problemFound || timelyRemediation)

theorem reportAndRemediateWhenBothTriggered (reported remedied : Bool) :
    monitoringFollowup true true reported remedied = (reported && remedied) := rfl

example : monitoringFollowup true false true false = true := by decide
example : monitoringFollowup true true true false = false := by decide

/- 原文
第十九条　两湖保护主管机构应当在两湖流域划定禁采区，经市人民政府批准后实施，在禁采区禁止采砂石、取土。
-/

/- 两湖流域禁采区。市政府批准后实施禁采区，区内禁止采砂石和取土 -/
def extractionProhibited (designated approved sandOrGravel soil : Bool) : Bool :=
  designated && approved && (sandOrGravel || soil)

theorem approvedZoneProhibitsSoilRemoval (sandOrGravel : Bool) :
    extractionProhibited true true sandOrGravel true = true := by
  cases sandOrGravel <;> decide

example : extractionProhibited true true true false = true := by decide
example : extractionProhibited true false false true = false := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市岱海黄旗海保护条例»


/- 《乌兰察布市岱海黄旗海保护条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市岱海黄旗海保护条例».Extra23

/- 原文
第二十三条　在两湖流域禁止使用高毒、高残留农药，推广使用有机肥和高效、低毒、低残留、易降解的农药，推行精确施肥、配方施肥等科学施肥技术，鼓励使用生物农药和采用病虫害综合防治技术，推行农业清洁生产和农村清洁工程，加强对流域耕地的化肥、农药使用总量监管，防止流域水体污染。
-/

/- 禁用及行政监管。两湖流域禁止使用高毒、高残留农药，并加强耕地肥药使用总量监管。 -/
def basinPesticideBan23 (twoLakeBasin pesticideUse highlyToxic highResidue : Bool) : Bool := twoLakeBasin && pesticideUse && (highlyToxic || highResidue)
theorem basinPesticideBan23Positive : basinPesticideBan23 true true false true = true := rfl
example : basinPesticideBan23 true true false true = true := rfl
example : basinPesticideBan23 false true true true = false := rfl
def agriculturalTotalsOversight23 (inBasin cropland fertilizer pesticide : Bool) : Bool :=
  inBasin && cropland && (fertilizer || pesticide)
example : agriculturalTotalsOversight23 true true true false = true := rfl
example : agriculturalTotalsOversight23 true false false true = false := rfl

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市岱海黄旗海保护条例».Extra23
