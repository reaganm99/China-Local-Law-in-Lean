import Std

/- 《宁夏回族自治区禁牧封育条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2011-01-07，施行日 2011-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区禁牧封育条例»

/- 原文
第十九条　县级以上人民政府农牧、林业主管部门和乡（镇）人民政府应当建立禁牧区域的巡查制度、举报制度和情况通报制度，加强对禁牧封育工作的监督检查。
对违反本条例规定的行为，公民有权举报；接到举报的农牧、林业主管部门或者乡（镇）人民政府应当及时受理查处。
-/

/- 举报受理查处。农牧主管部门、林业主管部门或者乡镇人民政府收到违反本条例行为的举报时，应当及时受理查处。 -/
def timelyHandlingRequired
    (reportsViolation received agricultureDepartment forestryDepartment townshipGovernment : Bool) : Bool :=
  reportsViolation && received && (agricultureDepartment || forestryDepartment || townshipGovernment)

theorem listedRecipientHandlesReport (agricultureDepartment forestryDepartment townshipGovernment : Bool)
    (listed : (agricultureDepartment || forestryDepartment || townshipGovernment) = true) :
    timelyHandlingRequired true true agricultureDepartment forestryDepartment townshipGovernment = true := by
  simpa [timelyHandlingRequired] using listed

example : timelyHandlingRequired true true false true false = true := by decide
example : timelyHandlingRequired true false true false false = false := by decide

/- 原文
第二十三条　违反本条例第九条第二项规定，破坏、擅自移动禁牧标志、围栏设施的，由县级以上人民政府农牧、林业主管部门或者乡（镇）人民政府责令限期恢复原状，并处一百元以上二千元以下的罚款；逾期不恢复的，由农牧、林业主管部门按照各自职责代为恢复，所需费用由违法者承担。
-/

/- 设施破坏或擅自移动的罚款及代为恢复条件。破坏或者擅自移动有关标志、围栏设施的罚款为一百元以上二千元以下。责任人逾期不恢复时，由农牧、林业主管部门按职责代为恢复，费用由违法者承担。 -/
def facilityFineAllowed (yuan : Nat) : Prop :=
  100 ≤ yuan ∧ yuan ≤ 2000

def substituteRestorationRequired (deadlinePassed restored : Bool) : Bool :=
  deadlinePassed && !restored

theorem facilityFineWithinBounds (yuan : Nat) (allowed : facilityFineAllowed yuan) :
    100 ≤ yuan ∧ yuan ≤ 2000 := allowed

theorem substituteRestorationWhenOverdue :
    substituteRestorationRequired true false = true := rfl

example : facilityFineAllowed 100 ∧ facilityFineAllowed 2000 := by
  unfold facilityFineAllowed
  decide
example : ¬ facilityFineAllowed 2001 := by unfold facilityFineAllowed; decide
example : substituteRestorationRequired true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区禁牧封育条例»
