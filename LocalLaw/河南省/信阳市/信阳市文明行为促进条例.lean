import Std

/- 《信阳市文明行为促进条例》
信阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市文明行为促进条例»

/- 原文
第十五条　公民应当文明养犬，遵守以下规定：
（一）携犬出户采取束犬链（绳）等安全措施，主动避让他人，即时清理犬只排泄的粪便；
（二）不携带除导盲犬、扶助犬等特种犬之外的犬只乘坐公共交通工具，或者进入学校、医院、商场、餐馆等公共场所；
（三）不遗弃犬只；
（四）在物业管理区域内禁止饲养烈性犬、大型犬；
（五）法律、法规规定的其他行为。
-/

/- 第十五条第二项所列公共交通工具和公共场所。携犬乘坐公共交通工具或者进入条文所列公共场所的禁令排除导盲犬、扶助犬等特种犬。 -/
def dogAccessProhibited (publicTransit : Bool) (listedPublicPlace : Bool) (specialDog : Bool) : Bool :=
  (publicTransit || listedPublicPlace) && !specialDog

theorem specialDogExcepted (publicTransit : Bool) (listedPublicPlace : Bool) (specialDog : Bool)
    (h : specialDog = true) : dogAccessProhibited publicTransit listedPublicPlace specialDog = false := by
  simp [dogAccessProhibited, h]

example : dogAccessProhibited true false false = true := by decide
example : dogAccessProhibited true false true = false := by decide

/- 原文
第三十三条　市、县（区）人民政府及有关部门、精神文明建设指导委员会及其办事机构，对获得道德模范、优秀志愿者等称号或者文明行为受到县级以上表彰的，依法记入个人信用记录，纳入公共信用信息平台。
行政执法部门对违反本条例规定，情节严重、社会影响恶劣、拒不执行处罚决定的不文明行为，应当及时报送公共信用信息平台。
-/

/- 第三十三条第二款的行政执法部门报送义务。违反本条例且情节严重、社会影响恶劣、拒不执行处罚决定的，应当及时报送公共信用信息平台。 -/
def creditReportRequired (violatesRule : Bool) (serious : Bool) (adverseImpact : Bool) (refusal : Bool) : Bool :=
  violatesRule && serious && adverseImpact && refusal

theorem noReportWithoutRefusal (violatesRule : Bool) (serious : Bool) (adverseImpact : Bool) (refusal : Bool)
    (h : refusal = false) : creditReportRequired violatesRule serious adverseImpact refusal = false := by
  simp [creditReportRequired, h]

example : creditReportRequired true true true true = true := by decide
example : creditReportRequired true true true false = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市文明行为促进条例»


/- 《信阳市文明行为促进条例》
信阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市文明行为促进条例».Extra19

/- 原文
第十九条　鼓励公民在清明节、国家公祭日等时段，祭奠英烈，传承红色基因，弘扬大别山精神。
-/

/- 第十九条，清明节和国家公祭日两个明示时段。公民在这两个明示时段祭奠英烈、传承红色基因、弘扬大别山精神受到鼓励；其他时段是否属于等时段留待判断 -/
inductive MemorialPeriod where
  | qingming | nationalMemorialDay | other

def statesEncouragementForCitizenCommemoration : MemorialPeriod → Option Bool
  | .qingming | .nationalMemorialDay => some true
  | .other => none

theorem namedMemorialPeriods :
    statesEncouragementForCitizenCommemoration .qingming = some true ∧
      statesEncouragementForCitizenCommemoration .nationalMemorialDay = some true :=
  ⟨rfl, rfl⟩

example : statesEncouragementForCitizenCommemoration .nationalMemorialDay = some true :=
  rfl
example : statesEncouragementForCitizenCommemoration .other = none := rfl

end LocalLaw.«河南省».«信阳市».«信阳市文明行为促进条例».Extra19


/- 《信阳市文明行为促进条例》
信阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市文明行为促进条例».Extra20

/- 原文
第二十条　鼓励公民无偿献血，自愿捐献造血干细胞、人体器官、组织。
-/

/- 公民献血和其他列举捐献的倡导范围。鼓励公民无偿献血，鼓励公民自愿捐献造血干细胞、人体器官或人体组织 -/
inductive DonationKind where
  | blood | hematopoieticStemCells | organ | tissue | other

def donationEncouraged (citizen : Bool) (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  citizen && match kind with
  | .blood => unpaid
  | .hematopoieticStemCells | .organ | .tissue => voluntary
  | .other => false

theorem donationEncouragementBranches :
    donationEncouraged true .blood true true = true ∧
    donationEncouraged true .blood false true = false ∧
    donationEncouraged true .organ true false = false := by decide

example : donationEncouraged true .hematopoieticStemCells true true = true := by decide
example : donationEncouraged true .other true true = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市文明行为促进条例».Extra20
