import Std

/- 《浙江省安全生产条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-11-24，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
-/

namespace LocalLaw.«浙江省».«本级».«浙江省安全生产条例»

/- 原文
第十三条　生产经营单位主要负责人是本单位安全生产第一责任人，对本单位安全生产工作全面负责。
生产经营单位主要负责人应当履行《中华人民共和国安全生产法》和其他法律、法规规定的职责，每季度研究安全生产工作并组织全面检查，每年通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报安全生产工作情况。
-/

/- 主要负责人的周期性履职。每季度研究并组织全面检查，每年向从业人员通报。仅建模本条列明的周期性职责。 -/
def periodicCompliance (studied inspected : Fin 4 → Bool) (reported : Bool) : Prop :=
  (∀ quarter, studied quarter = true ∧ inspected quarter = true) ∧ reported = true

theorem missingInspectionPreventsPeriodicCompliance (studied inspected : Fin 4 → Bool)
    (reported : Bool) (quarter : Fin 4) (missing : inspected quarter = false) :
    ¬ periodicCompliance studied inspected reported := by
  intro compliance
  have completed := (compliance.1 quarter).2
  rw [missing] at completed
  cases completed

example : periodicCompliance (fun _ => true) (fun _ => true) true :=
  ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

example : ¬ periodicCompliance (fun _ => true) (fun _ => false) true :=
  missingInspectionPreventsPeriodicCompliance _ _ _ 0 rfl

/- 原文
第二十八条　小微企业园运营单位应当与园区内生产经营单位签订安全生产管理协议，明确各自的安全生产管理职责和应当采取的安全措施，并指定安全生产管理人员进行安全检查与协调。
-/

/- 小微企业园运营单位的管理职责。建模签订协议、明确双方职责和应采取措施，以及指定管理人员负责检查和协调。 -/
def parkCompliance (agreement responsibilities measures assigned checks coordinates : Bool) : Bool :=
  agreement && responsibilities && measures && assigned && checks && coordinates

theorem missingCoordinationPreventsParkCompliance (agreement responsibilities measures assigned checks : Bool) :
    parkCompliance agreement responsibilities measures assigned checks false = false := by
  simp [parkCompliance]

example : parkCompliance true true true true true true = true := rfl

example : parkCompliance true true false true true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省安全生产条例»
