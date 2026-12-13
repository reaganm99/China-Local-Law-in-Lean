import Std

/- 《焦作市中小学校幼儿园规划建设条例》
焦作市人民代表大会常务委员会 · 索引公布日 2019-07-05，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园规划建设条例»

/- 原文
第三十八条　市城乡一体化示范区根据市人民政府的授权，依照本条例做好中小学校、幼儿园的规划和建设工作。
-/

/- 示范区的授权范围。市城乡一体化示范区依市人民政府授权并按本条例开展中小学、幼儿园规划建设 -/
inductive CampusProject where
  | primaryOrSecondarySchool | kindergarten | other
  deriving DecidableEq

def demonstrationZoneWork (cityAuthorized : Bool) (project : CampusProject) : Bool :=
  match project with
  | .primaryOrSecondarySchool | .kindergarten => cityAuthorized
  | .other => false

theorem demonstrationZoneWorkRequiresAuthorization (authorized : Bool) (project : CampusProject) :
    demonstrationZoneWork authorized project = true ↔
      authorized = true ∧
        (project = .primaryOrSecondarySchool ∨ project = .kindergarten) := by
  cases project <;> simp [demonstrationZoneWork]

example : demonstrationZoneWork true .kindergarten = true := by decide
example : demonstrationZoneWork false .primaryOrSecondarySchool = false := by decide
example : demonstrationZoneWork true .other = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园规划建设条例»


/- 《焦作市中小学校幼儿园规划建设条例》
焦作市人民代表大会常务委员会 · 索引公布日 2019-07-05，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园规划建设条例».Extra22

/- 原文
第二十二条　中小学校、幼儿园周围按照有关规定禁止建设、构筑下列场所或者设施：
（一）易燃易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用场所或者设施；
（二）加油加气站；
（三）其他可能影响中小学校、幼儿园安全的场所或者设施。
中小学校、幼儿园围墙外禁止倚建建（构）筑物或者其他设施。
-/

/- 学校周围及围墙外建设禁令。在学校幼儿园周围禁止依有关规定建设三类场所；在围墙外另有禁止倚建。 -/
def schoolAreaConstructionBanned (coveredSchool nearbyUnderApplicableRules designatedHazardSite
    fuelStation mayAffectSafety abutsOutsideWall : Bool) : Bool :=
  coveredSchool && ((nearbyUnderApplicableRules && (designatedHazardSite || fuelStation ||
    mayAffectSafety)) || abutsOutsideWall)
theorem schoolWallAbutmentProhibited (nearbyUnderApplicableRules designatedHazardSite
    fuelStation mayAffectSafety : Bool) :
    schoolAreaConstructionBanned true nearbyUnderApplicableRules designatedHazardSite fuelStation
      mayAffectSafety true = true := by simp [schoolAreaConstructionBanned]
example : schoolAreaConstructionBanned true true false true false false = true := by decide
example : schoolAreaConstructionBanned true false false true false false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市中小学校幼儿园规划建设条例».Extra22
