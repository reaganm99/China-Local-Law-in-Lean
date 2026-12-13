import Std

/- 《上海市住房租赁条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
-/

namespace LocalLaw.«上海市».«本级».«上海市住房租赁条例»

/- 原文
第四十八条　集中出租房屋供他人居住，出租房间或者居住人数达到规定数量的，出租人应当建立管理制度，明确管理人员，落实安全管理责任，建立信息登记簿或者登记系统，并将相关登记信息报送公安部门。具体规定由市公安部门会同住房城乡建设管理、房屋管理、消防救援等部门和机构制定。
-/

/- 集中出租人登记和报送的触发门槛。门槛由具体规定给定，房间数或居住人数任一达标即可。 -/
def registrationRequired (concentrated residential : Bool)
    (rooms residents roomThreshold residentThreshold : Nat) : Bool :=
  concentrated && residential &&
    (decide (roomThreshold ≤ rooms) || decide (residentThreshold ≤ residents))

theorem residentThresholdTriggersRegistration (rooms residents roomThreshold residentThreshold : Nat)
    (reached : residentThreshold ≤ residents) :
    registrationRequired true true rooms residents roomThreshold residentThreshold = true := by
  simp [registrationRequired, reached]

example : registrationRequired true true 2 10 5 10 = true := by decide
example : registrationRequired true true 2 9 5 10 = false := by decide

/- 原文
第六十二条　对本条例规定应当由房屋管理部门行使的行政处罚权及相关的行政检查权和行政强制权，由城管执法部门以及街道办事处、乡镇人民政府依法实施。
-/

/- 行政处罚及相关检查和强制的实施机关。以本条例规定的房管处罚权及其相关检查、强制权为范围，限定法定实施机关类别。 -/
inductive HousingPower
  | penalty | inspection | compulsion

inductive HousingEnforcer
  | urbanManagement | subdistrict | township | other

def housingEnforcerEligible (power : HousingPower) (assignedToHousing relatedToPenalty lawful : Bool)
    (enforcer : HousingEnforcer) : Bool :=
  lawful && (match power with
    | .penalty => assignedToHousing
    | .inspection | .compulsion => assignedToHousing && relatedToPenalty) &&
    (match enforcer with
    | .other => false
    | _ => true)

theorem subdistrictMayExerciseCoveredPower (power : HousingPower) :
    housingEnforcerEligible power true true true .subdistrict = true := by
  cases power <;> rfl

example : housingEnforcerEligible .inspection true true true .township = true := rfl
example : housingEnforcerEligible .inspection true false true .township = false := rfl

end LocalLaw.«上海市».«本级».«上海市住房租赁条例»


/- 《上海市住房租赁条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
-/

namespace LocalLaw.«上海市».«本级».«上海市住房租赁条例».Extra9

/- 原文
第九条　本市通过新增国有建设用地和利用已有国有建设用地建设租赁住房、在新建商品住房项目中配建租赁住房、利用非居住存量房屋改建租赁住房、利用集体建设用地建设租赁住房以及将闲置住房出租等方式，多渠道增加租赁住房供给。
-/

/- 全文。多途径增加租赁住房，含使用国有或集体土地、配建改建及出租闲置住房。 -/
def rentalHousingSupply9 (municipalProgram stateLand commercialProject convertedNonresidential collectiveLand vacantRental : Bool) : Bool := municipalProgram && (stateLand || commercialProject || convertedNonresidential || collectiveLand || vacantRental)
theorem rentalHousingSupply9Positive : rentalHousingSupply9 true false false false false true = true := rfl
example : rentalHousingSupply9 true false false false false true = true := rfl
example : rentalHousingSupply9 false false false false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市住房租赁条例».Extra9
