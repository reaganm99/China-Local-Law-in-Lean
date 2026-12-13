import Std

/- 《毕节市海绵城市建设管理条例》
毕节市人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市海绵城市建设管理条例»

/- 原文
第六条　县级以上人民政府通过特许经营、财政补贴、政府购买服务等多种方式，鼓励社会资本参与海绵城市建设和运营管理。
-/

/- 社会资本参与。县级以上人民政府可通过特许经营、财政补贴、政府购买服务等方式鼓励社会资本参与建设或运营管理。 -/
def listedParticipationSupport (countyOrAbove privateCapital : Bool) (method activity : Nat) : Bool :=
  -- 方式依次为特许经营、财政补贴、政府购买服务，活动依次为建设、运营管理。
  countyOrAbove && privateCapital &&
    ((method == 1) || (method == 2) || (method == 3)) &&
    ((activity == 1) || (activity == 2))

theorem purchaseOfOperationServicesListed : listedParticipationSupport true true 3 2 = true := rfl

example : listedParticipationSupport true true 2 1 = true := rfl
example : listedParticipationSupport false true 3 2 = false := rfl

/- 原文
第二十八条　建设、勘察、设计、施工、监理、工程质量检测等单位违反本条例规定，依照有关法律、法规的规定由县级以上人民政府住房城乡建设主管部门记入建筑市场信用记录。
-/

/- 建筑市场信用记录。涉及条文覆盖的单位违反条例，县级以上住房城乡建设主管部门依有关法律法规记入建筑市场信用记录。 -/
def recordBuildingMarketCredit
    (coveredEntity violation competentDepartment legalBasis : Bool) : Bool :=
  violation && coveredEntity && competentDepartment && legalBasis

theorem noEntryUnderArticleWithoutViolation (entity department basis : Bool) :
    recordBuildingMarketCredit entity false department basis = false := rfl

example : recordBuildingMarketCredit true true true true = true := rfl
example : recordBuildingMarketCredit true true true false = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市海绵城市建设管理条例»
