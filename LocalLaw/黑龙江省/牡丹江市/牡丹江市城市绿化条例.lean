import Std

/- 《牡丹江市城市绿化条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市城市绿化条例»

/- 原文
第二十四条　任何单位和个人不得擅自砍伐城市树木。因下列情形需要砍伐的，应当经市城市绿化行政主管部门批准：
（一）城市建设、改造需要且无移植价值的；
（二）树木严重倾斜，妨碍交通或者危及人身、建筑物及其他设施安全的；
（三）树木发生严重病虫害已经无法挽救的；
（四）树木已经死亡的。
按照前款第（一）项砍伐城市树木的，每砍伐一株应当补植五株以上树木，并交纳补偿费用。
-/

/- 第二款城市建设、改造所需且无移植价值的砍伐。按该情形砍伐时，每株至少补植五株，并交纳补偿费用。 -/
def constructionFellingCompliant
    (constructionFelling : Bool) (felled replanted : Nat) (paid : Bool) : Prop :=
  constructionFelling = true → 5 * felled ≤ replanted ∧ paid = true

theorem construction_felling_requires_replanting_and_payment
    (felled replanted : Nat) (paid : Bool)
    (h : constructionFellingCompliant true felled replanted paid) :
    5 * felled ≤ replanted ∧ paid = true :=
  h rfl

example : constructionFellingCompliant true 2 10 true := by
  intro _
  decide

example : ¬ constructionFellingCompliant true 2 9 true := by
  intro h
  have hCount := (h rfl).1
  exact (by decide : ¬ 5 * 2 ≤ 9) hCount

example : ¬ constructionFellingCompliant true 2 10 false := by
  intro h
  cases (h rfl).2

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市城市绿化条例»


/- 《牡丹江市城市绿化条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市城市绿化条例».Extra29

/- 原文
第二十九条　市、区人民政府界定的旧住宅区内，树木危及人身、建筑物安全需要修剪、砍伐的，或者树木发生严重病虫害无法挽救和已经死亡需要砍伐的，如业主未委托物业服务企业或者其他养护管理单位且无法自行修剪、砍伐，由该住宅区所在街道办事处、镇人民政府报告城市绿化行政主管部门，城市绿化行政主管部门负责修剪、砍伐。
-/

/- 政府界定的旧住宅区内需要处理的树木。旧住宅区内树木危及人身或建筑物安全而需修剪或砍伐，或者严重病虫害无法挽救的树木或死树需要砍伐，且业主既未委托物业服务企业或其他养护管理单位又无法自行处理时，由所在街道办事处或镇人民政府报告城市绿化行政主管部门，由该主管部门处理。 -/
inductive TreeCondition where
  | safetyHazard (needsPruningOrFelling : Bool)
  | unsalvageablePestOrDisease (needsFelling : Bool)
  | dead (needsFelling : Bool)
  | other

structure Duties where
  localOfficeReportsToGreeningAuthority : Bool
  greeningAuthorityPrunesOrFells : Bool

def requiredDuties (inDesignatedOldResidentialArea delegated canHandle : Bool)
    (tree : TreeCondition) : Duties :=
  let needsWork := match tree with
    | .safetyHazard needed | .unsalvageablePestOrDisease needed | .dead needed => needed
    | .other => false
  let required := inDesignatedOldResidentialArea && needsWork && !delegated && !canHandle
  ⟨required, required⟩

theorem qualifyingTreeTriggersReportAndHandling (tree : TreeCondition)
    (inArea delegated canHandle : Bool)
    (h : requiredDuties inArea delegated canHandle tree =
         ⟨true, true⟩) : inArea = true ∧ delegated = false ∧ canHandle = false := by
  cases tree <;> cases inArea <;> cases delegated <;> cases canHandle <;>
    simp_all [requiredDuties]

example : requiredDuties true false false (.dead true) = ⟨true, true⟩ := rfl
example : requiredDuties true true false (.safetyHazard true) = ⟨false, false⟩ := rfl
example : requiredDuties true false true (.unsalvageablePestOrDisease true) =
    ⟨false, false⟩ := rfl

/- 原文
第三十九条　本条例所称中心城区，在牡丹江市国土空间总体规划实施前，是指牡丹江市城市总体规划所确定的中心城区范围，东至牡丹江、东小河和大湾组团东部边界，南至鹤大高速公路和新兴组团南部边界，西至绥满高速公路，北至北山；在牡丹江市国土空间总体规划实施后，是指牡丹江市国土空间总体规划所确定的中心城区范围。
-/

/- 中心城区范围及规划实施前后的认定依据。国土空间总体规划实施前依城市总体规划及条文明列的四至认定，实施后依国土空间总体规划确定的范围认定。 -/
structure FormerBoundaries where
  east : List String
  south : List String
  west : List String
  north : List String

def formerBoundaries : FormerBoundaries :=
  ⟨["牡丹江", "东小河", "大湾组团东部边界"],
   ["鹤大高速公路", "新兴组团南部边界"], ["绥满高速公路"], ["北山"]⟩

def inCentralArea (spatialPlanImplemented inCityPlan inSpatialPlan : Bool) : Bool :=
  if spatialPlanImplemented then inSpatialPlan else inCityPlan

theorem implementedSpatialPlanControlsCentralArea (inCityPlan inSpatialPlan : Bool) :
    inCentralArea true inCityPlan inSpatialPlan = inSpatialPlan := rfl

example : inCentralArea false true false = true := rfl
example : inCentralArea true true false = false := rfl
example : formerBoundaries.north = ["北山"] := rfl

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市城市绿化条例».Extra29
