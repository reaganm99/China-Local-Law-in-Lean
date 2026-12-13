import Std

/- 《黄冈市古树名木保护条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2025-12-12，施行日 2026-03-12
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市古树名木保护条例»

/- 原文
第三条　本条例所称古树，是指树龄在一百年以上的树木，不包括人工培育、以生产木材为主要目的的商品林中的树木；所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木；所称古树群，是指在一定区域范围内集中生长形成的古树群体。
-/

/- 古树的定义。树龄达到一百年，但排除人工培育、以生产木材为主要目的的商品林中的树木。 -/
def Art3AncientTree (age : Nat) (inCultivatedTimberCommercialForest : Bool) : Prop :=
  100 ≤ age ∧ inCultivatedTimberCommercialForest = false

theorem timber_plantation_excluded (age : Nat) : ¬ Art3AncientTree age true := by
  intro eligible
  cases eligible.2

example : Art3AncientTree 100 false := by unfold Art3AncientTree; decide
example : ¬ Art3AncientTree 99 false := by unfold Art3AncientTree; decide

/- 原文
第十六条　县（市、区）古树名木主管部门可以通过购买服务的方式，聘请有资质的古树名木养护单位或者专家提供专业化的指导和培训，提高养护责任人的科学养护能力。
古树名木主管部门应当根据古树名木的保护等级、分布地域、长势情况等确定巡查周期，定期开展巡查；对古树名木每年至少组织一次检查。发现有病虫害或者其他生长异常情况时，应当及时抢救、治理或者复壮。
-/

/- 主管部门年度检查频次。每年应至少组织一次古树名木检查。 -/
def Art16AnnualMinimum (inspections : Nat) : Prop :=
  1 ≤ inspections

theorem additional_inspection_preserves_minimum (inspections : Nat)
    (minimum : Art16AnnualMinimum inspections) : Art16AnnualMinimum (inspections + 1) := by
  unfold Art16AnnualMinimum at *
  omega

example : Art16AnnualMinimum 1 := by unfold Art16AnnualMinimum; decide
example : ¬ Art16AnnualMinimum 0 := by unfold Art16AnnualMinimum; decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市古树名木保护条例»
