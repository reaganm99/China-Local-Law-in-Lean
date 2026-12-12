import Std

/- 《广西壮族自治区计划免疫条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-03-23
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区计划免疫条例»

/- 原文
第十一条　国家和自治区规定的计划免疫种类的疫（菌）苗的购置经费列入自治区财政预算予以保障，但国家和自治区规定由被接种者承担费用的疫（菌）苗除外。
计划免疫中的预防接种、冷链运转、冷链设备的维修和更新等经费由各级政府在年度预算安排的卫生事业费中列作专项经费拨付。
各级卫生行政部门应当加强对计划免疫经费的管理和监督，保证专款专用，禁止侵占和挪用。
-/

/- 第十一条第一款经费保障。国家和自治区规定种类的购置经费由自治区财政预算保障，规定由被接种者承担费用的除外。 -/
def art11RegionalBudgetRequired (listedKind recipientPaysByRule : Bool) : Bool :=
  listedKind && !recipientPaysByRule

theorem recipientPaysBudgetException (listedKind : Bool) :
    art11RegionalBudgetRequired listedKind true = false := by
  cases listedKind <;> rfl

example : art11RegionalBudgetRequired true false = true := by decide
example : art11RegionalBudgetRequired true true = false := by decide

/- 原文
第二十一条　挪用计划免疫经费或者侵占计划免疫设备的，由县级以上卫生行政部门责令退回，对主管人员和直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
-/

/- 第二十一条经费、设备管理责任。挪用计划免疫经费或者侵占计划免疫设备时，触发责令退回和行政处分。构成犯罪时依法追究刑事责任。 -/
structure Art21Consequences where
  orderReturn : Bool
  administrativeDiscipline : Bool
  criminalAccountability : Bool
  deriving DecidableEq

def art21Consequences (divertedFunds appropriatedEquipment constitutesCrime : Bool) :
    Art21Consequences :=
  let violation := divertedFunds || appropriatedEquipment
  ⟨violation, violation, violation && constitutesCrime⟩

theorem financialMisuseAdministrativeConsequences
    (divertedFunds appropriatedEquipment constitutesCrime : Bool)
    (violation : divertedFunds = true ∨ appropriatedEquipment = true) :
    art21Consequences divertedFunds appropriatedEquipment constitutesCrime =
      ⟨true, true, constitutesCrime⟩ := by
  rcases violation with funds | equipment
  · simp [art21Consequences, funds]
  · simp [art21Consequences, equipment]

example : art21Consequences false true false = ⟨true, true, false⟩ := by decide
example : art21Consequences false false false = ⟨false, false, false⟩ := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区计划免疫条例»
