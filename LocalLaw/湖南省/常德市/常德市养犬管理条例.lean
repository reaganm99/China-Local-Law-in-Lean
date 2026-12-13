import Std

/- 《常德市养犬管理条例》
常德市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
-/

namespace LocalLaw.«湖南省».«常德市».«常德市养犬管理条例»

/- 原文
第二条　养犬按照严格管理区和一般管理区实行分区域管理制度。严格管理区包括城市和县城的建成区，以及县级以上人民政府划定的其他区域。严格管理区以外为一般管理区。
-/

/- 养犬分区。城市或县城建成区及县级以上政府另行划定区域，均属严格管理区 -/
def strictDogZone (urbanOrCountyBuiltUp designatedByCountyOrAbove : Bool) : Bool :=
  urbanOrCountyBuiltUp || designatedByCountyOrAbove

def generalDogZone (urbanOrCountyBuiltUp designatedByCountyOrAbove : Bool) : Bool :=
  !(strictDogZone urbanOrCountyBuiltUp designatedByCountyOrAbove)

theorem generalZone_of_noStrictBasis :
    generalDogZone false false = true := by decide

example : generalDogZone true false = false := by decide
example : generalDogZone false true = false := by decide

/- 原文
第十二条　除残疾人携带扶助犬外，禁止携带犬只进入以下公共区域：
（一）机关和事业单位办公区、学校教学区、学生宿舍区和食堂、幼儿园、托儿所、未成年人校外教育培训场所、医院（动物诊疗机构除外）等公共区域；
（二）博物馆、展览馆、青少年宫、音乐厅、图书馆、影剧院等公共文化娱乐场所；
（三）举办重大活动的管控区域；
（四）公共汽车、火车、客船等客运公共交通工具和候车室、候机室、候船室等候客场所；
（五）法律、法规、规章规定禁止进入的其他场所。
前款规定以外的其他场所，场所管理人可以设置明显标识，禁止携犬进入。
-/

/- 第一款列举区域的携犬限制。法定禁入区域禁止携犬进入，残疾人携带扶助犬除外 -/
def listedVenueDogEntryProhibited
    (listedVenue handlerHasDisability dogIsAssistanceDog : Bool) : Bool :=
  listedVenue && !(handlerHasDisability && dogIsAssistanceDog)

theorem listedVenue_assistanceDogException :
    listedVenueDogEntryProhibited true true true = false := by decide

example : listedVenueDogEntryProhibited true true false = true := by decide
example : listedVenueDogEntryProhibited false false false = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市养犬管理条例»


/- 《常德市养犬管理条例》
常德市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
-/

namespace LocalLaw.«湖南省».«常德市».«常德市养犬管理条例».Extra21

/- 原文
第二十一条　军事机关、公安机关、应急管理部门以及动物园、专业表演团体、科研机构等单位因特定用途饲养犬只的，不适用本条例。
-/

/- 单位因特定用途养犬的适用例外。条文列举的单位因特定用途养犬时排除本条例适用。未列名单位是否属于条文的等单位由外部认定。 -/
inductive Keeper where
  | militaryOrgan | publicSecurityOrgan | emergencyManagementDepartment
  | zoo | professionalPerformanceGroup | researchInstitution
  | otherUnit (recognizedUnderArticle : Bool)
  | individual

def coveredUnit (keeper : Keeper) : Bool :=
  match keeper with
  | .militaryOrgan | .publicSecurityOrgan | .emergencyManagementDepartment
  | .zoo | .professionalPerformanceGroup | .researchInstitution => true
  | .otherUnit recognized => recognized
  | .individual => false

def exemptUnderArticle (keeper : Keeper) (specificPurpose : Bool) : Bool :=
  coveredUnit keeper && specificPurpose

theorem exemptionRequiresCoveredUnitAndSpecificPurpose
    (keeper : Keeper) (specificPurpose : Bool) :
    exemptUnderArticle keeper specificPurpose = true ↔
      coveredUnit keeper = true ∧ specificPurpose = true := by
  simp [exemptUnderArticle]

example : exemptUnderArticle .zoo true = true := by decide
example : exemptUnderArticle .zoo false = false := by decide
example : exemptUnderArticle .individual true = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市养犬管理条例».Extra21
