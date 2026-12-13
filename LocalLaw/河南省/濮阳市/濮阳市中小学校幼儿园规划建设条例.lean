import Std

/- 《濮阳市中小学校幼儿园规划建设条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2023-08-17，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市中小学校幼儿园规划建设条例»

/- 原文
第三十八条　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区内中小学校、幼儿园规划建设的相关工作。
-/

/- 中小学校、幼儿园规划建设的授权和地域。三个列名管委会依照本条例，在市人民政府授权及本辖区范围内开展相关工作。 -/
inductive AreaCommittee where
  | economicDevelopment | puyangIndustrialPark | urbanRuralIntegration | other

def handlesSchoolPlanning (committee : AreaCommittee) (cityAuthorized ownArea : Bool) : Bool :=
  let named := match committee with
    | .economicDevelopment | .puyangIndustrialPark | .urbanRuralIntegration => true
    | .other => false
  cityAuthorized && ownArea && named

theorem noDutyWithoutMunicipalAuthorization (committee : AreaCommittee) (ownArea : Bool) :
    handlesSchoolPlanning committee false ownArea = false := by
  simp [handlesSchoolPlanning]

example : handlesSchoolPlanning .urbanRuralIntegration true true = true := by decide
example : handlesSchoolPlanning .puyangIndustrialPark true false = false := by decide
example : handlesSchoolPlanning .other true true = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市中小学校幼儿园规划建设条例»
