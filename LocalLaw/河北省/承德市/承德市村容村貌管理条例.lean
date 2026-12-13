import Std

/- 《承德市村容村貌管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
-/

namespace LocalLaw.«河北省».«承德市».«承德市村容村貌管理条例»

/- 原文
第二十九条　根据需要农村规划建设的停车场所等公共设施,建设单位或者个人应当向乡、镇人民政府提出申请,由乡、镇人民政府报市、县人民政府自然资源和规划主管部门核发建设规划许可证。
村庄内停放车辆要在规定的停车位置有序停放,不得妨碍交通、影响村容村貌。
-/

/- 村庄停车。村庄车辆停放须在规定位置且有序，不得妨碍交通或影响村容村貌。 -/
def compliantVillageParking (designated orderly obstructsTraffic harmsAppearance : Bool) : Bool :=
  designated && orderly && !obstructsTraffic && !harmsAppearance

theorem trafficObstructionPrecludesCompliantParking (designated orderly harmsAppearance : Bool) :
    compliantVillageParking designated orderly true harmsAppearance = false := by
  simp [compliantVillageParking]

example : compliantVillageParking true true false false = true := by decide
example : compliantVillageParking true true false true = false := by decide

/- 原文
第三十四条　违反本条例第十二条第一款规定,农村新建、改建、扩建项目不按照村庄规划许可规定进行建设的,由乡、镇人民政府责令停止建设,限期改正;逾期不改正的,可以拆除。
-/

/- 村庄规划许可违法建设的拆除条件。第十二条第一款所指的不按许可建设项目，在责令限期改正后逾期未改正的，可以拆除。 -/
def removalPermitted (violatesPermit correctionOrdered overdue corrected : Bool) : Bool :=
  violatesPermit && correctionOrdered && overdue && !corrected

theorem unexpiredPeriodPrecludesRemoval (violatesPermit correctionOrdered corrected : Bool) :
    removalPermitted violatesPermit correctionOrdered false corrected = false := by
  simp [removalPermitted]

example : removalPermitted true true true false = true := by decide
example : removalPermitted true true true true = false := by decide

end LocalLaw.«河北省».«承德市».«承德市村容村貌管理条例»


/- 《承德市村容村貌管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
-/

namespace LocalLaw.«河北省».«承德市».«承德市村容村貌管理条例».Extra9

/- 原文
第九条　编制村庄规划要充分考虑村域生态、生产和生活空间,统筹安排村庄生活、生产、公益事业、基础设施和公共服务设施等用地及建设管理。
-/

/- 村庄规划。审查三类空间是否纳入考虑，并检查用地与建设管理是否统筹。 -/
def villagePlanChecklist (ecology production living land construction : Bool) : Bool :=
  ecology && production && living && land && construction

theorem missingConstructionCoordination (ecology production living land : Bool) :
    villagePlanChecklist ecology production living land false = false := by
  simp [villagePlanChecklist]

example : villagePlanChecklist true true true true true = true := rfl
example : villagePlanChecklist true true false true true = false := rfl

/- 原文
第三十五条　违反本条例第十三条第（一）项、第（二）项规定,擅自在临街的庭院围墙外搭建厕所、畜禽圈舍等或临街搭建堆放杂物的其他设施的,由乡级人民政府责令限期拆除,可处以罚款。
-/

/- 临街违规搭建的处理。按第十三条指定各项成立、未经许可及设施类型判断限期拆除和可罚性。 -/
inductive StreetFixture where
  | toilet | animalPen | storage | other
  deriving DecidableEq

def article35Applies (referencedViolation unauthorized streetFacing outsideWall : Bool)
    (fixture : StreetFixture) : Bool :=
  referencedViolation && unauthorized && streetFacing &&
    (match fixture with
     | .toilet | .animalPen => outsideWall
     | .storage => true
     | .other => false)

def townshipResponses (applies : Bool) : Bool × Bool :=
  if applies then (true, true) else (false, false)

theorem streetCourtyardToilet :
    townshipResponses (article35Applies true true true true .toilet) = (true, true) := rfl

example : townshipResponses (article35Applies true true true false .storage) = (true, true) := rfl
example : townshipResponses (article35Applies true false true true .animalPen) = (false, false) := rfl

/- 原文
第四十二条　违反本条例规定的其他行为,法律、法规和本省地方性法规已有规定的,从其规定。
-/

/- 其他违法行为的适用规范。检查其他违反本条例的行为是否已有列举类型规范。 -/
def referToExistingRule (otherViolation statute regulation provincial : Bool) : Bool :=
  otherViolation && (statute || regulation || provincial)

theorem existingProvincialRuleApplies (statute regulation : Bool) :
    referToExistingRule true statute regulation true = true := by
  simp [referToExistingRule]

example : referToExistingRule true false false true = true := rfl
example : referToExistingRule true false false false = false := rfl

end LocalLaw.«河北省».«承德市».«承德市村容村貌管理条例».Extra9
