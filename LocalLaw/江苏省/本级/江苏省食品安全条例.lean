import Std

/- 《江苏省食品安全条例》
江苏省人民代表大会 · 索引公布日 2024-01-26，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省食品安全条例»

/- 原文
第二十二条　对就餐人数在五十人以下的单位食堂的食品安全管理，适用本省关于小餐饮的相关规定，依法需要取得食品经营许可的学校、托幼机构、养老机构食堂除外。
-/

/- 单位食堂适用小餐饮规定。就餐人数不超过五十人的单位食堂适用小餐饮规定，但依法需要许可的学校、托幼机构、养老机构食堂除外。 -/
def smallDiningRulesApply (diners : Nat) (specifiedInstitution licenseRequired : Bool) : Bool :=
  decide (diners ≤ 50) && !(specifiedInstitution && licenseRequired)

theorem licensedSpecifiedCanteenExcluded (diners : Nat) :
    smallDiningRulesApply diners true true = false := by
  simp [smallDiningRulesApply]

example : smallDiningRulesApply 50 true false = true := by decide
example : smallDiningRulesApply 51 false false = false := by decide
example : smallDiningRulesApply 20 true true = false := by decide

/- 原文
第三十三条　食品生产者应当按照规定标注生产日期、保质期。有两层以上包装的，鼓励食品生产者在与食品直接接触的包装上标注封口日期。
采用分装形式生产的食品，标注的生产日期应当为所分装食品的生产日期或者分装日期，标注的保质期不得超过所分装食品的保质期。
-/

/- 分装食品的日期标注。分装食品标注原食品生产日期或分装日期，且标注保质期不超过原食品保质期。 -/
def repackedLabelComplies (originalDate repackDate markedDate originalLife markedLife : Nat) : Bool :=
  ((markedDate == originalDate) || (markedDate == repackDate)) &&
    decide (markedLife ≤ originalLife)

theorem repackedShelfLifeCannotExceedOriginal
    (originalDate repackDate markedDate originalLife markedLife : Nat)
    (tooLong : originalLife < markedLife) :
    repackedLabelComplies originalDate repackDate markedDate originalLife markedLife = false := by
  simp [repackedLabelComplies, Nat.not_le.mpr tooLong]

example : repackedLabelComplies 10 12 12 30 30 = true := by decide
example : repackedLabelComplies 10 12 10 30 28 = true := by decide
example : repackedLabelComplies 10 12 11 30 28 = false := by decide
example : repackedLabelComplies 10 12 10 30 31 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省食品安全条例»
