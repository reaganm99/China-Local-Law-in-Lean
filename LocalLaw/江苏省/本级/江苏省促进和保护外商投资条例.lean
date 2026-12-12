import Std

/- 《江苏省促进和保护外商投资条例》
江苏省人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
-/

namespace LocalLaw.«江苏省».«本级».«江苏省促进和保护外商投资条例»

/- 原文
第八条　外商投资企业可以依法成立商会、协会。除法律、法规另有规定外，外商投资企业有权自主决定参加或者退出商会、协会，任何单位和个人不得干预。
商会、协会应当依照法律、法规和章程的规定，加强行业自律，及时反映会员诉求，为会员提供相关服务，维护会员合法权益。
-/

/- 第一款结社自主权。外商投资企业参加或退出商会、协会，法律、法规未另有规定时受本款保护。 -/
def associationChoiceProtected (foreignInvested joins withdraws legalException : Bool) : Bool :=
  foreignInvested && (joins || withdraws) && !legalException

def associationInterferenceProhibited
    (foreignInvested joins withdraws legalException interferes : Bool) : Bool :=
  associationChoiceProtected foreignInvested joins withdraws legalException && interferes

theorem membershipDecisionProtection (joins withdraws : Bool)
    (h : joins = true ∨ withdraws = true) :
    associationChoiceProtected true joins withdraws false = true ∧
    associationInterferenceProhibited true joins withdraws false true = true := by
  rcases h with h | h
  · simp [associationChoiceProtected, associationInterferenceProhibited, h]
  · simp [associationChoiceProtected, associationInterferenceProhibited, h]

example : associationInterferenceProhibited true false true false true = true := by decide
example : associationInterferenceProhibited true true false true true = false := by decide

/- 原文
第二十八条　对外国投资者、外商投资企业违反法律、法规的行为，有关部门应当依法查处，并按照国家有关规定纳入信用信息系统。外国投资者、外商投资企业违法行为轻微并及时改正，没有造成危害后果的，可以采取约谈、教育等措施，依法不予行政处罚；初次违法且危害后果轻微并及时改正的，可以不予行政处罚。
-/

/- 第二款不予行政处罚的条件。分别建模违法轻微且无危害后果的路径，以及初次违法且危害后果轻微的路径，两者均须及时改正。 -/
def article28WaiverAvailable
    (coveredParty minorViolation timelyCorrection noHarm firstViolation minorHarm : Bool) : Bool :=
  coveredParty && timelyCorrection &&
    ((minorViolation && noHarm) || (firstViolation && minorHarm))

theorem repeatViolationWaiverConditions (coveredParty minorViolation timelyCorrection noHarm minorHarm : Bool) :
    article28WaiverAvailable coveredParty minorViolation timelyCorrection noHarm false minorHarm = true ↔
      coveredParty = true ∧ timelyCorrection = true ∧ minorViolation = true ∧ noHarm = true := by
  simp [article28WaiverAvailable, and_assoc]

example : article28WaiverAvailable true false true false true true = true := by decide
example : article28WaiverAvailable true true false true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省促进和保护外商投资条例»
