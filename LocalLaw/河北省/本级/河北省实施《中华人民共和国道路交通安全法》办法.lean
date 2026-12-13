import Std

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国道路交通安全法》办法»

/- 原文
第十条　接送中小学校学生和幼儿园幼儿的校车驾驶人，应当具有三年以上相应准驾车型的安全驾驶经历。
-/

/- 校车驾驶经历要求。按完成年数判断相应准驾车型的安全驾驶经历是否达到三年。 -/
def meetsSchoolBusExperience (matchingSafeYears : Nat) : Bool :=
  decide (3 ≤ matchingSafeYears)

theorem threeYearsOfMatchingExperienceQualify (years : Nat) (h : 3 ≤ years) :
    meetsSchoolBusExperience years = true := by
  simp [meetsSchoolBusExperience, h]

example : meetsSchoolBusExperience 3 = true := by decide
example : meetsSchoolBusExperience 2 = false := by decide

/- 原文
第十二条　公安机关交通管理部门应当在集中办理交通管理业务的场所设立信息查询窗口或者电子查询装置，有条件的可以在互联网上建立交通管理信息主页，方便群众查询办理机动车登记和申领机动车驾驶证等有关规定及相关信息。
-/

/- 集中办理场所的查询设施。集中办理交通管理业务的场所须设信息查询窗口或者电子查询装置。 -/
def meetsOnsiteQueryDuty (centralSite hasWindow hasDevice : Bool) : Bool :=
  !centralSite || hasWindow || hasDevice

def mayCreateTrafficHomepage (hasConditions : Bool) : Bool :=
  hasConditions

theorem homepageDoesNotReplaceOnsiteAccess :
    mayCreateTrafficHomepage true = true ∧
      meetsOnsiteQueryDuty true false false = false := by decide

example : meetsOnsiteQueryDuty true false true = true := by decide
example : meetsOnsiteQueryDuty true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国道路交通安全法》办法»
