import Std

/- 《盐城市残疾人保障条例》
盐城市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市残疾人保障条例»

/- 原文
第三十一条　市、县（市、区）人民政府以及镇人民政府、街道办事处应当举办、鼓励社会兴办残疾人福利企业，集中安排残疾人就业。
在同等条件下，政府采购应当优先购买残疾人福利性单位的产品和服务。
-/

/- 第二款的政府采购优先规则。同等采购条件下，残疾人福利性单位的产品或服务触发优先购买义务。 -/
def welfareProcurementPriority (equalTerms welfareProvider offersProduct offersService : Bool) : Bool :=
  equalTerms && welfareProvider && (offersProduct || offersService)

theorem preferWelfareServiceOnEqualTerms :
    welfareProcurementPriority true true false true = true := rfl

example : welfareProcurementPriority true true true false = true := rfl
example : welfareProcurementPriority false true true false = false := rfl
example : welfareProcurementPriority true false false true = false := rfl

/- 原文
第三十九条　文化广电和旅游、体育等部门和残疾人联合会应当重视残疾人文艺、体育人才的培养，为残疾人文艺、体育训练提供支持和帮助。残疾人在参加市级以上集训、演出和比赛期间，所在学校应当保留其学籍，所在单位应当保障其工资福利待遇不变。
教育、财政、人力资源和社会保障、文化广电和旅游、体育等部门和残疾人联合会应当完善残疾人运动员补贴、就学、退役、安置、就业等方面的保障措施。
-/

/- 第一款的集训、演出和比赛期间的学校与单位保障。残疾人参加市级以上集训、演出或比赛期间，所在学校应保留学籍，所在单位应保障工资福利待遇。 -/
inductive SupportedEvent where
  | training | performance | competition | other

def eventProtection (disabled cityLevelOrAbove attending hasSchool hasEmployer : Bool)
    (event : SupportedEvent) : Bool × Bool :=
  let covered := match event with
    | .training | .performance | .competition => true
    | .other => false
  let eligible := disabled && cityLevelOrAbove && attending && covered
  (eligible && hasSchool, eligible && hasEmployer)

theorem competitionPreservesSchoolEnrollment :
    eventProtection true true true true false .competition = (true, false) := rfl

example : eventProtection true true true false true .performance = (false, true) := rfl
example : eventProtection true false true true true .training = (false, false) := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市残疾人保障条例»
