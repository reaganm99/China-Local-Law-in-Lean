import Std

/- 《上海市推进国际金融中心建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-08-22，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
-/

namespace LocalLaw.«上海市».«上海市推进国际金融中心建设条例»

/- 原文
第五十条　本市引导有关部门和金融机构等查询、应用金融领域诚信档案等行业信用信息，依法强化守信激励与失信约束。
市发展改革、地方金融等部门应当会同中央金融管理部门在沪机构推进信用信息应用，发挥信用信息在金融风险识别、监测、管理、处置等环节的作用。
市、区市场监管部门应当加强经营主体名称和经营范围等商事登记管理。除法律、行政法规和国家另有规定外，经营主体不得在名称、经营范围中使用具有金融属性的字样。
-/

/- 第五十条第三款中的经营主体名称和经营范围。经营主体在名称或经营范围使用具有金融属性的字样，且无法律、行政法规或国家另有规定的例外时，适用该款禁止 -/
def financialWordingBarred (inName inScope hasException : Bool) : Bool :=
  (inName || inScope) && !hasException

theorem financial_wording_bar_iff_use_without_exception (inName inScope hasException : Bool) :
    financialWordingBarred inName inScope hasException = true ↔
      (inName = true ∨ inScope = true) ∧ hasException = false := by
  cases inName <;> cases inScope <;> cases hasException <;> decide

example : financialWordingBarred false true false = true := by decide
example : financialWordingBarred true false true = false := by decide
example : financialWordingBarred false false false = false := by decide

end LocalLaw.«上海市».«上海市推进国际金融中心建设条例»
