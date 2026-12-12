import Std

/-
《北京市民兵预备役工作条例》 · 1994年9月9日通过，1994年12月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
-/

namespace LocalLaw.«北京市».«民兵预备役工作»

/- 原文
第十五条
民兵、预备役人员参加军事训练期间原有的待遇不变。是农村村民的，比照当地同等劳动力的收入水平由所在乡、镇人民政府给予误工补贴；是企业、事业单位职工的，由所在单位照发工资和奖金；是城市个体工商者和待业人员的，由所在街道办事处给予适当补助。

民兵、预备役人员参加军事训练期间的伙食补助和往返交通费，比照国家和本市有关规定办理。
-/

-- 仅建模参加军事训练的企业、事业单位职工由所在单位照发工资和奖金的要求。
@[reducible]
def employeePayMeetsArticle (wagesPaidAsUsual bonusesPaidAsUsual : Bool) : Prop :=
  wagesPaidAsUsual = true ∧ bonusesPaidAsUsual = true

theorem employeePayRequiresWagesAndBonuses (wages bonuses : Bool) :
    employeePayMeetsArticle wages bonuses ↔ wages = true ∧ bonuses = true := Iff.rfl

example : employeePayMeetsArticle true true := by decide
example : ¬ employeePayMeetsArticle true false := by decide
example : ¬ employeePayMeetsArticle false true := by decide

end LocalLaw.«北京市».«民兵预备役工作»
