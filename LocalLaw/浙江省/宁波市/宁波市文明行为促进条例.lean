import Std

/- 《宁波市文明行为促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-06-13，施行日 2023-06-13
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市文明行为促进条例»

/- 原文
第三十九条　因违反本条例规定，应当受到行政罚款处罚的，违法行为人可以向行政主管部门自愿申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款处罚。
-/

/- 社会服务及罚款裁量。违反本条例且应受行政罚款处罚的行为人可以自愿申请参加相关社会服务。完成所安排的相应社会服务并获相关行政主管部门认定后，可依法从轻、减轻或者不予罚款处罚 -/
def mayApplyForCivilityService (violatesRegulation subjectToFine : Bool) : Bool :=
  violatesRegulation && subjectToFine

def mayConsiderFineLeniency
    (violatesRegulation subjectToFine completedAssignedService recognizedByAuthority : Bool) :
    Bool :=
  mayApplyForCivilityService violatesRegulation subjectToFine &&
    completedAssignedService && recognizedByAuthority

theorem completedServiceRequiresRecognition (recognizedByAuthority : Bool) :
    mayConsiderFineLeniency true true true recognizedByAuthority = recognizedByAuthority := by
  simp [mayConsiderFineLeniency, mayApplyForCivilityService]

example : mayApplyForCivilityService true true = true := by decide
example : mayApplyForCivilityService true false = false := by decide
example : mayConsiderFineLeniency true true true true = true := by decide
example : mayConsiderFineLeniency true true true false = false := by decide
example : mayConsiderFineLeniency true true false true = false := by decide

/- 原文
第四十条　违反本条例规定的行为，属于法律法规规定的失信行为的，有关行政主管部门应当依法将违法行为记入信用档案。
-/

/- 失信行为的信用档案登记。违反本条例且属于法律法规规定的失信行为时，有关行政主管部门应依法记入信用档案 -/
def creditRecordingRequired (violatesRegulation statutoryDishonesty : Bool) : Bool :=
  violatesRegulation && statutoryDishonesty

theorem creditRecordingDependsOnStatutoryClassification (statutoryDishonesty : Bool) :
    creditRecordingRequired true statutoryDishonesty = statutoryDishonesty := by
  rfl

example : creditRecordingRequired true true = true := by decide
example : creditRecordingRequired true false = false := by decide
example : creditRecordingRequired false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市文明行为促进条例»
