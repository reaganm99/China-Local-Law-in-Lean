import Std

/- 《抚顺市殡葬管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612865ecf524c3
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市殡葬管理条例»

/- 原文
第二十五条　建公墓、骨灰林、骨灰堂等殡仪设施，由建立单位向县、市民政部门申请，经县、市人民政府审核同意，并报请省民政厅批准，到当地工商行政管理部门办理营业执照。
建公益性墓地由村民委员会申请，经乡（镇）人民政府审核同意，县人民政府批准，报市民政局备案。
-/

/- 第二十五条第二款。公益性墓地由村民委员会申请，经乡镇政府审核同意、县政府批准，报市民政局备案 -/
def publicCemeteryProcedure
    (villageApplied townshipAgreed countyApproved municipalFiled : Bool) : Prop :=
  villageApplied = true ∧ townshipAgreed = true ∧
    countyApproved = true ∧ municipalFiled = true

theorem publicCemeteryProcedureRequiresMunicipalFiling
    (village township county filing : Bool)
    (completed : publicCemeteryProcedure village township county filing) :
    filing = true :=
  completed.2.2.2

example : publicCemeteryProcedure true true true true := by
  unfold publicCemeteryProcedure
  decide
example : ¬ publicCemeteryProcedure true true true false := by
  unfold publicCemeteryProcedure
  decide

/- 原文
第三十二条　对火葬区域内擅自制作出售棺木、墓碑等土葬用品的，由民政部门会同工商行政管理部门处以违法所得1倍以上3倍以下罚款；对制作出售封建迷信丧葬用品和擅自制作出售花圈的，处以违法所得1倍以上3倍以下罚款。
-/

/- 第三十二条第一分句。火葬区域内擅自制作出售土葬用品，由民政部门会同工商行政管理部门按违法所得一倍至三倍罚款 -/
def burialGoodsFineRange (cremationArea unauthorizedBurialGoodsBusiness : Bool)
    (proceeds fine : Nat) : Prop :=
  cremationArea = true ∧ unauthorizedBurialGoodsBusiness = true ∧
    proceeds ≤ fine ∧ fine ≤ 3 * proceeds

theorem burialGoodsFineHasMaximum (proceeds fine : Nat)
    (applicable : burialGoodsFineRange true true proceeds fine) :
    fine ≤ 3 * proceeds :=
  applicable.2.2.2

example : burialGoodsFineRange true true 10 30 := by
  unfold burialGoodsFineRange
  decide
example : ¬ burialGoodsFineRange true true 10 31 := by
  unfold burialGoodsFineRange
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市殡葬管理条例»
