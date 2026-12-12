import Std

/- 《宁夏回族自治区农业机械安全监督管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2011-01-07，施行日 2011-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农业机械安全监督管理条例»

/- 原文
第四条　县级以上人民政府应当保障农业机械安全监督管理的技术装备、宣传教育和基础设施建设的财政投入，将农业机械安全监督管理经费列入本级财政预算。
县级以上人民政府应当对农民购买农业机械给予补贴，对农业机械登记、检验以及使用操作的培训、考试、审验等实行免费管理。
-/

/- 第一款财政投入和经费预算。技术装备、宣传教育与基础设施均应有财政投入，监管经费应列入本级预算。 -/
def agriculturalFundingCompliant (equipment education infrastructure budgeted : Bool) : Bool :=
  equipment && education && infrastructure && budgeted

theorem agriculturalBudgetRequired (equipment education infrastructure : Bool) :
    agriculturalFundingCompliant equipment education infrastructure false = false := by
  cases equipment <;> cases education <;> cases infrastructure <;> rfl

example : agriculturalFundingCompliant true true true true = true := by decide
example : agriculturalFundingCompliant true false true true = false := by decide

/- 原文
第二十六条　县级以上人民政府农业机械化主管部门应当建立值班制度，并向社会公布值班电话，保持通讯畅通，及时受理举报投诉。
-/

/- 值班和举报投诉受理。主管部门应建立值班制度、向社会公布值班电话、保持通讯畅通并及时受理举报投诉。 -/
def dutyReceptionCompliant (dutySystem phonePublished reachable timelyReception : Bool) : Bool :=
  dutySystem && phonePublished && reachable && timelyReception

theorem dutyContactAccessible (dutySystem phonePublished reachable timelyReception : Bool)
    (compliant : dutyReceptionCompliant dutySystem phonePublished reachable timelyReception = true) :
    phonePublished = true ∧ reachable = true := by
  simpa [dutyReceptionCompliant, Bool.and_eq_true] using
    (show phonePublished && reachable = true from by
      cases dutySystem <;> cases phonePublished <;> cases reachable <;> cases timelyReception <;>
        simp_all [dutyReceptionCompliant])

example : dutyReceptionCompliant true true true true = true := by decide
example : dutyReceptionCompliant true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区农业机械安全监督管理条例»
