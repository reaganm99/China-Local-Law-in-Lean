import Std

/- 《宁夏回族自治区公共卫生服务促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公共卫生服务促进条例»

/- 原文
第三十三条　卫生健康行政部门、专业公共卫生机构、公立医院、基层医疗卫生机构和承担公共卫生服务的其他医疗卫生机构及其工作人员履行公共卫生服务职责时，应当自觉接受社会和公民的监督。不履行或者不正确履行公共卫生服务职责的，单位和个人有权举报。接到举报的有关主管部门，应当及时调查处理。
-/

/- 第二、三句，公共卫生服务职责的举报与处理。职责不履行或不正确履行时，单位和个人有权举报。有关主管部门收到举报后应及时调查处理。 -/
def article33CanReport (omittedDuty improperlyPerformed : Bool) : Bool :=
  omittedDuty || improperlyPerformed

def article33FollowupSatisfied (departmentReceived timelyInvestigation timelyHandling : Bool) : Bool :=
  !departmentReceived || (timelyInvestigation && timelyHandling)

theorem article33_reporting_and_followup :
    article33CanReport true false = true ∧
    article33CanReport false true = true ∧
    ∀ investigation handling,
      article33FollowupSatisfied true investigation handling = true ↔
        investigation = true ∧ handling = true := by
  refine ⟨rfl, rfl, ?_⟩
  intro investigation handling
  cases investigation <;> cases handling <;> decide

example : article33CanReport false false = false := rfl
example : article33FollowupSatisfied true true false = false := rfl
example : article33FollowupSatisfied true true true = true := rfl

/- 原文
第三十六条　县级以上人民政府及其有关部门、专业公共卫生机构、公立医院侵占、挪用公共卫生服务资金的，由相关有权机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 指定机构侵占或挪用公共卫生服务资金的后果。县级以上人民政府及其有关部门、专业公共卫生机构和公立医院侵占或挪用该资金时，由有权机关责令限期改正。情节严重时，另对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def article36CorrectionRequired (coveredBody encroached diverted : Bool) : Bool :=
  coveredBody && (encroached || diverted)

def article36DisciplineRequired (coveredBody encroached diverted serious : Bool) : Bool :=
  article36CorrectionRequired coveredBody encroached diverted && serious

theorem article36_discipline_requires_seriousness
    (coveredBody encroached diverted : Bool) :
    article36DisciplineRequired coveredBody encroached diverted false = false := by
  unfold article36DisciplineRequired
  cases article36CorrectionRequired coveredBody encroached diverted <;> rfl

example : article36DisciplineRequired true false true true = true := rfl
example : article36CorrectionRequired true false true = true := rfl
example : article36DisciplineRequired false true false true = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公共卫生服务促进条例»
