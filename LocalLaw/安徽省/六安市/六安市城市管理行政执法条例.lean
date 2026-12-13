import Std

/- 《六安市城市管理行政执法条例》
六安市人民代表大会常务委员会 · 索引公布日 2020-11-30，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
-/

namespace LocalLaw.«安徽省».«六安市».«六安市城市管理行政执法条例»

/- 原文
第二十八条　乡镇人民政府、街道办事处、居（村）民委员会应当在调查取证、文书送达、行政强制等方面，配合城市管理行政执法部门开展执法工作。
-/

/- 明示主体与配合事项。属地三类组织在明示事项上配合城管行政执法部门 -/
inductive LocalBody where
  | township | subdistrict | neighborhoodOrVillage | other
inductive EnforcementMatter where
  | evidence | service | administrativeCompulsion | other

def listedCooperationRequired (body : LocalBody) (matter : EnforcementMatter)
    (forCityEnforcement : Bool) : Bool :=
  forCityEnforcement &&
    (match body with
    | .township | .subdistrict | .neighborhoodOrVillage => true
    | .other => false) &&
    (match matter with
    | .evidence | .service | .administrativeCompulsion => true
    | .other => false)

theorem localCooperationRequired (body : LocalBody) (matter : EnforcementMatter)
    (listed : body = .township ∨ body = .subdistrict ∨ body = .neighborhoodOrVillage)
    (covered : matter = .evidence ∨ matter = .service ∨ matter = .administrativeCompulsion) :
    listedCooperationRequired body matter true = true := by
  rcases listed with rfl | rfl | rfl <;> rcases covered with rfl | rfl | rfl <;> rfl

example : listedCooperationRequired .township .service true = true := rfl
example : listedCooperationRequired .other .evidence true = false := rfl

/- 原文
第二十九条　城市管理行政执法部门作出的行政处罚决定书依法通过有关信息平台公开，并可以根据国家有关规定将当事人违法信息录入信用信息系统，进行失信惩戒。
-/

/- 行政处罚决定的公开与录入。城管行政处罚决定书依法经平台公开，信用录入另依国家规定 -/
def publicationAndCreditEntry (cityPenaltyDecision lawfulPublication nationalRulesPermit :
    Bool) : Bool × Bool :=
  (cityPenaltyDecision && lawfulPublication, cityPenaltyDecision && nationalRulesPermit)

theorem publicationIndependentOfCreditEntry (cityPenaltyDecision lawfulPublication : Bool)
    (issued : cityPenaltyDecision = true) (lawful : lawfulPublication = true) :
    publicationAndCreditEntry cityPenaltyDecision lawfulPublication false = (true, false) := by
  subst cityPenaltyDecision
  subst lawfulPublication
  rfl

example : publicationAndCreditEntry true true true = (true, true) := rfl
example : publicationAndCreditEntry false true true = (false, false) := rfl

end LocalLaw.«安徽省».«六安市».«六安市城市管理行政执法条例»
