import Std

/- 《广西壮族自治区爱国卫生条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区爱国卫生条例»

/- 原文
第十八条　县级以上人民政府及其有关部门在制定和实施国土空间规划、环境卫生专项规划时，应当兼顾爱国卫生工作需求，将公共卫生设施建设的内容纳入规划。
各级人民政府应当加强公共卫生设施建设。公共卫生设施应当与项目建设工程同时设计、同时建设和验收、同时投入使用。
-/

/- 第二款。公共卫生设施与项目工程在设计、建设及验收、投入使用各阶段同步。 -/
def coordinatedFacility (design construction acceptance use : Bool) : Bool :=
  design && construction && acceptance && use

theorem missingConcurrentAcceptance (design construction use : Bool) :
    coordinatedFacility design construction false use = false := by
  cases design <;> cases construction <;> cases use <;> rfl

example : coordinatedFacility true true true true = true := rfl
example : coordinatedFacility true true false true = false := rfl

/- 原文
第五十九条　违反本条例第四十四条第一款规定，使用自动售卖设备销售烟草制品的，由市场监督管理部门责令停止销售，没收违法所得，并处二千元以上二万元以下罚款。
-/

/- 自动售卖设备销售烟草制品的处罚。自动售卖设备销售烟草制品的罚款上下限均包含端点，同时责令停止销售并没收违法所得。 -/
def vendingPenalty (stopSale confiscate : Prop) (fine : Nat) : Prop :=
  stopSale ∧ confiscate ∧ 2000 ≤ fine ∧ fine ≤ 20000

theorem penaltyAboveMaximum {stopSale confiscate : Prop} {fine : Nat}
    (above : 20000 < fine) : ¬ vendingPenalty stopSale confiscate fine := by
  intro penalty
  exact (Nat.not_lt_of_ge penalty.2.2.2) above

example : vendingPenalty True True 2000 := by unfold vendingPenalty; decide
example : ¬ vendingPenalty True True 20001 := by unfold vendingPenalty; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区爱国卫生条例»
