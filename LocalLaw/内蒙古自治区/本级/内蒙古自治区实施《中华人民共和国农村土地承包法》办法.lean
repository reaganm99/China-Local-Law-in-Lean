import Std

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国农村土地承包法》办法»

/- 原文
第九条　承包期内，农村牧区集体经济组织应当为本集体经济组织的下列人员保留土地承包经营权：
（一）解放军、武警部队的现役义务兵和符合国家有关规定的士官；
（二）高等院校、中等专业学校的在校学生；
（三）服刑人员。
-/

/- 承包期内本集体经济组织成员的权利保留。组合承包期间、组织成员身份和法定列举身份。 -/
inductive MemberStatus where
  | activeConscript
  | nco (qualifiesUnderNationalRules : Bool)
  | enrolledHigherEducation
  | enrolledSecondarySpecializedSchool
  | servingSentence
  | other

def retainsContractRight (duringTerm isMember : Bool) (status : MemberStatus) : Bool :=
  duringTerm && isMember && (match status with
    | .activeConscript | .enrolledHigherEducation | .enrolledSecondarySpecializedSchool
    | .servingSentence => true
    | .nco qualifiesUnderNationalRules => qualifiesUnderNationalRules
    | .other => false)

theorem qualifyingNcoRetainsRight :
    retainsContractRight true true (.nco true) = true := by decide

example : retainsContractRight true true .enrolledSecondarySpecializedSchool = true := by decide
example : retainsContractRight true true (.nco false) = false := by decide
example : retainsContractRight true false .servingSentence = false := by decide

/- 原文
第十七条　承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地未取得承包地的，发包方不得收回其原承包地。
因结婚男方到女方家落户的，适用前款规定。
-/

/- 婚姻变动后原承包地在承包期内的保留。按结婚与离婚或丧偶区分条件，并纳入因结婚到女方家落户的男方。 -/
inductive MaritalChange where
  | marriage
  | divorceOrWidowhood

def barsTakingBackLand
    (duringTerm woman husbandSettledWithWife : Bool)
    (change : MaritalChange) (livesAtOriginalResidence obtainedLandAtNewResidence : Bool) : Bool :=
  duringTerm && (woman || husbandSettledWithWife) && (match change with
    | .marriage => !obtainedLandAtNewResidence
    | .divorceOrWidowhood => livesAtOriginalResidence || !obtainedLandAtNewResidence)

theorem remainingAfterDivorceOrWidowhoodProtectsLand (obtainedLand : Bool) :
    barsTakingBackLand true true false .divorceOrWidowhood true obtainedLand = true := by
  cases obtainedLand <;> decide

example : barsTakingBackLand true false true .marriage false false = true := by decide
example : barsTakingBackLand true true false .marriage false true = false := by decide
example : barsTakingBackLand true true false .divorceOrWidowhood false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国农村土地承包法》办法»
