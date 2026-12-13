import Std

/- 《天津市公共交通治安管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2004-11-12
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
-/

namespace LocalLaw.«天津市».«本级».«天津市公共交通治安管理条例»

/- 原文
第一条　为加强本市公共交通的治安管理，维护公共交通治安秩序，保障乘客、公共交通经营者和从业人员的人身、财产安全以及其他合法权益，根据有关法律、法规，结合本市实际情况，制定本条例。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：乘客、公共交通经营者、从业人员。 -/
def article1Rule : String → Bool
  | "乘客" => true
  | "公共交通经营者" => true
  | "从业人员" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "从业人员" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide

/- 原文
第四条　市和区、县人民政府对在公共交通治安管理工作中做出显著成绩的单位和个人，应当给予表彰或者奖励。
-/

/- 政府表彰或奖励。同时满足以下条件，按参数顺序：公交治安管理、成绩显著。 -/
def article4Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article4Boundary : article4Rule false true = false := by decide
example : article4Rule true true = true := by decide
example : article4Rule false true ≠ true := by decide

/- 原文
第七条　公共交通的经营单位负责人为治安责任人；属于个人经营的，车站的经营者或者车辆的所有人为治安责任人。治安责任人负责治安目标管理责任制的实施。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：经营单位负责人、个体车站经营者、个体经营车辆所有人。 -/
def article7Rule : String → Bool
  | "经营单位负责人" => true
  | "个体车站经营者" => true
  | "个体经营车辆所有人" => true
  | _ => false
theorem article7Boundary : article7Rule "其他未列事项" = false := by decide
example : article7Rule "个体经营车辆所有人" = true := by decide
example : article7Rule "其他未列事项" ≠ true := by decide

/- 原文
第十一条　公交治安管理部门根据需要在车站设置治安民警办公场所，车站的经营者应当提供便利条件。
-/

/- 车站经营者提供便利。同时满足以下条件，按参数顺序：车站、管理部门设办公场所。 -/
def article11Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article11Boundary : article11Rule false true = false := by decide
example : article11Rule true true = true := by decide
example : article11Rule false true ≠ true := by decide

/- 原文
第十四条　公共交通从业人员应当遵守下列规定：
（一）服从治安管理，维护车站、车厢的治安秩序，保护乘客的人身、财产安全；
（二）运营时携带治安备案标志；
（三）发现违法犯罪行为，予以制止，并及时报告公安机关；
（四）发现携带违禁品、危险品、易燃易爆物品进站、上车的，予以阻止，并报告公安机关；
（五）定员座位六人以下的客运出租汽车出市区运营时，到就近的出租汽车站或者治安检查站进行登记；
（六）发现乘客遗忘在车上的财物，主动送交失主或者交由公安机关处理，不得隐匿、侵占。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：失主、公安机关。 -/
def article14Rule : String → Bool
  | "失主" => true
  | "公安机关" => true
  | _ => false
theorem article14Boundary : article14Rule "其他未列事项" = false := by decide
example : article14Rule "公安机关" = true := by decide
example : article14Rule "其他未列事项" ≠ true := by decide

/- 原文
第二十一条　违反本条例第十四条第（二）项规定的，由公交治安管理部门给予警告、责令改正。
违反本条例第十四条第（五）项规定的，由公交治安管理部门给予警告。
-/

/- 公交治安管理部门警告并责令改正。同时满足以下条件，按参数顺序：运营中、未携带备案标志。 -/
def article21Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article21Boundary : article21Rule false true = false := by decide
example : article21Rule true true = true := by decide
example : article21Rule false true ≠ true := by decide

/- 原文
第二十五条　本条例自1998年1月1日起施行。
- 1930 -
- 1929 -
-/

/- 施行日。施行日为 19980101，定理核对其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article25Rule (date : Nat) : Bool := decide (19980101 ≤ date)
theorem article25Boundary : article25Rule 19971231 = false := by decide
example : article25Rule 19980101 = true := by decide
example : article25Rule 19971231 ≠ true := by decide

end LocalLaw.«天津市».«本级».«天津市公共交通治安管理条例»


/- 《天津市公共交通治安管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2004-11-12
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
-/

namespace LocalLaw.«天津市».«本级».«天津市公共交通治安管理条例».Extra9

/- 原文
第九条　客运出租汽车应当安装符合标准的报警、隔离等技术安全防范装置。
技术安全防范装置应当完好有效。
-/

/- 客运出租汽车的安全合规职责。客运出租汽车按规定设置合规安全设备并保证状态有效 -/
def taxiSecurityComplianceDuty (passengerTaxi meetsStatutoryEquipmentStandard safetyEquipmentEffective : Bool) : Bool :=
  passengerTaxi && meetsStatutoryEquipmentStandard && safetyEquipmentEffective

theorem taxiSecurityComplianceDutyBoundary :
    taxiSecurityComplianceDuty true true true = true ∧ taxiSecurityComplianceDuty true true false = false := by decide

example : taxiSecurityComplianceDuty true true true = true := by decide
example : taxiSecurityComplianceDuty true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市公共交通治安管理条例».Extra9
