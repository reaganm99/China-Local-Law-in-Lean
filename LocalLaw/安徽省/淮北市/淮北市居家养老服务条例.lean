import Std

/- 《淮北市居家养老服务条例》
淮北市人民代表大会常务委员会 · 索引公布日 2022-11-30，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市居家养老服务条例»

/- 原文
第十六条　市、县（区）人民政府应当为符合条件的老年人提供下列居家养老服务：
（一）为八十周岁以上老年人发放高龄津贴；
（二）为已参加基本医疗保险的六十五周岁以上老年人进行定期免费体检；
（三）为八十周岁以上特殊困难老年人、低保老年人，根据失能程度给予居家养老服务补贴；
（四）为享受国家抚恤补助待遇的在乡复员退伍军人、计划生育特殊家庭和烈士遗属、因公牺牲军人遗属、病故军人遗属中的六十周岁以上老年人提供居家养老服务补贴；
（五）依申请开展老年人能力综合评估；
（六）国家、省和市规定的其他服务。
-/

/- 第十六条第一项。以周岁判断高龄津贴的年龄条件，包含八十周岁 -/
def SeniorAllowanceAge (age : Nat) : Prop := 80 ≤ age

theorem seniorAllowance_after_threshold (age years : Nat)
    (eligible : SeniorAllowanceAge age) : SeniorAllowanceAge (age + years) :=
  Nat.le_trans eligible (Nat.le_add_right age years)

example : SeniorAllowanceAge 80 := by
  unfold SeniorAllowanceAge
  decide
example : ¬ SeniorAllowanceAge 79 := by
  unfold SeniorAllowanceAge
  decide

/- 原文
第二十八条　市、县（区）人民政府应当按照规定对下列参与居家养老服务的机构和个人给予相应补贴：
（一）为特殊困难老年人提供短期托养服务的居家养老服务机构；
（二）为符合条件家庭设置养老床位的养老机构和医疗机构；
（三）进行日常生活设施适老化改造的特殊困难老年人家庭。
-/

/- 第二十八条第一项和第三项。本模型分别记录短期托养服务机构及进行适老化改造的家庭的补贴事由 -/
def ModeledSubsidyGround
    (homeCareProvider shortStayForElderInSpecialDifficulty
      elderHouseholdInSpecialDifficulty adaptsDailyFacilities : Prop) : Prop :=
  (homeCareProvider ∧ shortStayForElderInSpecialDifficulty) ∨
  (elderHouseholdInSpecialDifficulty ∧ adaptsDailyFacilities)

theorem subsidy_needs_adaptation_without_short_stay (provider shortStay household adaptation : Prop)
    (ground : ModeledSubsidyGround provider shortStay household adaptation)
    (noShortStay : ¬ shortStay) : household ∧ adaptation :=
  ground.elim (fun h => False.elim (noShortStay h.2)) id

example : ModeledSubsidyGround True True False False := by
  unfold ModeledSubsidyGround
  decide
example : ModeledSubsidyGround False False True True := by
  unfold ModeledSubsidyGround
  decide
example : ¬ ModeledSubsidyGround True False True False := by
  unfold ModeledSubsidyGround
  decide

end LocalLaw.«安徽省».«淮北市».«淮北市居家养老服务条例»
