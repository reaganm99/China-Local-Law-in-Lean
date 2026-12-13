import Std

/- 《内蒙古自治区数字经济促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区数字经济促进条例»

/- 原文
第十八条　自治区人民政府及数据管理、发展改革、科技、工业和信息化、能源、通信管理等有关部门应当系统优化算力基础设施布局，统筹推进通用数据中心、超级计算中心、智能计算中心、边缘数据中心等算力基础设施建设，加强传统数据中心优化升级改造，推动云计算、边缘计算等多元计算协同发展，构建高效协同的数据处理体系，推进绿色算力发展，促进算力一体化、规模化、集约化、绿色化，提升高实时性、非实时性算力保障能力。
-/

/- 算力基础设施布局与建设职责。自治区人民政府及有关部门负有优化算力基础设施布局、统筹推进算力基础设施建设的职责。 -/
def meetsLayoutAndConstruction (optimizedLayout coordinatedConstruction : Bool) : Bool :=
  optimizedLayout && coordinatedConstruction

theorem layoutAndConstructionDuties (optimizedLayout coordinatedConstruction : Bool) :
    meetsLayoutAndConstruction optimizedLayout coordinatedConstruction = true ↔
      optimizedLayout = true ∧ coordinatedConstruction = true := by
  cases optimizedLayout <;> cases coordinatedConstruction <;> decide

example : meetsLayoutAndConstruction true true = true := rfl
example : meetsLayoutAndConstruction true false = false := rfl
example : meetsLayoutAndConstruction false true = false := rfl

/- 原文
第六十七条　旗县级以上人民政府应当将数字经济领域引进的高层次、高技能以及紧缺人才纳入政府人才支持政策体系，为其在职称评定、住房、落户、医疗保障以及配偶就业、子女入学等方面提供支持。
鼓励企业事业组织等培养符合数字经济发展需求的创新型、应用型、复合型人才。推进数字经济相关学科建设，支持高等学校、中等职业学校开设数字经济相关专业、课程，与企业合作办学，共建现代产业学院、联合实验室、实习基地等，培养数字经济相关人才。
-/

/- 引进人才纳入政府人才支持政策体系。旗县级以上人民政府应当将数字经济领域引进的高层次、高技能以及紧缺人才纳入政府人才支持政策体系。 -/
def coveredTalent (introducedInDigitalEconomy highLevel highSkill inShortSupply : Bool) : Bool :=
  introducedInDigitalEconomy && (highLevel || highSkill || inShortSupply)

theorem talentInclusionConditions (introducedInDigitalEconomy highLevel highSkill inShortSupply : Bool) :
    coveredTalent introducedInDigitalEconomy highLevel highSkill inShortSupply = true ↔
      introducedInDigitalEconomy = true ∧
        (highLevel = true ∨ highSkill = true ∨ inShortSupply = true) := by
  cases introducedInDigitalEconomy <;> cases highLevel <;> cases highSkill <;>
    cases inShortSupply <;> decide

example : coveredTalent true false true false = true := rfl
example : coveredTalent true false false true = true := rfl
example : coveredTalent true false false false = false := rfl
example : coveredTalent false true true true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区数字经济促进条例»
