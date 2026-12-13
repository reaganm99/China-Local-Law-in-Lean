import Std

/- 《辽宁省湿地保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省湿地保护条例»

/- 原文
第二十四条　省和泥炭沼泽湿地所在地市、县人民政府应当制定泥炭沼泽湿地保护专项规划，采取有效措施保护泥炭沼泽湿地。
省林业草原主管部门应当会同有关部门，根据泥炭沼泽湿地资源调查情况，建立全省泥炭沼泽湿地资源数据库，掌握泥炭沼泽湿地的分布、面积、泥炭厚度、植被、生物量等数据信息，并按照有关规定向社会公布。
禁止在泥炭沼泽湿地开采泥炭或者擅自开采地下水；禁止将泥炭沼泽湿地蓄水向外排放，因防灾减灾需要的除外。
-/

/- 泥炭沼泽湿地保护专项规划的制定主体。省人民政府及泥炭沼泽湿地所在地的市、县人民政府应制定保护专项规划。 -/
inductive PeatlandGovernment where
  | province | city | county | township

def mustPlanPeatlandProtection (government : PeatlandGovernment) (hasPeatland : Bool) : Bool :=
  match government with
  | .province => true
  | .city | .county => hasPeatland
  | .township => false

theorem countyPlanningDutyIffLocal (hasPeatland : Bool) :
    mustPlanPeatlandProtection .county hasPeatland = true ↔ hasPeatland = true := by
  rfl

example : mustPlanPeatlandProtection .county true = true := by decide
example : mustPlanPeatlandProtection .city false = false := by decide

/- 原文
第三十一条　省和沿海市、县人民政府应当组织有关部门全面保护自然岸线和沿海滩涂，严控陆源污染物直排入海，综合开展退围还滩、退养还滩、外来入侵物种防治、水鸟生态廊道建设，修复滨海湿地生物栖息地，恢复和提升滨海湿地生态系统结构和服务功能。
-/

/- 自然岸线和沿海滩涂保护的组织职责。省人民政府及沿海市、县人民政府应组织有关部门开展本条规定的保护工作。 -/
inductive ShorelineGovernment where
  | province | city | county | township

def mustOrganizeShorelineProtection (government : ShorelineGovernment) (coastal : Bool) : Bool :=
  match government with
  | .province => true
  | .city | .county => coastal
  | .township => false

theorem cityOrganizationDutyIffCoastal (coastal : Bool) :
    mustOrganizeShorelineProtection .city coastal = true ↔ coastal = true := by
  rfl

example : mustOrganizeShorelineProtection .county true = true := by decide
example : mustOrganizeShorelineProtection .city false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省湿地保护条例»
