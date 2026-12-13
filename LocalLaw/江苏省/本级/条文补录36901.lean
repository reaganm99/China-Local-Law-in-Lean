import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第五十一条（节选）　农村灌溉排水和农村供水的用电按照农业生产用电价格执行。
农村供电适用价类
-/
-- 核对属于两类农业用电之一且执行农业生产电价的记录。
def farmRate_f9e081984c0b_51 (ruralIrrigationDrainage ruralWaterSupply agriculturalRate : Bool) : Bool :=
  (ruralIrrigationDrainage || ruralWaterSupply) && agriculturalRate
theorem rule_f9e081984c0b_51 : farmRate_f9e081984c0b_51 true false true = true ∧ farmRate_f9e081984c0b_51 false false true = false := by decide
example : farmRate_f9e081984c0b_51 true false true = true := by decide
example : farmRate_f9e081984c0b_51 false false true = false := by decide
example : farmRate_f9e081984c0b_51 true false false = false := by decide
example : farmRate_f9e081984c0b_51 false true false = false := by decide

end LocalLaw.Supplement
