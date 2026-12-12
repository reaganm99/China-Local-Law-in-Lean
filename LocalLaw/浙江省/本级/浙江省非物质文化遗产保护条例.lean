import Std

/- 《浙江省非物质文化遗产保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2007-05-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省非物质文化遗产保护条例»

/- 原文
第十八条　符合下列条件的公民，可以申请或者被推荐为非物质文化遗产代表性传承人：
（一）掌握某项非物质文化遗产的表演艺术、传统工艺、制作技艺等表现形态；
（二）在一定区域内被公认具有代表性或者较大影响；
（三）积极开展传承活动，培养后继人才。
-/

/- 公民申请或被推荐。须掌握相关表现形态，在一定区域被公认有代表性或较大影响，并积极传承和培养后继人才。 -/
def citizenInheritorEligible (mastersForm recognizedRepresentative recognizedInfluential
    transmits trainsSuccessors : Bool) : Bool :=
  mastersForm && (recognizedRepresentative || recognizedInfluential) &&
    transmits && trainsSuccessors

theorem citizen_ineligible_without_successors
    (mastery representative influence transmission : Bool) :
    citizenInheritorEligible mastery representative influence transmission false = false := by
  simp [citizenInheritorEligible]

example : citizenInheritorEligible true false true true true = true := by decide
example : citizenInheritorEligible true true true true false = false := by decide

/- 原文
第二十九条　传统民间艺术特色鲜明，并具有广泛群众基础的区域，可以命名为民间文化艺术之乡。
民间文化艺术之乡由省人民政府文化行政部门命名。
-/

/- 民间文化艺术之乡命名。传统民间艺术特色鲜明且群众基础广泛的区域，可以由省人民政府文化行政部门命名。 -/
inductive FolkArtNamingAuthority where
  | provincialCultureDepartment
  | other

def folkArtTownNamingPermitted (authority : FolkArtNamingAuthority)
    (distinctiveArt broadPublicBase : Bool) : Bool :=
  match authority with
  | .provincialCultureDepartment => distinctiveArt && broadPublicBase
  | .other => false

theorem other_authority_cannot_name (distinctiveArt broadPublicBase : Bool) :
    folkArtTownNamingPermitted .other distinctiveArt broadPublicBase = false := by
  rfl

example : folkArtTownNamingPermitted .provincialCultureDepartment true true = true := by decide
example : folkArtTownNamingPermitted .provincialCultureDepartment true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省非物质文化遗产保护条例»
