import Std

/- 《南京市供水和节约用水管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
-/

namespace LocalLaw.«江苏省».«南京市».«南京市供水和节约用水管理条例»

/- 原文
第十六条　市、区人民政府和江北新区管理机构应当按照国家、省水源建设的规定，根据饮用水水源条件建设两个以上相对独立控制取水的饮用水源地；不具备双水源条件的地区，应当依法建设应急备用水源，或者实行区域联网供水。
-/

/- 饮用水源建设。可建双水源的地区须建设至少两个相对独立控制取水的水源地。缺乏双水源条件的地区可依法建设应急备用水源或实行区域联网供水。 -/
def sourceArrangementCompliant (dualSourceFeasible : Bool) (independentSites : Nat)
    (lawfulBackup connectedSupply : Bool) : Bool :=
  if dualSourceFeasible then decide (2 ≤ independentSites)
  else lawfulBackup || connectedSupply

theorem dualSourceRequiresTwo (sites : Nat) (backup connected : Bool) (h : sites < 2) :
    sourceArrangementCompliant true sites backup connected = false := by
  simp [sourceArrangementCompliant, Nat.not_le.mpr h]

example : sourceArrangementCompliant false 0 false true = true := by decide
example : sourceArrangementCompliant true 1 true true = false := by decide
example : sourceArrangementCompliant true 2 false false = true := by decide

/- 原文
第二十七条　非居民用户用水量超出用水定额或者用水计划的，超出部分应当按照规定缴纳超定额超计划累进加价水费。
超定额超计划累进加价水费由供节水行政主管部门或者其委托的单位依法收取。超定额超计划累进加价水费应当全额上缴财政，纳入财政预算管理。
-/

/- 非居民用水超额部分。非居民用户超出适用定额或计划的部分适用累进加价。模型以适用的单个定额或计划为输入。 -/
def surchargeVolume (nonResidential : Bool) (used applicableLimit : Nat) : Nat :=
  if nonResidential then used - applicableLimit else 0

theorem noSurchargeAtOrBelowLimit (nonResidential : Bool) (used limit : Nat)
    (h : used ≤ limit) : surchargeVolume nonResidential used limit = 0 := by
  simp [surchargeVolume, Nat.sub_eq_zero_of_le h]

example : surchargeVolume true 105 100 = 5 := by decide
example : surchargeVolume false 105 100 = 0 := by decide

end LocalLaw.«江苏省».«南京市».«南京市供水和节约用水管理条例»


/- 《南京市供水和节约用水管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2020-10-13，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
-/

namespace LocalLaw.«江苏省».«南京市».«南京市供水和节约用水管理条例».Extra38

/- 原文
第三十八条　供水设备、管网投入使用或者经过改造的，应当清洗消毒，并经具备法定资质的水质检测机构检验合格后，方可投入使用。
-/

/- 全文。供水设备管网投入使用前及改造后均须清洗消毒，经合格资质机构检验合格。 -/
def waterCommissioningGate38 (equipmentOrNetwork commissionedOrAltered cleanedDisinfected statutorilyQualifiedTester passed : Bool) : Bool := equipmentOrNetwork && commissionedOrAltered && cleanedDisinfected && statutorilyQualifiedTester && passed
theorem waterCommissioningGate38Positive : waterCommissioningGate38 true true true true true = true := rfl
example : waterCommissioningGate38 true true true true true = true := rfl
example : waterCommissioningGate38 true true true false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市供水和节约用水管理条例».Extra38
