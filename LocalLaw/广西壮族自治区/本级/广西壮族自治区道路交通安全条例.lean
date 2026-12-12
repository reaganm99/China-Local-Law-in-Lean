import Std

/- 《广西壮族自治区道路交通安全条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2023-11-24
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区道路交通安全条例»

/- 原文
第十四条　机动车所有人在登记时提供的实际住所地址或者所有人姓名（单位名称）、联系方式发生变更的，应当自变更之日起十日内，向登记该机动车的公安机关交通管理部门或者农业机械安全监督管理机构备案。
-/

/- 机动车登记事项变更备案。登记时提供的实际住所地址、姓名或单位名称、联系方式发生任一变更，须在十日内向原登记机关备案。 -/
def filingDeficient (address name contact originalAgency : Bool) (elapsedDays : Nat) : Prop :=
  (address = true ∨ name = true ∨ contact = true) ∧
    (originalAgency = false ∨ 10 < elapsedDays)

theorem contactChangeLateFiling (address name contact : Bool) (elapsedDays : Nat)
    (hc : contact = true) (hl : 10 < elapsedDays) :
    filingDeficient address name contact true elapsedDays :=
  ⟨Or.inr (Or.inr hc), Or.inr hl⟩

example : filingDeficient false false true true 11 := by unfold filingDeficient; decide
example : filingDeficient true false false false 10 := by unfold filingDeficient; decide
example : ¬ filingDeficient true false false true 10 := by unfold filingDeficient; decide
example : ¬ filingDeficient false false false false 11 := by unfold filingDeficient; decide

/- 原文
第二十二条　规划、城市道路主管部门在审批城市道路沿线的大型建筑以及其他重大建设项目时，应当会同公安机关交通管理等部门组织进行交通影响评价。经评价不符合城市道路交通安全管理规划的，应当进行调整，无法调整或者调整后达不到要求的，不予批准。
-/

/- 城市道路沿线大型建筑和其他重大建设项目的交通影响评价。经评价不符合交通安全管理规划的项目应当调整，无法调整或者调整后仍不达标的，不予批准。 -/
inductive TrafficAdjustment where
  | impossible
  | pending
  | completed (meetsRequirements : Bool)

def trafficApprovalBar (initiallyConforms : Bool) (adjustment : TrafficAdjustment) : Prop :=
  initiallyConforms = false ∧
    match adjustment with
    | .impossible => True
    | .pending => False
    | .completed meetsRequirements => meetsRequirements = false

theorem impossibleAdjustmentBarsApproval (initiallyConforms : Bool)
    (h : initiallyConforms = false) :
    trafficApprovalBar initiallyConforms .impossible := ⟨h, True.intro⟩

example : trafficApprovalBar false .impossible := by unfold trafficApprovalBar; decide
example : trafficApprovalBar false (.completed false) := by unfold trafficApprovalBar; decide
example : ¬ trafficApprovalBar false (.completed true) := by unfold trafficApprovalBar; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区道路交通安全条例»
