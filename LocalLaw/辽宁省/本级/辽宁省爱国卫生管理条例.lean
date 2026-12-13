import Std

/- 《辽宁省爱国卫生管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288bce5c4269
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省爱国卫生管理条例»

/- 原文
第二十一条　一切单位和个人对于违反本条例的行为，有权制止和举报。县以上爱卫会对单位和个人的举报应及时受理或者转交有关部门处理。
-/

/- 举报处理。县以上爱卫会应及时受理或转交有关部门 -/
def reportHandling (timely : Bool) (accepted referred : Bool) : Prop :=
  timely = true ∧ (accepted = true ∨ referred = true)

theorem timelyReferralSatisfiesReportHandling (accepted : Bool) :
    reportHandling true accepted true := by
  exact ⟨rfl, Or.inr rfl⟩

example : reportHandling true false true := by
  unfold reportHandling
  decide

example : ¬ reportHandling false true true := by
  unfold reportHandling
  decide

/- 原文
第二十四条　对违反本条例及其他有关法律、法规的行为，有关部门应当依法处理。有关部门未予依法处理的，县以上爱卫会有权督促该部门依法处理；对拒不依法处理的部门，县以上爱卫会可予通报批评，并建议上级行政机关对直接负责的主管人员给予行政处分。
-/

/- 督促与拒绝处理。未依法处理触发督促权，拒不依法处理触发通报批评及处分建议路径 -/
def mayUrgeLawfulHandling (lawfullyHandled : Bool) : Prop :=
  lawfullyHandled = false

def mayCriticizeAndRecommendDiscipline (refusesLawfulHandling : Bool) : Prop :=
  refusesLawfulHandling = true

theorem nonHandlingWithoutRefusalSupportsUrging
    (lawfullyHandled refusesLawfulHandling : Bool)
    (notHandled : lawfullyHandled = false) (notRefused : refusesLawfulHandling = false) :
    mayUrgeLawfulHandling lawfullyHandled ∧
      ¬ mayCriticizeAndRecommendDiscipline refusesLawfulHandling := by
  constructor
  · exact notHandled
  · simp [mayCriticizeAndRecommendDiscipline, notRefused]

example : mayCriticizeAndRecommendDiscipline true := by
  unfold mayCriticizeAndRecommendDiscipline
  decide

example : ¬ mayCriticizeAndRecommendDiscipline false := by
  unfold mayCriticizeAndRecommendDiscipline
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省爱国卫生管理条例»
