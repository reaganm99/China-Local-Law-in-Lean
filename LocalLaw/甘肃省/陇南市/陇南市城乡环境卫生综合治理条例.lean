import Std

/- 《陇南市城乡环境卫生综合治理条例》
陇南市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市城乡环境卫生综合治理条例»

/- 原文
第十六条　道路两侧以及公共场所设置的交通信号灯、交通标志、交通标线、监控设施、供电（通信）线杆、宣传栏、邮政箱（筒）、通讯箱、变压器（箱）、垃圾箱（台）、候车亭（牌）、交通站牌、路名牌、安全护栏和健身器械等设施应当设置规范，保持安全、整洁、完好，出现破损、缺失、污迹的，相关部门或者单位应当及时清洗、修复、更换。
-/

/- 公共设施维护触发条件。道路两侧和公共场所所列设施出现破损、缺失或污迹时，相关部门或单位应及时处理。 -/
def publicFacilityMaintenance (coveredFacility : Bool) (damaged : Bool) (missing : Bool) (dirty : Bool) : Bool :=
  coveredFacility && (damaged || (missing || dirty))

theorem publicFacilityMaintenance_conditions (coveredFacility : Bool) (damaged : Bool) (missing : Bool) (dirty : Bool) :
    publicFacilityMaintenance coveredFacility damaged missing dirty = true ↔ coveredFacility = true ∧ (damaged = true ∨ missing = true ∨ dirty = true) := by
  simp [publicFacilityMaintenance]

example : publicFacilityMaintenance true false true false = true := by decide

example : publicFacilityMaintenance true false false false = false := by decide

/- 原文
第三十九条　市、县（区）人民政府、城乡环境卫生综合治理主管部门或者其他负有城乡环境卫生综合治理职责的部门未依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 失职处分条件。负有职责的机关未依法履责时，对直接负责的主管人员或其他直接责任人员依法给予处分。 -/
def sanitationDiscipline (coveredAgency : Bool) (failedDuty : Bool) (directlyResponsible : Bool) : Bool :=
  coveredAgency && (failedDuty && directlyResponsible)

theorem sanitationDiscipline_conditions (coveredAgency : Bool) (failedDuty : Bool) (directlyResponsible : Bool) :
    sanitationDiscipline coveredAgency failedDuty directlyResponsible = true ↔ coveredAgency = true ∧ failedDuty = true ∧ directlyResponsible = true := by
  simp [sanitationDiscipline]

example : sanitationDiscipline true true true = true := by decide

example : sanitationDiscipline true true false = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市城乡环境卫生综合治理条例»
