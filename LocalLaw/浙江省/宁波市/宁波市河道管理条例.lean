import Std

/- 《宁波市河道管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市河道管理条例»

/- 原文
第十条　因城市新区和各类开发区等区域性建设的需要，确需占用相关区域河道水域的，相关区域建设管理机构应当按照先补后占和占补平衡的原则事先编制水域调整方案，报原组织编制河道水域保护规划的水行政主管部门审核后，依照本条例第七条第一款规定的程序办理。
-/

/- 区域性建设确需占用河道水域时的水域调整。对确需占用的情形，核对事先编制、先补后占、占补平衡、原编制机关审核与后续办理程序。 -/
def waterAdjustmentCompliant (advancePlan compensationFirst compensationBalanced originalAgencyReview articleSevenProcedure : Bool) : Bool :=
  advancePlan && compensationFirst && compensationBalanced && originalAgencyReview && articleSevenProcedure

theorem waterAdjustmentRequiresOriginalAgencyReview
    (advancePlan compensationFirst compensationBalanced articleSevenProcedure : Bool) :
    waterAdjustmentCompliant advancePlan compensationFirst compensationBalanced false articleSevenProcedure = false := by
  simp [waterAdjustmentCompliant]

example : waterAdjustmentCompliant true true true true true = true := by decide
example : waterAdjustmentCompliant true false true true true = false := by decide

/- 原文
第三十二条　本市涉河建设项目的审批涉及多个部门的，由确定的行政机关或者综合行政服务机构统一受理，并转告有关部门分别提出意见后统一办理、答复。
相关行政机关、综合行政服务机构应当优化办事流程、减少办事环节、缩短办事时限、减免办事费用，提高涉河建设项目审批工作效率，方便涉河建设项目申请人办理审批手续。
-/

/- 多部门审批的涉河建设项目统一办理程序。适用多部门审批时，由指定机构统一受理，转告各有关部门分别提出意见，统一办理和答复。 -/
def coordinatedProcessing (centralizedIntake forwarded : Bool) (departmentOpinions : List Bool)
    (centralizedHandling centralizedReply : Bool) : Bool :=
  centralizedIntake && forwarded && departmentOpinions.all id && centralizedHandling && centralizedReply

theorem oneMissingDepartmentOpinionBlocksProcedure (remainingOpinions : List Bool) :
    coordinatedProcessing true true (false :: remainingOpinions) true true = false := by rfl

example : coordinatedProcessing true true [true, true] true true = true := by decide
example : coordinatedProcessing true true [true, false] true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市河道管理条例»
