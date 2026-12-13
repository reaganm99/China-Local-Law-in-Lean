import Std

/- 《鹤壁市浚县古城保护条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2020-10-28，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市浚县古城保护条例»

/- 原文
第四条　浚县古城保护范围为：东至天宁路、西至卫河路、南至白云路、北至黎阳路的区域。
-/

/- 古城保护范围。用天宁路、卫河路、白云路及黎阳路相应一侧的条件确定保护范围。 -/
def article4 (withinEast withinWest withinSouth withinNorth : Bool) : Bool :=
  withinEast && withinWest && withinSouth && withinNorth

theorem article4Rule : article4 true true true true = true := by decide

example : article4 true true true true = true := by decide
example : article4 true true true false = false := by decide

/- 原文
第十四条　浚县古城应当整体保护山水城一体的特色格局、历史风貌和空间尺度；控制建（构）筑物的高度、形态、体量、色彩和材质，保持重点标志性保护对象的视觉通廊。
-/

/- 古城整体保护。整体保护特色格局、历史风貌和空间尺度。 -/
def article14 (layout appearance scale : Bool) : Bool :=
  layout && appearance && scale

theorem article14Rule : article14 true true true = true := by decide

example : article14 true true true = true := by decide
example : article14 true true false = false := by decide

/- 原文
第十八条　浚县古城保护范围内现有不符合保护规划要求，影响浚县古城整体格局、历史风貌的建（构）筑物以及其他设施，应当依法有计划地予以改造或者拆除。
-/

/- 现有设施处置。保护范围内现有设施不符保护规划且影响格局风貌时依法有计划地改造或拆除。 -/
def article18 (insideArea existing nonconforming affectsCityscape : Bool) : Bool :=
  insideArea && existing && nonconforming && affectsCityscape

theorem article18Rule : article18 true true true true = true := by decide

example : article18 true true true true = true := by decide
example : article18 true true false true = false := by decide

/- 原文
第二十五条　浚县古城保护范围内，应当按照有关消防技术标准和规范设置消防设施和消防通道。确因保护需要，无法按照标准和规范设置的，由浚县人民政府应急主管部门会同住房城乡建设主管部门、文物主管部门、消防救援机构以及古城保护管理机构制定消防安全保障方案。
-/

/- 保障方案的会同制定。以确因古城保护需要而无法按标准设置为前提，仅核对应急主管部门牵头及住建、文物、消防救援、古城保护管理四方共同制定的记录。技术条件和方案内容另核。 -/
def jointPlan (exceptionApplies lead housing heritage rescue oldTown : Bool) : Bool :=
  exceptionApplies && lead && housing && heritage && rescue && oldTown

theorem jointPlan_iff (a b c d e f : Bool) :
    jointPlan a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true := by
  simp [jointPlan, and_assoc]

example : jointPlan true true true true true true = true := by rfl
example : jointPlan false true true true true true = false := by rfl
example : jointPlan true true true false true true = false := by rfl

/- 原文
第三十四条　鼓励和支持历史建筑、传统民居的所有权人或者使用权人，在符合保护规划的前提下，将历史建筑、传统民居对公众开放，展示古城传统生活形态和民俗文化。
-/

/- 公众开放资格。在符合保护规划前提下，鼓励所有权人或使用权人开放历史建筑或传统民居。 -/
def article34 (historicOrTraditional owner user compliesWithPlan : Bool) : Bool :=
  historicOrTraditional && (owner || user) && compliesWithPlan

theorem article34Rule : article34 true false true true = true := by decide

example : article34 true false true true = true := by decide
example : article34 true true false false = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市浚县古城保护条例»
