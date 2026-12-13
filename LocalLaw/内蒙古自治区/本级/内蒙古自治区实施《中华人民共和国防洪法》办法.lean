import Std

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2012-03-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国防洪法》办法»

/- 原文
第十四条　整治河道和修建堤防工程，应当按照规划治导线实施。江河、河段规划治导线的拟定与批准，按照本办法第七条规定的防洪规划编制与批准权限执行。
-/

/- 河道整治、堤防修建及江河、河段规划治导线的拟定与批准。两类工程须遵循规划治导线，江河和河段治导线的拟定批准均转引第七条权限。 -/
inductive FloodWork where
  | riverRegulation | embankment | other

inductive GuidanceLocation where
  | river | riverSection | other

def mustFollowGuidanceLine : FloodWork → Bool
  | .riverRegulation | .embankment => true
  | .other => false

def usesArticleSevenAuthority : GuidanceLocation → Bool
  | .river | .riverSection => true
  | .other => false

theorem riverEmbankmentRequiresGuidance :
    mustFollowGuidanceLine .embankment = true ∧
      usesArticleSevenAuthority .riverSection = true :=
  ⟨rfl, rfl⟩

example : mustFollowGuidanceLine .riverRegulation = true := rfl
example : usesArticleSevenAuthority .other = false := rfl

/- 原文
第二十四条　旗县级以上人民政府设立防汛指挥机构，负责领导、组织、指挥本行政区域的防汛抗洪工作，在本级水行政主管部门设立常设防汛办事机构，具体负责防汛指挥的日常工作。
同一流域内的有关地区要建立防洪协调制度，根据洪涝规律和上下游、左右岸的关系，共同采取措施，互相配合，形成流域联合防洪体系。
-/

/- 旗县级以上政府防汛机构和同一流域有关地区协调。常设办事机构设在本级水行政主管部门，同一流域有关地区建立协调制度。 -/
def permanentOfficeAtWaterDepartment (countyOrAbove sameLevel waterDepartment permanent : Bool) : Bool :=
  countyOrAbove && sameLevel && waterDepartment && permanent

def mustCoordinateFloodControl (sameBasin relevantRegions : Bool) : Bool :=
  sameBasin && relevantRegions

theorem countyOfficeAndBasinCoordination (sameLevel waterDepartment permanent : Bool) :
    (permanentOfficeAtWaterDepartment true sameLevel waterDepartment permanent = true ↔
     sameLevel = true ∧ waterDepartment = true ∧ permanent = true) ∧
      mustCoordinateFloodControl true true = true := by
  simp [permanentOfficeAtWaterDepartment, mustCoordinateFloodControl, and_assoc]

example : permanentOfficeAtWaterDepartment true true true true = true := rfl
example : permanentOfficeAtWaterDepartment true false true true = false := rfl
example : permanentOfficeAtWaterDepartment true true false true = false := rfl
example : mustCoordinateFloodControl false true = false := rfl
example : mustCoordinateFloodControl true false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国防洪法》办法»
