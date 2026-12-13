import Std

/- 《南平市文明行为促进条例》
南平市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
-/

namespace LocalLaw.«福建省».«南平市».«南平市文明行为促进条例»

/- 原文
第四十五条　违反本条例规定实施不文明行为，行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚。
-/

/- 不文明行为的行政处罚。违反条例实施不文明行为且主动消除或减轻危害后果的，依法从轻或减轻行政处罚 -/
def triggersPenaltyMitigation (violatingConduct eliminatedHarm reducedHarm : Bool) : Prop :=
  violatingConduct = true ∧ (eliminatedHarm = true ∨ reducedHarm = true)

theorem mitigatingConduct (violatingConduct eliminatedHarm reducedHarm : Bool)
    (applicable : triggersPenaltyMitigation violatingConduct eliminatedHarm reducedHarm)
    (notEliminated : eliminatedHarm = false) : reducedHarm = true := by
  rcases applicable.2 with eliminated | reduced
  · rw [notEliminated] at eliminated
    contradiction
  · exact reduced

example : triggersPenaltyMitigation true false true := by
  unfold triggersPenaltyMitigation
  decide

example : ¬ triggersPenaltyMitigation true false false := by
  unfold triggersPenaltyMitigation
  decide

end LocalLaw.«福建省».«南平市».«南平市文明行为促进条例»


/- 《南平市文明行为促进条例》
南平市人民代表大会常务委员会 · 索引公布日 2022-04-01，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
-/

namespace LocalLaw.«福建省».«南平市».«南平市文明行为促进条例».Extra21

/- 原文
第二十一条　鼓励养成文明健康、绿色环保的生活方式，倡导下列树立时代新风的文明行为：
（一）文明就餐，使用公勺公筷，分餐进食，践行"光盘行动"，制止餐饮浪费；
（二）低碳生活，节约水、电、气等资源，使用节水、节能和可循环利用的产品，减少使用一次性消费用品；
（三）绿色出行，优先选择步行或者乘坐、使用公共交通工具、非机动车出行；
（四）移风易俗，践行婚事新办、喜事俭办、丧事简办，文明节俭操办婚丧祭贺事宜，反对高额礼金、高价彩礼、薄养厚葬，不在居民小区、街道、医院等公共场所搭建灵棚举办丧事活动、奏放哀乐、焚香烧纸、沿街游丧、抛洒冥币；
（五）情趣健康，培养良好的健身和阅读习惯；
（六）讲究卫生，养成健康生活习惯，科学预防疾病；
（七）其他符合健康生活理念的文明行为。
-/

/- 全文。本条以倡导方式列举文明就餐、低碳生活、绿色出行、移风易俗、健康情趣及卫生习惯。其他行为须既属文明行为又符合健康生活理念，方可由第七项纳入。 -/
inductive CivilConduct where
  | courteousDining | sharedServingUtensils | separatePortions
  | finishMeals | preventFoodWaste
  | conserveWaterPowerGas | useWaterSavingProducts | useEnergySavingProducts
  | useRecyclableProducts | reduceDisposableGoods
  | prioritizeWalking | prioritizePublicTransport | prioritizeNonMotorVehicles
  | modernizeWeddings | modestCelebrations | simpleFunerals
  | civilAndFrugalCeremonies | opposeHighMonetaryGifts
  | opposeHighBridePrice | opposeLavishFuneralsAfterNeglect
  | avoidPublicFuneralCanopies | avoidPublicFuneralMusic
  | avoidPublicIncenseAndPaperBurning | avoidStreetFuneralProcessions
  | avoidScatteringFuneralMoneyInPublic
  | developFitnessHabits | developReadingHabits
  | practiceHygiene | developHealthyHabits | practiceScientificDiseasePrevention
  | other (civil consistentWithHealthyLiving : Bool)

def EncouragedConduct : CivilConduct → Bool
  | .other civil healthy => civil && healthy
  | _ => true

theorem otherConductEncouraged_iff (civil healthy : Bool) :
    EncouragedConduct (.other civil healthy) = true ↔
      civil = true ∧ healthy = true := by
  cases civil <;> cases healthy <;> decide

example : EncouragedConduct .sharedServingUtensils = true := by decide
example : EncouragedConduct (.other true true) = true := by decide
example : EncouragedConduct (.other true false) = false := by decide
example : EncouragedConduct (.other false true) = false := by decide

end LocalLaw.«福建省».«南平市».«南平市文明行为促进条例».Extra21
