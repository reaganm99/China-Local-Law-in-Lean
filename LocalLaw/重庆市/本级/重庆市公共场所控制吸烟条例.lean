import Std

/- 《重庆市公共场所控制吸烟条例》
重庆市人民代表大会常务委员会 · 索引公布日 2020-09-29，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
-/

namespace LocalLaw.«重庆市».«本级».«重庆市公共场所控制吸烟条例»

/- 原文
第三条　本市公共场所控制吸烟工作坚持政府与社会共同治理，实行政府主导、分类管理、场所负责、公众参与、个人自律、社会监督的原则。
-/

/- 工作原则。坚持政府与社会共同治理，并实行条文明列的六项原则。 -/
def smokingControlGovernance
    (jointGovernance government classified venue publicParticipation selfDiscipline oversight : Bool) : Bool :=
  jointGovernance && government && classified && venue && publicParticipation && selfDiscipline && oversight

theorem smokingControlGovernance_requiresVenueResponsibility
    (joint government classified participation selfDiscipline oversight : Bool) :
    smokingControlGovernance joint government classified false participation selfDiscipline oversight = false := by
  simp [smokingControlGovernance]

example : smokingControlGovernance true true true true true true true = true := by decide
example : smokingControlGovernance true true true true true false true = false := by decide

/- 原文
第十六条　每年5月31日"世界无烟日"为本市公共场所控制吸烟宣传日，全市集中开展公共场所控制吸烟宣传，倡导吸烟者停止吸烟一天，倡导烟草制品、电子烟销售者停止售烟一天。
-/

/- 宣传日及倡导。每年五月三十一日集中宣传，倡导吸烟者停吸一天、烟草制品和电子烟销售者停售一天。 -/
inductive PublicityAudience where
  | smoker
  | tobaccoSeller
  | electronicCigaretteSeller
  | other

def smokingControlPublicityDay (month day : Nat) : Bool :=
  month == 5 && day == 31

def smokingControlEncouragedDays (month day : Nat) (audience : PublicityAudience) : Nat :=
  if smokingControlPublicityDay month day then
    match audience with
    | .smoker | .tobaccoSeller | .electronicCigaretteSeller => 1
    | .other => 0
  else 0

theorem smokingControlPublicity_may31 :
    smokingControlEncouragedDays 5 31 .smoker = 1 ∧
    smokingControlEncouragedDays 5 31 .tobaccoSeller = 1 ∧
    smokingControlEncouragedDays 5 31 .electronicCigaretteSeller = 1 := by
  decide

example : smokingControlPublicityDay 5 31 = true := by decide
example : smokingControlEncouragedDays 5 30 .tobaccoSeller = 0 := by decide

/- 原文
第十八条　任何单位或者个人可以通过"12345"政务服务热线或者行业监管热线，对违反本条例规定的行为进行投诉举报。
-/

/- 投诉举报。单位或个人可通过12345或行业监管热线投诉举报违反条例的行为。 -/
def smokingComplaint (unit individual ordinanceViolation governmentHotline regulatorHotline : Bool) : Bool :=
  (unit || individual) && ordinanceViolation && (governmentHotline || regulatorHotline)

theorem smokingComplaint_eitherHotline (unit individual violation : Bool) :
    smokingComplaint unit individual violation true false =
    smokingComplaint unit individual violation false true := by
  simp [smokingComplaint]

example : smokingComplaint false true true false true = true := by decide
example : smokingComplaint true false true false false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市公共场所控制吸烟条例»
