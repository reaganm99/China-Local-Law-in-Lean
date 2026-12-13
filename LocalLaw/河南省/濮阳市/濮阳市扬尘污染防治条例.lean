import Std

/- 《濮阳市扬尘污染防治条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市扬尘污染防治条例»

/- 原文
第二十六条　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区扬尘污染防治监督管理工作。
-/

/- 扬尘污染防治监督管理的授权和地域。三个列名管委会依照本条例，在市人民政府授权及本辖区范围内开展相关工作。 -/
inductive AreaCommittee where
  | economicDevelopment | puyangIndustrialPark | urbanRuralIntegration | other

def supervisesDustControl (committee : AreaCommittee) (cityAuthorized ownArea : Bool) : Bool :=
  let named := match committee with
    | .economicDevelopment | .puyangIndustrialPark | .urbanRuralIntegration => true
    | .other => false
  cityAuthorized && ownArea && named

theorem noDutyWithoutMunicipalAuthorization (committee : AreaCommittee) (ownArea : Bool) :
    supervisesDustControl committee false ownArea = false := by
  simp [supervisesDustControl]

example : supervisesDustControl .urbanRuralIntegration true true = true := by decide
example : supervisesDustControl .puyangIndustrialPark true false = false := by decide
example : supervisesDustControl .other true true = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市扬尘污染防治条例»
