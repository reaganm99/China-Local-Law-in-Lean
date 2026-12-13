import Std

/- 《山西省家庭教育促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
-/

namespace LocalLaw.«山西省».«本级».«山西省家庭教育促进条例»

/- 原文
第十条　父母或者其他监护人应当向幼儿园、学校了解未成年人的学习、生活情况，配合幼儿园、学校做好未成年人的教育工作。
-/

/- 监护人与幼儿园、学校的教育配合。父母或其他监护人应当向幼儿园、学校了解未成年人的学习和生活情况，并配合有关教育工作。 -/
def guardianEducationDutiesMet (askedAboutStudy askedAboutLife cooperated : Bool) : Bool :=
  askedAboutStudy && askedAboutLife && cooperated

theorem inquiryWithoutCooperationIsInsufficient (askedAboutStudy askedAboutLife : Bool) :
    guardianEducationDutiesMet askedAboutStudy askedAboutLife false = false := by
  simp [guardianEducationDutiesMet]

example : guardianEducationDutiesMet true true true = true := by decide
example : guardianEducationDutiesMet true false true = false := by decide

/- 原文
第三十五条　违反本条例规定，政府举办的幼儿园、中小学、中等职业学校以营利为目的开展家庭教育活动的，由县级以上人民政府教育行政部门责令改正，没收违法所得，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 政府举办学校以营利为目的开展家庭教育活动的处理。所列情形由县级以上人民政府教育行政部门责令改正、没收违法所得，并对直接责任人员依法处分。 -/
inductive EducationProvider where
  | kindergarten
  | primaryOrSecondarySchool
  | secondaryVocationalSchool
  | other

def article35Response (provider : EducationProvider)
    (governmentRun familyEducationActivity profitPurpose : Bool) : Bool :=
  match provider with
  | .kindergarten | .primaryOrSecondarySchool | .secondaryVocationalSchool =>
    governmentRun && familyEducationActivity && profitPurpose
  | .other => false

theorem publicKindergartenWithoutProfitFallsOutsideArticle :
    article35Response .kindergarten true true false = false := by decide

example : article35Response .secondaryVocationalSchool true true true = true := by decide
example : article35Response .primaryOrSecondarySchool false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省家庭教育促进条例»
