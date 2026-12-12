import Std

/- 《江苏省文物保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
-/

namespace LocalLaw.«江苏省».«本级».«江苏省文物保护条例»

/- 原文
第二十三条　因进行基本建设和生产建设需要进行考古调查、勘探、发掘的，所需经费应当列入建设工程预算，并由建设单位支付。具体办法按照国家有关规定执行。
-/

/- 考古工作经费列支。因基本建设或生产建设需要开展考古调查、勘探或发掘的，经费列入建设工程预算并由建设单位支付。 -/
def archaeologyCostDuties (basic production investigation exploration excavation : Bool) :
    Bool × Bool :=
  let required := (basic || production) && (investigation || exploration || excavation)
  (required, required)

theorem productionSurveyTriggersBothDuties (basic investigation excavation : Bool) :
    archaeologyCostDuties basic true investigation true excavation = (true, true) := by
  cases basic <;> cases investigation <;> rfl

example : archaeologyCostDuties true false false false true = (true, true) := by rfl
example : archaeologyCostDuties true false false false false = (false, false) := by rfl
example : archaeologyCostDuties false false true false false = (false, false) := by rfl

/- 原文
第二十九条　文物收藏单位应当将其文物收藏清单报主管的文物行政部门备案；其中，珍贵文物收藏情况如有变动，应当及时报告原备案的文物行政部门。
-/

/- 收藏清单备案与报告。收藏单位应当备案收藏清单，珍贵文物收藏情况变动时还须向原备案部门及时报告。 -/
def collectionDuties (collectingUnit preciousCollectionChanged : Bool) : Bool × Bool :=
  (collectingUnit, collectingUnit && preciousCollectionChanged)

theorem collectionChangeAddsReporting :
    collectionDuties true true = (true, true) ∧
    collectionDuties true false = (true, false) := by decide

example : (collectionDuties true true).2 = true := by rfl
example : (collectionDuties true false).2 = false := by rfl
example : collectionDuties false true = (false, false) := by rfl

end LocalLaw.«江苏省».«本级».«江苏省文物保护条例»
