import Std

/- 《大同市城市养犬管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2025-06-13，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
-/

namespace LocalLaw.«山西省».«大同市».«大同市城市养犬管理条例»

/- 原文
第十一条　机关办公区、幼儿园、学校、医院等区域为禁止养犬区。
-/

/- 禁止养犬区。将条文明列的四类区域及其他已归入禁养区的区域分别表示。 -/
inductive KeepingArea where
  | agencyOffice | kindergarten | school | hospital | other

def areaProhibitsKeeping (area : KeepingArea) (otherwiseProhibited : Bool) : Bool :=
  match area with
  | .agencyOffice | .kindergarten | .school | .hospital => true
  | .other => otherwiseProhibited
theorem educational_sites_prohibit_keeping (other : Bool) :
    areaProhibitsKeeping .kindergarten other = true ∧
    areaProhibitsKeeping .school other = true := ⟨rfl, rfl⟩
example : areaProhibitsKeeping .hospital false = true := rfl
example : areaProhibitsKeeping .other false = false := rfl

/- 原文
第十二条　禁止饲养烈性犬、大型犬。单位确因工作需要饲养的除外。
禁止饲养烈性犬、大型犬的具体名录由市城市管理部门会同公安、农业农村等有关部门认定、调整并向社会公布。
-/

/- 烈性犬、大型犬禁养及单位例外。按已认定的烈性犬、大型犬类别判断，单位确因工作需要饲养的情形适用例外。 -/
def dogCategoryProhibitsKeeping (aggressive large isOrganization workNeeded : Bool) : Bool :=
  (aggressive || large) && !(isOrganization && workNeeded)
theorem work_needs_exception (aggressive large : Bool) :
    dogCategoryProhibitsKeeping aggressive large true true = false := by
  cases aggressive <;> cases large <;> rfl
example : dogCategoryProhibitsKeeping false true true false = true := rfl
example : dogCategoryProhibitsKeeping true false false true = true := rfl
example : dogCategoryProhibitsKeeping true true true true = false := rfl

end LocalLaw.«山西省».«大同市».«大同市城市养犬管理条例»
