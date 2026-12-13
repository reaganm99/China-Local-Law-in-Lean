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


/- 《抚顺市殡葬管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612865ecf524c3
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市殡葬管理条例».Extra6

/- 原文
第六条　本市行政区域，除省人民政府批准的极偏远山区为土葬改革区以外，其他地区为实行火葬地区。
-/

/- 全文。本市实行火葬，省政府批准的极偏远山区土葬改革区例外。 -/
def cremationDistrict6 (inCity veryRemoteMountain provincialApproval : Bool) : Bool := inCity && !(veryRemoteMountain && provincialApproval)
theorem cremationDistrict6Positive : cremationDistrict6 true true false = true := rfl
example : cremationDistrict6 true true false = true := rfl
example : cremationDistrict6 true true true = false := rfl

/- 原文
第三十五条　殡葬管理工作人员在执行公务中玩忽职守、徇私舞弊，由所在单位或者上级主管部门根据情节轻重给予行政处分，构成犯罪的依法追究刑事责任。
-/

/- 行政处分。工作人员执行公务中的玩忽职守、徇私舞弊由所在单位或上级主管部门按情节给予处分。 -/
def funeralEmployeeDiscipline35 (funeralOfficer officialDuty neglect favoritism employer superior : Bool) : Bool := funeralOfficer && officialDuty && (neglect || favoritism) && (employer || superior)
theorem funeralEmployeeDiscipline35Positive : funeralEmployeeDiscipline35 true true false true true false = true := rfl
example : funeralEmployeeDiscipline35 true true false true true false = true := rfl
example : funeralEmployeeDiscipline35 true true true false false false = false := rfl
def funeralCriminalReferral35 (officialMisconduct constitutesCrime : Bool) : Bool :=
  officialMisconduct && constitutesCrime
example : funeralCriminalReferral35 true false = false := rfl
example : funeralCriminalReferral35 true true = true := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市殡葬管理条例».Extra6
