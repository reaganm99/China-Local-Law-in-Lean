import Std

/- 《广西壮族自治区固体废物污染环境防治条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-05-13，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区固体废物污染环境防治条例»

/- 原文
第二十六条　县级人民政府环境卫生主管部门应当公布大件废弃家具收集、运输单位的名单和联系电话。
乡镇人民政府、街道办事处根据当地实际设立沙发、衣柜、床等大件废弃家具存放、中转或者分拣场所。
单位和个人丢弃沙发、衣柜、床等大件废弃家具应当投放在指定的地点或者交由收集、运输单位处理。
-/

/- 第三款，单位和个人丢弃大件废弃家具。可投放至指定地点，也可交由收集、运输单位处理。 -/
def followsBulkyFurnitureDisposalRule (designatedSite handedToOperator : Bool) : Bool :=
  designatedSite || handedToOperator

theorem handoverSufficesForFurnitureDisposal (designatedSite : Bool) :
    followsBulkyFurnitureDisposalRule designatedSite true = true := by
  cases designatedSite <;> decide

example : followsBulkyFurnitureDisposalRule true false = true := by decide
example : followsBulkyFurnitureDisposalRule false false = false := by decide

/- 原文
第五十六条　违反本条例第二十六条第三款规定，未将大件废弃家具投放到指定的地点或者交由收集、运输单位处理的，由县级人民政府环境卫生主管部门责令改正；情节严重的，对单位处五万元以上二十万元以下罚款，对个人处一百元以上一千元以下罚款。
-/

/- 大件废弃家具违规投放且情节严重的罚款。未按规定处置且情节严重时，单位的罚款区间为五万元至二十万元，个人为一百元至一千元。 -/
def furnitureFineWithinRange (isOrganization improperDisposal serious : Bool)
    (amountYuan : Nat) : Prop :=
  improperDisposal = true ∧ serious = true ∧
    (if isOrganization then 50000 ≤ amountYuan ∧ amountYuan ≤ 200000
     else 100 ≤ amountYuan ∧ amountYuan ≤ 1000)

theorem furnitureFineRangesDisjoint (amountYuan : Nat)
    (organizationFine : furnitureFineWithinRange true true true amountYuan)
    (individualFine : furnitureFineWithinRange false true true amountYuan) :
    False := by
  have lower : 50000 ≤ amountYuan := organizationFine.2.2.1
  have upper : amountYuan ≤ 1000 := individualFine.2.2.2
  omega

example : furnitureFineWithinRange true true true 50000 := by
  unfold furnitureFineWithinRange
  decide

example : ¬ furnitureFineWithinRange false true true 1001 := by
  unfold furnitureFineWithinRange
  decide

example : ¬ furnitureFineWithinRange false true false 100 := by
  unfold furnitureFineWithinRange
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区固体废物污染环境防治条例»
