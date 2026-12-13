import Std

/- 《娄底市孙水河保护条例》
娄底市人民代表大会常务委员会 · 索引公布日 2026-10-22，施行日 2026-10-22
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市孙水河保护条例»

/- 原文
第十九条　直接或者间接向孙水河流域水体排放工业废水、医疗污水以及其他按照规定应当取得排污许可证方可排放废水、污水的企业事业单位和其他生产经营者，应当取得入河排污口设置许可和排污许可证；城镇污水集中处理设施的运营单位，也应当取得入河排污口设置许可和排污许可证。
禁止企业事业单位和其他生产经营者无入河排污口设置许可、排污许可证或者违反排污许可证的规定向孙水河流域水体排放前款规定的废水、污水。
-/

/- 第一款，孙水河流域排放许可。许可规定覆盖相关排放单位及城镇污水集中处理设施运营单位。 -/
def article19Compliant (regulatedDischarger treatmentOperator outletPermit dischargePermit : Bool) : Bool :=
  !(regulatedDischarger || treatmentOperator) || (outletPermit && dischargePermit)

theorem article19_requires_both_permits (outlet discharge : Bool) :
    article19Compliant false true outlet discharge = (outlet && discharge) ∧
    article19Compliant true false outlet discharge = (outlet && discharge) := by
  constructor <;> rfl

example : article19Compliant false true true true = true := by decide
example : article19Compliant true false false true = false := by decide

/- 原文
第二十二条　孙水河流域县级以上人民政府应当在孙水河流域依法划定禁止建设畜禽养殖场、养殖小区的区域。禁止建设畜禽养殖场、养殖小区的区域和禁养畜禽的规模应当向社会公布。
禁养区范围内现有的畜禽养殖场、养殖小区，应当依法限期退出。
-/

/- 第二款，禁养区内现有养殖场和养殖小区退出。禁养区内现有的养殖场、小区应当依法限期退出。 -/
def article22ExitRequired (insideZone existingFarm existingCommunity : Bool) : Bool :=
  insideZone && (existingFarm || existingCommunity)

theorem article22_existing_facilities_must_exit (farm community : Bool) :
    article22ExitRequired true farm community = (farm || community) := by rfl

example : article22ExitRequired true false true = true := by decide
example : article22ExitRequired false true true = false := by decide

end LocalLaw.«湖南省».«娄底市».«娄底市孙水河保护条例»


/- 《娄底市孙水河保护条例》
娄底市人民代表大会常务委员会 · 索引公布日 2026-10-22，施行日 2026-10-22
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市孙水河保护条例».Extra45

/- 原文
第四十五条　违反本条例第三十条第二款规定，运输危险化学品的车辆未经批准进入孙水河流域饮用水水源保护区，由孙水河流域县级以上人民政府公安机关责令改正，处五万元以上十万元以下罚款；经批准进入，但未采取适当的防护措施、配备必要的防护用品和应急救援器材的，由孙水河流域县级以上人民政府交通运输主管部门责令改正，处五万元以上十万元以下罚款。
-/

/- 仅建模两类既定违法情形的执法主体、责令改正及罚款幅度。执法机关均属于孙水河流域县级以上人民政府。未经批准进入保护区的由公安机关处理。经批准进入但仍违反法定防护和配备义务的由交通运输主管部门处理。两类情形均须责令改正，罚款为五万元以上十万元以下。 -/
inductive Article45Violation where
  | unauthorizedEntry
  | approvedEntryWithUnmetDuties
  deriving DecidableEq

inductive Article45Authority where
  | publicSecurity
  | transport
  deriving DecidableEq

def article45Authority : Article45Violation → Article45Authority
  | .unauthorizedEntry => .publicSecurity
  | .approvedEntryWithUnmetDuties => .transport

def article45Enforcement (violation : Article45Violation)
    (authority : Article45Authority) (ordersCorrection : Bool) (fineYuan : Nat) : Prop :=
  authority = article45Authority violation ∧ ordersCorrection = true ∧
    50000 ≤ fineYuan ∧ fineYuan ≤ 100000

theorem article45_enforcement (ordersCorrection : Bool) (fineYuan : Nat) :
    (article45Enforcement .unauthorizedEntry .publicSecurity ordersCorrection fineYuan ∧
      article45Enforcement .approvedEntryWithUnmetDuties .transport ordersCorrection fineYuan) ↔
    ordersCorrection = true ∧ 50000 ≤ fineYuan ∧ fineYuan ≤ 100000 := by
  constructor
  · intro h
    exact h.1.2
  · intro h
    exact ⟨⟨rfl, h⟩, ⟨rfl, h⟩⟩

example : article45Enforcement .unauthorizedEntry .publicSecurity true 50000 := by
  unfold article45Enforcement article45Authority
  decide

example : article45Enforcement .approvedEntryWithUnmetDuties .transport true 100000 := by
  unfold article45Enforcement article45Authority
  decide

example : ¬ article45Enforcement .approvedEntryWithUnmetDuties .publicSecurity true 50000 := by
  unfold article45Enforcement article45Authority
  decide

example : ¬ article45Enforcement .unauthorizedEntry .publicSecurity true 100001 := by
  unfold article45Enforcement article45Authority
  decide

end LocalLaw.«湖南省».«娄底市».«娄底市孙水河保护条例».Extra45
