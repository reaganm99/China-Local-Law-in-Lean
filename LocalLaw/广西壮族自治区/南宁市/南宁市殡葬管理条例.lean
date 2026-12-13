import Std

/- 《南宁市殡葬管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市殡葬管理条例»

/- 原文
第四条　依法设立的殡仪馆、火葬场、公墓、骨灰堂是殡葬服务单位，为社会提供殡葬服务。
-/

/- 殡葬服务单位的法定列举。对依法设立并属于殡仪馆、火葬场、公墓、骨灰堂之一的单位，确认条文所列为社会提供殡葬服务的单位身份。 -/
inductive FacilityKind where
  | funeralHome | crematorium | cemetery | columbarium | other

def isListedFuneralServiceUnit (kind : FacilityKind) (lawfullyEstablished : Bool) : Bool :=
  lawfullyEstablished && (match kind with
    | .funeralHome | .crematorium | .cemetery | .columbarium => true
    | .other => false)

theorem listedFuneralServiceUnitRequiresLawfulEstablishment (kind : FacilityKind) :
    isListedFuneralServiceUnit kind false = false := rfl

example : isListedFuneralServiceUnit .columbarium true = true := rfl
example : isListedFuneralServiceUnit .other true = false := rfl
example : isListedFuneralServiceUnit .cemetery false = false := rfl

/- 原文
第二十九条　本条例自2000年9月1日施行。1985年3月14日发布的《南宁市殡葬管理暂行规定》同时废止。
-/

/- 施行日。使用有效公历日期的年月日数值编码，比较原文所定的2000年9月1日。暂行规定于同一日期废止。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def funeralRegulationCommencedBy (dateCode : Nat) : Bool :=
  decide (20000901 ≤ dateCode)

def interimFuneralRulesRepealedBy (dateCode : Nat) : Bool :=
  decide (20000901 ≤ dateCode)

theorem funeralRegulationAndRepealShareBoundary :
    funeralRegulationCommencedBy 20000901 = true ∧
    interimFuneralRulesRepealedBy 20000901 = true ∧
    funeralRegulationCommencedBy 20000831 = false ∧
    interimFuneralRulesRepealedBy 20000831 = false := by
  decide

example : funeralRegulationCommencedBy 20000901 = true := by decide
example : funeralRegulationCommencedBy 20000831 = false := by decide
example : interimFuneralRulesRepealedBy 20000901 = true := by decide
example : interimFuneralRulesRepealedBy 20000831 = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市殡葬管理条例»


/- 《南宁市殡葬管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市殡葬管理条例».Extra10

/- 原文
第十条　因患传染病死亡的，依照《中华人民共和国传染病防治法》的有关规定处理。
-/

/- 法定程序转引。传染病致死事项依法适用传染病防治法。 -/
def communicableDiseaseDeathReferral10 (personDied communicableDiseaseCausedDeath followsCommunicableDiseaseLaw : Bool) : Bool := personDied && communicableDiseaseCausedDeath && followsCommunicableDiseaseLaw
theorem communicableDiseaseDeathReferral10Positive : communicableDiseaseDeathReferral10 true true true = true := rfl
example : communicableDiseaseDeathReferral10 true true true = true := rfl
example : communicableDiseaseDeathReferral10 true false true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市殡葬管理条例».Extra10
