import Std

/- 《巴彦淖尔市城市养犬管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市养犬管理条例»

/- 原文
第二十二条　违反本条例第十一条规定，饲养禁养犬的，由公安机关责令在十日内依法处置，逾期不处置的，没收其犬只，并对单位处以3000元罚款，对个人处以1000元罚款。
-/

/- 公安机关对违反第十一条饲养禁养犬的处置权限。饲养禁养犬时，公安机关责令在十日内依法处置。逾期未处置的，没收犬只并按单位或个人分别罚款三千元或一千元。 -/
def bannedDogDisposalDeadline (keptInViolation : Bool) : Option Nat :=
  if keptInViolation then some 10 else none

def bannedDogSanction (keptInViolation overdueAndUndisposed keeperIsUnit : Bool) :
    Option (Bool × Nat) :=
  if keptInViolation && overdueAndUndisposed then
    some (true, if keeperIsUnit then 3000 else 1000)
  else none

theorem overdueBannedDogPenalty (keeperIsUnit : Bool) :
    bannedDogDisposalDeadline true = some 10 ∧
    bannedDogSanction true true keeperIsUnit =
      some (true, if keeperIsUnit then 3000 else 1000) := by
  cases keeperIsUnit <;> decide

example : bannedDogSanction true true true = some (true, 3000) := by decide
example : bannedDogSanction true true false = some (true, 1000) := by decide
example : bannedDogSanction true false true = none := by decide

/- 原文
第二十三条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收其犬只，五年内不予审核通过其登记申请。
-/

/- 公安机关对两年内多次因违法养犬受罚的养犬人的处理权限。两年内累计因违法养犬受到三次以上行政处罚的，由公安机关没收犬只，五年内不予审核通过其登记申请。 -/
def repeatedDogKeepingSanction (qualifyingPenaltiesInTwoYears : Nat) :
    Option (Bool × Nat) :=
  if 3 ≤ qualifyingPenaltiesInTwoYears then some (true, 5) else none

theorem repeatedDogKeepingSanctionAtThreshold (count : Nat) (threshold : 3 ≤ count) :
    repeatedDogKeepingSanction count = some (true, 5) := by
  simp [repeatedDogKeepingSanction, threshold]

example : repeatedDogKeepingSanction 3 = some (true, 5) := by decide
example : repeatedDogKeepingSanction 2 = none := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市养犬管理条例»


/- 《巴彦淖尔市城市养犬管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市养犬管理条例».Extra6

/- 原文
第六条　犬只收容中心负责对遗弃犬、遗失犬、流浪犬、没收犬和疑似患有传染病的犬只的收容管理；对患有狂犬病等其它严重传染疾病的犬只立即捕杀，并由农牧部门对犬尸进行无害化处理。
-/

/- 犬只收容中心职责。犬只收容中心负责所列类别犬只的收容管理 -/
def dogCenterResponsible (abandoned lost stray confiscated suspectedInfectious : Bool) : Bool :=
  abandoned || lost || stray || confiscated || suspectedInfectious

theorem confiscated_dogs_within_center_responsibility
    (abandoned lost stray suspectedInfectious : Bool) :
    dogCenterResponsible abandoned lost stray true suspectedInfectious = true := by
  cases abandoned <;> cases lost <;> cases stray <;> rfl

example : dogCenterResponsible false true false false false = true := rfl
example : dogCenterResponsible false false false false false = false := rfl

/- 原文
第十七条　发现疑似患有狂犬病等人犬共患传染病的犬只，监管责任人应当立即采取隔离等控制措施，并向当地农牧部门报告；农牧部门接到报告后，应当及时采取必要的控制处理措施，对确认患有狂犬病的犬只，按照有关规定进行捕杀和无害化处理，养犬人及其他相关部门应当予以配合。
-/

/- 向当地农牧部门报告。发现疑似人犬共患传染病犬只即触发监管责任人的报告义务 -/
def suspectedDogReportingCompliant (foundSuspectedCase reportedToLocalDepartment : Bool) : Bool :=
  !foundSuspectedCase || reportedToLocalDepartment

theorem missing_report_violates_duty_after_discovery :
    suspectedDogReportingCompliant true false = false := rfl

example : suspectedDogReportingCompliant true true = true := rfl
example : suspectedDogReportingCompliant false false = true := rfl

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市养犬管理条例».Extra6
