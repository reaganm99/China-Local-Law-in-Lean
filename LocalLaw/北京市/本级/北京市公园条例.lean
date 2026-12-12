import Std

/-
《北京市公园条例》 · 2002年10月17日通过，2019年7月26日修正
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
-/

namespace LocalLaw.«北京市».«公园条例»

/- 原文 · 第十九条
第十九条  建造公园应当以创造优美的绿色环境为基本任务。公园绿化应当科学合理地配置植物群落，注重生态和景观效应。公园的绿化用地比例应当不少于陆地面积的65％。

已建成公园的绿化用地比例未达到规定标准的，不得新建、扩建各类建筑物、构筑物。
-/

/-- 陆地面积为正，绿化面积与陆地面积使用同一面积单位。 -/
def greenSpaceMeetsMinimum (green land : Nat) : Prop :=
  65 * land ≤ 100 * green

def constructionProhibited (built newOrExpanded : Prop) (green land : Nat) : Prop :=
  built ∧ newOrExpanded ∧ ¬ greenSpaceMeetsMinimum green land

theorem expansionRequiresGreenSpace (green land : Nat) :
    ¬ constructionProhibited True True green land ↔ greenSpaceMeetsMinimum green land := by
  simp [constructionProhibited]

example : ¬ constructionProhibited True True 65 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

example : constructionProhibited True True 64 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

example : ¬ constructionProhibited True False 64 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

/- 原文 · 第二十条
第二十条  公园设计必须确定公园的游人容量，游人人均占有公园的陆地面积不得低于15平方米。

公园主要出入口的位置必须与城市交通和游人走向、流量相适应。公园主要出入口外应当根据规划和交通的需要设置游人集散广场、停车场、自行车存放处。收费公园主要出入口外集散场地的面积不得低于每万人500平方米。

大、中型公园出入口周围50米范围内禁止设置商业、服务业摊点。
-/

/-- 容量取设计游人容量且为正。面积以平方米计，交叉相乘可保留精确比例。 -/
def visitorAreasMeetMinimum (paid : Prop) (capacity land gathering : Nat) : Prop :=
  15 * capacity ≤ land ∧ (paid → 500 * capacity ≤ 10000 * gathering)

/-- 距离以厘米计，5000厘米等于50米。 -/
def entranceStallProhibited (largeOrMedium commercialOrService : Prop)
    (distanceCm : Nat) : Prop :=
  largeOrMedium ∧ commercialOrService ∧ distanceCm ≤ 5000

theorem paidParkNumericRequirements (capacity land gathering distanceCm : Nat) :
    (visitorAreasMeetMinimum True capacity land gathering ∧
      ¬ entranceStallProhibited True True distanceCm) ↔
      (15 * capacity ≤ land ∧ 500 * capacity ≤ 10000 * gathering) ∧ 5000 < distanceCm := by
  simp [visitorAreasMeetMinimum, entranceStallProhibited, Nat.not_le]

example : visitorAreasMeetMinimum True 10000 150000 500 := by simp [visitorAreasMeetMinimum]
example : ¬ visitorAreasMeetMinimum True 10000 149999 500 := by simp [visitorAreasMeetMinimum]
example : ¬ visitorAreasMeetMinimum True 10000 150000 499 := by simp [visitorAreasMeetMinimum]
example : visitorAreasMeetMinimum False 10000 150000 499 := by simp [visitorAreasMeetMinimum]
example : entranceStallProhibited True True 5000 := by simp [entranceStallProhibited]
example : ¬ entranceStallProhibited True True 5001 := by simp [entranceStallProhibited]

/- 原文 · 第二十四条
第二十四条  在公园内进行工程施工的，建设单位应当征得公园管理机构同意，报有关部门批准后方可进行。

在公园内进行工程施工的，不得破坏公园景观及各类设施，不得影响游人游览安全。施工现场用地范围的周边应当进行围挡，围挡设置高度不低于1.8米。对可能影响游人游览安全的，应当设置安全警示标志，并在工程险要处采取有效的安全保障措施。施工结束后，应当恢复原貌。
-/

/-- 高度以厘米计。命题适用于公园内进行的工程施工。 -/
def parkWorkRequirements (managerAgreed authorityApproved enclosed safetyRisk warning protection :
    Prop) (heightCm : Nat) : Prop :=
  managerAgreed ∧ authorityApproved ∧ enclosed ∧ 180 ≤ heightCm ∧
    (safetyRisk → warning ∧ protection)

theorem unsafeWorkNeedsBothSafeguards (managerAgreed authorityApproved enclosed warning
    protection : Prop) (heightCm : Nat) :
    parkWorkRequirements managerAgreed authorityApproved enclosed True warning protection
      heightCm ↔
      managerAgreed ∧ authorityApproved ∧ enclosed ∧ 180 ≤ heightCm ∧
        (warning ∧ protection) := by
  simp [parkWorkRequirements]

example : parkWorkRequirements True True True True True True 180 := by simp [parkWorkRequirements]
example : ¬ parkWorkRequirements True True True True True True 179 := by simp [parkWorkRequirements]
example : ¬ parkWorkRequirements True True True True True False 180 := by simp [parkWorkRequirements]
example : parkWorkRequirements True True True False False False 180 := by simp [parkWorkRequirements]

/- 原文 · 第四十三条
第四十三条  除老年人、残疾人、儿童等使用的手摇、手推轮椅车和儿童车外，其他车辆未经允许不得进入公园。
-/

/-- 使用者是否属于条文列举的群体及其等同情形由适用者认定。 -/
def vehicleEntryProhibited (listedUser listedVehicle permitted : Prop) : Prop :=
  ¬ (listedUser ∧ listedVehicle) ∧ ¬ permitted

theorem unapprovedVehicleException (listedUser listedVehicle : Prop) :
    ¬ vehicleEntryProhibited listedUser listedVehicle False ↔ listedUser ∧ listedVehicle := by
  simp [vehicleEntryProhibited]

example : ¬ vehicleEntryProhibited True True False := by simp [vehicleEntryProhibited]
example : vehicleEntryProhibited True False False := by simp [vehicleEntryProhibited]
example : vehicleEntryProhibited False True False := by simp [vehicleEntryProhibited]
example : ¬ vehicleEntryProhibited False False True := by simp [vehicleEntryProhibited]

end LocalLaw.«北京市».«公园条例»
