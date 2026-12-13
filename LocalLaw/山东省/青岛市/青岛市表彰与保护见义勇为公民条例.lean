import Std

/- 《青岛市表彰与保护见义勇为公民条例》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市表彰与保护见义勇为公民条例»

/- 原文
第五条　对市人民政府授予"青岛市见义勇为公民"称号的公民，颁发荣誉证书，给予一次性奖励；具有本市常住户口的，经有关部门批准，可以按下列规定享受有关待遇：
(一)正在待岗或失业的，优先安排上岗或就业；
(二)现为农业人口的，办理农转非；
(三)正在就学的，在其升学和毕业分配时，予以照顾；
(四)现为现役军人的，在其转业或复员时，优先予以安置。
公民有见义勇为行为，尚达不到授予"青岛市见义勇为公民"称号条件的，区(市)人民政府及有关部门可以给予相应的表彰和奖励。
-/

/- 市级称号奖励、常住户口待遇和区市表彰。市政府授予称号即触发证书和一次性奖励。常住户口、部门批准及对应情形是有关待遇的条件。未达称号条件时，区市可以表彰。 -/
def cityAwardPackage (cityTitle : Bool) : Bool × Bool :=
  if cityTitle then (true, true) else (false, false)

def listedPreference (cityTitle resident approved qualifyingSituation : Bool) : Bool :=
  cityTitle && resident && approved && qualifyingSituation

def localRecognitionPermitted (righteousAct meetsCityTitleCriteria : Bool) : Bool :=
  righteousAct && !meetsCityTitleCriteria

theorem residentRequiredForPreference (title approved situation : Bool) :
    listedPreference title false approved situation = false := by
  simp [listedPreference]

example : cityAwardPackage true = (true, true) := by decide
example : listedPreference true true true true = true := by decide
example : listedPreference true true false true = false := by decide
example : localRecognitionPermitted true false = true := by decide
example : localRecognitionPermitted true true = false := by decide

/- 原文
第十三条　对市人民政府授予"青岛市见义勇为公民"称号的公民，按规定给予办理终身人身保险。
-/

/- 民事保障待遇的保险期限。市政府授予称号的公民按规定办理人身保险，条文指定为终身。 -/
inductive CoverageTerm where
  | lifetime
  deriving DecidableEq

def prescribedTerm (cityTitle : Bool) : Option CoverageTerm :=
  if cityTitle then some .lifetime else none

theorem cityTitleGivesLifetimeTerm : prescribedTerm true = some .lifetime := rfl

example : prescribedTerm true = some .lifetime := by decide
example : prescribedTerm false = none := by decide

/- 原文
第十四条　见义勇为的公民或有关人员，对不履行救治、保护见义勇为公民职责的单位，可以向社会治安综合治理工作机构举报。
-/

/- 职责不履行的举报资格。见义勇为的公民或有关人员可以就相关单位不履行法定职责向条文指定机构举报。 -/
def reportPermitted (righteousCitizen concernedPerson dutyFailure : Bool) : Bool :=
  (righteousCitizen || concernedPerson) && dutyFailure

theorem concernedPersonMayReportFailure (citizen : Bool) :
    reportPermitted citizen true true = true := by simp [reportPermitted]

example : reportPermitted true false true = true := by decide
example : reportPermitted false true false = false := by decide
example : reportPermitted false false true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市表彰与保护见义勇为公民条例»
