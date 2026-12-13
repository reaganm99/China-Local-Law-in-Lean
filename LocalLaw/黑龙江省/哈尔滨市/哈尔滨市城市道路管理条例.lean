import Std

/- 《哈尔滨市城市道路管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路管理条例»

/- 原文
第三十三条　经批准占用、挖掘城市道路的，除非经营性的公益设施免交城市道路占用费外，应当按照规定的标准，向城管部门缴纳城市道路占用费和城市道路挖掘修复费。
对未按照规定缴纳城市道路占用费、挖道修复费的，限期补缴，逾期未补缴的，按日加收百分之一的滞纳金。拒不交纳的，城管部门可以依法申请人民法院强制执行。
-/

/- 经批准占用城市道路并涉及城市道路占用费。非经营性的公益设施免交城市道路占用费，其余经批准占用情形按规定缴费。 -/
def owesOccupancyFee (approved nonprofit publicFacility : Bool) : Bool :=
  approved && !(nonprofit && publicFacility)

theorem noncommercialPublicFacilityExempt (approved : Bool) :
    owesOccupancyFee approved true true = false := by
  cases approved <;> rfl

example : owesOccupancyFee true false true = true := rfl
example : owesOccupancyFee true true true = false := rfl

/- 原文
第三十八条　下列情形城管部门不得批准临时占用城市道路：
（一）占用快速路、主干路和距主干路道路红线十米以内设置除公益设施以外经营性设施的；
（二）占压盲道、地下管线检查井的；
（三）占道设施预留人行通道宽度少于1.5米的；
（四）占道设施高度与周围建筑物门窗间距少于1：1.5比例的；
（五）建设永久性围挡设施的；
（六）搭建门斗、阳台的；
（七）其他不得占用行为。
-/

/- 拟批准临时占用的城市道路中占道设施预留的人行通道。预留人行通道宽度少于一点五米时，城管部门不得批准。 -/
def barredByPedestrianWidth (widthCm : Nat) : Prop := widthCm < 150

theorem narrowPassageBarsApproval (widthCm : Nat) (narrow : widthCm < 150) :
    barredByPedestrianWidth widthCm := narrow

example : barredByPedestrianWidth 149 := by unfold barredByPedestrianWidth; decide
example : ¬ barredByPedestrianWidth 150 := by unfold barredByPedestrianWidth; decide

/- 原文
第四十三条　需要挖掘城市道路的单位应当向市城管部门申报挖掘城市道路年度计划。除特殊情况外，未纳入挖掘城市道路年度计划的，不得挖掘城市道路。
市城管部门应当根据申报单位提出的挖掘城市道路年度计划，会同住房和城乡建设、自然资源和规划、公安交通等主管部门共同研究编制挖掘城市道路计划。各有关主管部门和挖道单位，应当严格执行挖掘城市道路计划。
-/

/- 城市道路挖掘年度计划。除特殊情况外，未纳入年度计划的不得挖掘。 -/
def excavationBarredByPlan (inAnnualPlan specialCircumstances : Bool) : Bool :=
  !(inAnnualPlan || specialCircumstances)

theorem unplannedOrdinaryExcavationBarred :
    excavationBarredByPlan false false = true := rfl

example : excavationBarredByPlan false false = true := rfl
example : excavationBarredByPlan false true = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市道路管理条例»
