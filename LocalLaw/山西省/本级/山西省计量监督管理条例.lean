import Std

/- 《山西省计量监督管理条例》
山西省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a1be45b11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
-/

namespace LocalLaw.«山西省».«本级».«山西省计量监督管理条例»

/- 原文
第二十四条　计量监督行政执法人员在进行计量监督检查时，应当有两名以上行政执法人员参加，并出示技术监督行政执法证件，使用规定的执法文书，按照规定的程序执法。
-/

/- 计量监督检查程序。计量监督检查须有两名以上行政执法人员参加、出示执法证件、使用规定文书并遵守规定程序 -/
def article24InspectionRequirements
    (officers : Nat) (credentialsShown prescribedForms procedureFollowed : Bool) : Bool :=
  decide (2 ≤ officers) && credentialsShown && prescribedForms && procedureFollowed

theorem oneInspectorIsInsufficient
    (credentialsShown prescribedForms procedureFollowed : Bool) :
    article24InspectionRequirements 1 credentialsShown prescribedForms procedureFollowed =
      false := by
  rfl

example : article24InspectionRequirements 2 true true true = true := by decide
example : article24InspectionRequirements 1 true true true = false := by decide
example : article24InspectionRequirements 2 false true true = false := by decide

/- 原文
第三十三条　违反本条例第九条规定，拖延检定期限的，应当按照送检单位要求，及时安排检定，并免收检定费;对送检单位造成损失的，承担相应民事责任。
-/

/- 拖延检定期限的救济。违反第九条拖延检定期限，按送检单位要求及时安排检定并免收检定费；造成送检单位损失的，承担相应民事责任 -/
def article33Consequences (unlawfulDelay requested lossCaused : Bool) : Bool × Bool × Bool :=
  (unlawfulDelay && requested, unlawfulDelay && requested, unlawfulDelay && lossCaused)

theorem verificationRemediesAndLossLiability (requested lossCaused : Bool) :
    article33Consequences true requested lossCaused = (requested, requested, lossCaused) := by
  rfl

example : article33Consequences true true false = (true, true, false) := by decide
example : article33Consequences true false true = (false, false, true) := by decide
example : article33Consequences false true true = (false, false, false) := by decide

end LocalLaw.«山西省».«本级».«山西省计量监督管理条例»
