import Std

/- 《佛山市养犬管理条例》
佛山市人民代表大会常务委员会 · 索引公布日 2020-04-02，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市养犬管理条例»

/- 原文
第十二条　城市市区范围内禁止饲养烈性犬，盲人饲养的导盲犬、肢体重残人士饲养的扶助犬除外。
烈性犬的标准及名录，由市人民政府农业农村主管部门会同城市管理和综合执法部门、公安机关等确定，并自本条例实施之日起两个月内向社会公布。
-/

/- 城市市区内烈性犬饲养禁令。盲人饲养导盲犬和肢体重残人士饲养扶助犬例外 -/
def keepingProhibited (urban fierce blindGuide disabilityAssistance : Bool) : Bool :=
  urban && fierce && !(blindGuide || disabilityAssistance)

theorem guideDogException (urban fierce disabilityAssistance : Bool) :
    keepingProhibited urban fierce true disabilityAssistance = false := by
  simp [keepingProhibited]

example : keepingProhibited true true false false = true := by decide
example : keepingProhibited true true false true = false := by decide

/- 原文
第四十五条　违反本条例第十四条第二款规定，未申请补发犬只备案证明、犬牌的，由城市管理和综合执法部门责令三个工作日内申请办理补办手续；逾期不改正的，处每只五百元罚款。
-/

/- 备案证明、犬牌未申请补发的行政处理。责令三个工作日内申请补办，逾期不改正按每只五百元罚款 -/
def replacementOrderDays (failedToApply : Bool) : Option Nat :=
  if failedToApply then some 3 else none

def replacementFine (failedToApply overdueUncorrected : Bool) (dogs : Nat) : Nat :=
  if failedToApply && overdueUncorrected then dogs * 500 else 0

theorem replacementFineAdd (a b : Nat) :
    replacementFine true true (a + b) =
      replacementFine true true a + replacementFine true true b := by
  simp [replacementFine, Nat.add_mul]

example : replacementOrderDays true = some 3 ∧ replacementFine true true 2 = 1000 := by decide
example : replacementFine true false 2 = 0 := by decide

/- 原文
第五十三条　违反本条例第三十八条规定，占用道路、桥梁、人行天桥、地下通道等公共场所饲养、经营犬只的，由城市管理和综合执法部门责令改正，处一千元以上五千元以下罚款。
附则
-/

/- 占用公共场所饲养或经营犬只。违规时责令改正并处一千至五千元罚款 -/
def occupationCorrectionOrdered (publicPlace keeping selling : Bool) : Bool :=
  publicPlace && (keeping || selling)

def occupationFineInRange (amount : Nat) : Prop :=
  1000 ≤ amount ∧ amount ≤ 5000

theorem publicPlaceFineEndpoints :
    occupationFineInRange 1000 ∧ occupationFineInRange 5000 := by
  unfold occupationFineInRange
  decide

example : occupationCorrectionOrdered true false true = true := by decide
example : ¬ occupationFineInRange 5001 := by
  unfold occupationFineInRange
  decide

end LocalLaw.«广东省».«佛山市».«佛山市养犬管理条例»
