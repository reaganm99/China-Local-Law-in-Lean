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
