import Std

/- 《广西壮族自治区体育市场条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区体育市场条例»

/- 原文
第七条　从事体育经营活动，应当具备下列条件:
（一）有具体的体育经营项目;
（二）有与体育经营项目相适应的资金;
（三）有与体育经营项目相适应的场所和符合国家体育行政部门规定标准的体育器材、设施;
（四）有与体育经营项目相适应的专业人员;
（五）法律、法规规定的其他条件。
-/

/- 体育经营活动的条件。具体项目、相适应的资金和场所、符合标准的器材设施、相适应的专业人员及其他法定条件须同时具备。 -/
def sportsBusinessEligible (project funding venue equipment personnel otherConditions : Bool) : Bool :=
  project && funding && venue && equipment && personnel && otherConditions

theorem notEligibleWithoutStandardEquipment (project funding venue personnel otherConditions : Bool) :
    sportsBusinessEligible project funding venue false personnel otherConditions = false := by
  simp [sportsBusinessEligible]

example : sportsBusinessEligible true true true true true true = true := by decide
example : sportsBusinessEligible true true true false true true = false := by decide

/- 原文
第十三条　经营者聘用的教练员、裁判员、救护人员等体育专业人员，应当取得体育行政部门或者国家认可的机构发放的相应资格证书。
-/

/- 受聘体育专业人员的资格证书。相应资格证书可由体育行政部门或国家认可的机构发放。 -/
def hasSportsProfessionalCredential (issuedBySportsDepartment issuedByRecognizedInstitution : Bool) : Bool :=
  issuedBySportsDepartment || issuedByRecognizedInstitution

theorem unqualifiedWithoutEitherIssuer :
    hasSportsProfessionalCredential false false = false := by decide

example : hasSportsProfessionalCredential true false = true := by decide
example : hasSportsProfessionalCredential false true = true := by decide
example : hasSportsProfessionalCredential false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区体育市场条例»
