import Std

/- 《宁波市职业教育校企合作促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2020-10-10
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市职业教育校企合作促进条例»

/- 原文
第十四条　市和区县（市）人民政府应当设立职业教育校企合作专项资金。校企合作专项资金应当在年度教育经费预算中单独列支，并用于资助以下校企合作项目或者活动：
（一）合作设置学科专业，研究制定学科专业标准，开发课程体系、教学标准以及教材、教学辅助产品；
（二）联合建立实习实训基地、实验室、生产车间、技能大师工作室等产教联合体，共同参与新兴产业基地、产业技术联盟、技术研究院、产教融合示范园区等协同创新组织建设；
（三）职业院校、企业为学生办理实习、实践期间的意外伤害保险或者实习责任保险；
（四）企业接纳职业院校学生和教师开展实习、实践发生的必要成本支出；
（五）联合开展技术改造、产品研发、科技攻关、科技成果推广和转移转化等活动；
（六）职业院校、企业为学生、教师、员工提供与校企合作相关的培养培训等服务性活动；
（七）其他促进职业教育校企合作的项目或者活动。
职业教育校企合作发展专项资金应当随着经济和社会的发展逐步增长。
职业教育校企合作专项资金用于资助相关合作项目或者活动的，应当由达成合作协议的校企双方通过校企合作信息服务平台共同申报，并向社会公开。市和区县（市）人民政府财政部门应当会同发展改革、教育、审计等行政部门对专项资金的使用情况进行绩效评价监督，并根据评价监督情况对资金投入和使用进行调整。绩效评价监督情况应当向社会公布。
校企合作专项资金使用管理和绩效评价监督的具体办法，由市和区县（市）人民政府另行制定。
-/

/- 第三款专项资金资助项目或者活动的申报和公开。达成合作协议的校企双方通过校企合作信息服务平台共同申报，并向社会公开 -/
def fundApplicationMeetsRequirements
    (agreement jointApplication viaServicePlatform publicDisclosure : Bool) : Bool :=
  agreement && jointApplication && viaServicePlatform && publicDisclosure

theorem fundApplicationMeetsRequirements_iff
    (agreement jointApplication viaServicePlatform publicDisclosure : Bool) :
    fundApplicationMeetsRequirements agreement jointApplication viaServicePlatform
      publicDisclosure = true ↔
    agreement = true ∧ jointApplication = true ∧ viaServicePlatform = true ∧
      publicDisclosure = true := by
  simp [fundApplicationMeetsRequirements, Bool.and_eq_true, and_assoc]

example : fundApplicationMeetsRequirements true true true true = true := by decide
example : fundApplicationMeetsRequirements true true false true = false := by decide
example : fundApplicationMeetsRequirements true false true true = false := by decide

/- 原文
第十七条　职业院校通过校企合作向企业提供技术服务、培训等取得的收入应当纳入学校财务统一核算，并可以按照国家、省、市规定的比例作为绩效工资来源。
职业院校的教师、专业技术人员依法取得的科技成果转化奖励收入不纳入绩效工资和单位工资总额基数。
职业院校及其教师、学生可以将拥有知识产权的技术开发、产品设计等成果，依法在企业作价出资或者入股。
-/

/- 第三款知识产权成果作价出资或者入股。职业院校及其教师、学生可以依法将其拥有知识产权的成果在企业作价出资或者入股 -/
inductive Contributor where
  | vocationalSchool | teacher | student | other
  deriving DecidableEq

def contributionInKindPermitted (contributor : Contributor)
    (ownsIntellectualProperty lawful : Bool) : Bool :=
  (!decide (contributor = .other)) && ownsIntellectualProperty && lawful

theorem contributionInKindPermitted_iff (contributor : Contributor)
    (ownsIntellectualProperty lawful : Bool) :
    contributionInKindPermitted contributor ownsIntellectualProperty lawful = true ↔
      (contributor = .vocationalSchool ∨ contributor = .teacher ∨ contributor = .student) ∧
        ownsIntellectualProperty = true ∧ lawful = true := by
  cases contributor <;> simp [contributionInKindPermitted, Bool.and_eq_true]

example : contributionInKindPermitted .student true true = true := by decide
example : contributionInKindPermitted .teacher false true = false := by decide
example : contributionInKindPermitted .other true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市职业教育校企合作促进条例»
