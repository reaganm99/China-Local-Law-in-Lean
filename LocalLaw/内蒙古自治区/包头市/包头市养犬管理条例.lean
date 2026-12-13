import Std

/- 《包头市养犬管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2022-01-13，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市养犬管理条例»

/- 原文
第二十条　在养犬重点管理区不得携犬（导盲犬、扶助犬等工作犬除外）进入室内公共场所及设有禁止动物进入标志的室外公共场所。
-/

/- 第二十条。重点管理区内区分公共场所类别及工作犬例外。 -/
def publicEntryBarred (keyArea workDog indoorPublic signedOutdoorPublic : Bool) : Bool :=
  keyArea && !workDog && (indoorPublic || signedOutdoorPublic)

theorem workingDogExempt (area indoor outdoor : Bool) :
    publicEntryBarred area true indoor outdoor = false := by
  simp [publicEntryBarred]

example : publicEntryBarred true false false true = true := by decide
example : publicEntryBarred true false false false = false := by decide

/- 原文
第二十三条　违反本条例第六条第二款规定，在养犬重点管理区内未经登记、年检养犬的，由公安机关责令限期改正，处1000元以下罚款；逾期不改正的，没收犬只，处1000元以上5000元以下罚款。在养犬一般管理区饲养的犬只未经检疫、狂犬病免疫的，由农牧部门责令限期改正，处1000元以下罚款；逾期不改正的，处1000元以上5000元以下罚款，由农牧部门委托动物诊疗机构、动物及动物产品无害化处理场所等代为处理，所需费用由违法行为人承担。
-/

/- 第二十三条第一款重点管理区登记和年检执法。公安机关对相关违法责令限期改正，初次罚款上限为一千元，逾期未改则没收并提高罚款区间。 -/
def policeFineAllowed (keyArea registrationOrInspectionViolation overdue : Bool)
    (yuan : Nat) : Prop :=
  keyArea = true ∧ registrationOrInspectionViolation = true ∧
    if overdue then 1000 ≤ yuan ∧ yuan ≤ 5000 else yuan ≤ 1000

theorem overdueFineBounds (area violation : Bool) (yuan : Nat)
    (h : policeFineAllowed area violation true yuan) : 1000 ≤ yuan ∧ yuan ≤ 5000 :=
  h.2.2

example : policeFineAllowed true true true 5000 := by
  unfold policeFineAllowed
  decide
example : ¬ policeFineAllowed true true true 999 := by
  unfold policeFineAllowed
  decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市养犬管理条例»
