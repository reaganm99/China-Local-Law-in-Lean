import Std

/- 《嘉兴市西塘古镇保护条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市西塘古镇保护条例»

/- 原文
第二条　西塘古镇的规划、建设、管理和利用等活动，适用本条例。
本条例所称的西塘古镇，是指《嘉善县西塘中国历史文化名镇保护规划》确定的古镇核心保护范围和古镇建设控制地带组成的区域。
法律、法规对文物、非物质文化遗产和古树名木保护有特别规定的，依照其规定执行。
-/

/- 前两款所列典型活动及范围。在保护规划确定的核心保护范围或建设控制地带内进行规划、建设、管理或利用活动时适用条例 -/
inductive ListedTownActivity where
  | planning | construction | management | use

def townActivityCovered (activity : ListedTownActivity) (inCore inControlZone : Bool) : Bool :=
  match activity with
  | .planning | .construction | .management | .use => inCore || inControlZone

theorem controlZoneActivityCovered (activity : ListedTownActivity) :
    townActivityCovered activity false true = true := by
  cases activity <;> rfl

example : townActivityCovered .construction true false = true := rfl
example : townActivityCovered .use false false = false := rfl

/- 原文
第二十条　本条例所称的传统风貌建筑，是指除文物、历史建筑以外，经嘉善县人民政府确定公布，空间格局、景观形态、建筑样式等具有一定保护价值和建成历史，能够反映西塘古镇历史风貌、文化内涵和地方特色的建筑物、构筑物。
-/

/- 传统风貌建筑定义。对建筑物或构筑物，结合文物和历史建筑排除项、县政府确定公布、保护价值、建成历史及风貌文化特色判断 -/
def traditionalCharacterBuilding (culturalRelic historicBuilding countyListed protectionValue
    constructionHistory reflectsTownCharacter : Bool) : Bool :=
  !culturalRelic && !historicBuilding && countyListed && protectionValue &&
  constructionHistory && reflectsTownCharacter

theorem historicBuildingExcluded (culturalRelic countyListed protectionValue constructionHistory
    reflectsTownCharacter : Bool) :
    traditionalCharacterBuilding culturalRelic true countyListed protectionValue
      constructionHistory reflectsTownCharacter = false := by
  simp [traditionalCharacterBuilding]

example : traditionalCharacterBuilding false false true true true true = true := rfl
example : traditionalCharacterBuilding false false false true true true = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市西塘古镇保护条例»
