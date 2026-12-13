import Std

/- 《湖州市绿色航运条例》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市绿色航运条例»

/- 原文
第十九条　鼓励金融机构提供设备抵押贷款、股权质押贷款、融资租赁、融资担保等金融产品和服务，拓宽融资渠道，合理降低融资成本，支持绿色航运基础设施建设、产业发展。
鼓励保险业金融机构创新绿色智能船舶和船用充换电、加注设施等相关保险产品，合理设置保费和保额，支持绿色智能船舶推广应用。
-/

/- 第二款列明的保险产品。以绿色智能船舶、船用充换电设施或船用加注设施及保险机构身份为条件 -/
def encouragesInsuranceInnovation (insurer greenShip chargingOrSwap bunkering : Bool) : Bool :=
  insurer && (greenShip || chargingOrSwap || bunkering)

theorem insuranceEncouragementConditions (insurer ship charging bunkering : Bool) :
    encouragesInsuranceInnovation insurer ship charging bunkering = true ↔
      insurer = true ∧ (ship = true ∨ charging = true ∨ bunkering = true) := by
  simp [encouragesInsuranceInnovation, or_assoc]

example : encouragesInsuranceInnovation true false true false = true := by decide
example : encouragesInsuranceInnovation false true true true = false := by decide
example : encouragesInsuranceInnovation true false false false = false := by decide

/- 原文
第二十五条　交通运输、生态环境、住房和城乡建设等部门应当对船舶水污染物交付、接收、转运和处置实施联合监管，定期开展联合检查。
交通运输主管部门依法负责船舶水污染物交付、接收的监督管理。
生态环境主管部门依法负责属于危险废物的船舶水污染物及其预处理产物在岸上转运、处置的监督管理。
住房和城乡建设主管部门依法负责船舶生活污水、生活垃圾在岸上转运、处置的监督管理。
公安机关会同有关部门实施绿色航运领域生态警务机制，在职责范围内依法查处船舶水污染物污染环境违法行为。
-/

/- 第二款和第四款。区分船舶水污染物交付接收与船舶生活污水、生活垃圾在岸转运处置 -/
inductive PollutionStage where
  | delivery | receipt | transfer | disposal
inductive ShipWaste where
  | domesticSewage | domesticGarbage | other
inductive SupervisingDepartment where
  | transport | housing
  deriving DecidableEq

def supervisorForSelectedDuties (stage : PollutionStage) (waste : ShipWaste)
    (onshore : Bool) : Option SupervisingDepartment :=
  match stage with
  | .delivery | .receipt => some .transport
  | .transfer | .disposal =>
    match waste with
    | .domesticSewage | .domesticGarbage => if onshore then some .housing else none
    | .other => none

theorem domesticDisposalDependsOnShore (stage : PollutionStage) (waste : ShipWaste)
    (onshore : Bool) :
    supervisorForSelectedDuties stage waste onshore = some .housing ↔
      (stage = .transfer ∨ stage = .disposal) ∧
      (waste = .domesticSewage ∨ waste = .domesticGarbage) ∧ onshore = true := by
  cases stage <;> cases waste <;> cases onshore <;> simp [supervisorForSelectedDuties]

example : supervisorForSelectedDuties .transfer .domesticSewage true = some .housing := by decide
example : supervisorForSelectedDuties .disposal .domesticGarbage false = none := by decide
example : supervisorForSelectedDuties .receipt .domesticGarbage true = some .transport := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市绿色航运条例»


/- 《湖州市绿色航运条例》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市绿色航运条例».Extra42

/- 原文
第四十二条　军事船舶、体育运动船舶、渔业船舶的污染防治工作，按照国家有关规定执行。
-/

/- 船舶污染防治国家规范的适用范围。军事、体育运动和渔业船舶的污染防治工作按照国家有关规定执行 -/
def nationalVesselPollutionRules (pollutionPreventionOrControl militaryVessel sportsVessel fishingVessel : Bool) : Bool :=
  pollutionPreventionOrControl && (militaryVessel || sportsVessel || fishingVessel)

theorem nationalVesselPollutionRulesBoundary :
    nationalVesselPollutionRules true true true true = true ∧ nationalVesselPollutionRules false true true true = false := by decide

example : nationalVesselPollutionRules true true true true = true := by decide
example : nationalVesselPollutionRules false true true true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市绿色航运条例».Extra42
