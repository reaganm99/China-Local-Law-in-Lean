import Std

/- 《深圳市建设工程质量管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2021-12-07，施行日 2021-12-07
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市建设工程质量管理条例»

/- 原文
第六条　建设、勘察、设计、施工、监理单位及有关从业人员依法对工程质量负责，工程质量检测单位（以下简称检测单位）对检测数据的真实性和合法性负责。
-/

/- 工程质量及检测数据职责。建设、勘察、设计、施工、监理单位及有关从业人员对工程质量负责，检测单位对检测数据真实性和合法性负责。 -/
inductive Article6Role where
  | developer | surveyor | designer | builder | supervisor | practitioner | tester
def isNamedArticle6ProjectQualityRole : Article6Role → Bool
  | .developer | .surveyor | .designer | .builder | .supervisor | .practitioner => true
  | .tester => false
example : isNamedArticle6ProjectQualityRole .surveyor = true := by decide
example : isNamedArticle6ProjectQualityRole .tester = false := by decide

def testingDataMeetsArticle6 (authentic lawful : Bool) : Bool :=
  authentic && lawful
theorem unlawfulDataFailsArticle6 (authentic : Bool) :
    testingDataMeetsArticle6 authentic false = false := by cases authentic <;> decide
example : testingDataMeetsArticle6 true true = true := by decide
example : testingDataMeetsArticle6 false true = false := by decide

/- 原文
第五十二条　检测人员对检测数据的准确性、真实性负责；审核批准人对检测报告的合法性负责。
-/

/- 检测人员与审核批准人的责任。检测人员对数据准确性和真实性负责，审核批准人对报告合法性负责。 -/
def testingPersonnelMeetsArticle52 (accurate authentic : Bool) : Bool :=
  accurate && authentic
def combinedDutiesMeetArticle52 (accurate authentic lawfulReport : Bool) : Bool :=
  testingPersonnelMeetsArticle52 accurate authentic && lawfulReport
theorem unlawfulReportFailsArticle52 (accurate authentic : Bool) :
    combinedDutiesMeetArticle52 accurate authentic false = false := by
  cases accurate <;> cases authentic <;> decide
example : combinedDutiesMeetArticle52 true true true = true := by decide
example : combinedDutiesMeetArticle52 false true true = false := by decide

/- 原文
第七十三条　建设工程从业人员在工程建设活动中未按照规定履行职责的，不服从管理，违反有关规章制度或者操作规程的，由所在单位给予批评教育，按照有关规章制度给予处分。
-/

/- 建设工程从业人员处分。在工程建设活动中存在未按规定履职、不服从管理或违反制度规程的，所在单位进行批评教育并依制度处分。 -/
def unitResponseRequired
    (inConstructionActivity missedDuty disobeyed breachedRules breachedProcedure : Bool) : Bool :=
  inConstructionActivity && (missedDuty || disobeyed || breachedRules || breachedProcedure)
theorem procedureBreachTriggersUnitResponse :
    unitResponseRequired true false false false true = true := by decide
example : unitResponseRequired true true false false false = true := by decide
example : unitResponseRequired true false false false false = false := by decide

/- 原文
第八十二条　本条例自2003年7月1日起。
-/

/- 说明：原文日期边界。原文记载起点2003年7月1日。 -/
def onOrAfterOriginalDateArticle82 (dateCode : Nat) : Bool :=
  decide (20030701 ≤ dateCode)
theorem originalDateBoundaryArticle82 :
    (onOrAfterOriginalDateArticle82 20030701, onOrAfterOriginalDateArticle82 20030630) =
      (true, false) := by decide
example : onOrAfterOriginalDateArticle82 20030701 = true := by decide
example : onOrAfterOriginalDateArticle82 20030630 = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市建设工程质量管理条例»
