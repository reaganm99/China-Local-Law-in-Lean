import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十八条（节选）　政府设立的研究开发机构、高等院校取得的科技成果转化收益留归单位，不上缴国库。政府设立的研究开发机构、高等院校通过转让、许可方式取得的科技成果转化收益计入事业收入；作价投资取得的股权红利和其他投资收益计入其他收入。
科技成果转化收入分类
-/
-- 以政府设立的研究开发机构或高等院校的一笔收益为输入。核对转让许可收入和作价投资收益的不同入账科目。
def appliesTo_5ba7229fe39b_18 (governmentInstitution transferOrLicence businessRevenue investmentReturns otherRevenue : Bool) : Bool :=
  governmentInstitution && ((transferOrLicence && businessRevenue) || (investmentReturns && otherRevenue))
theorem rule_5ba7229fe39b_18 : appliesTo_5ba7229fe39b_18 true false false true true = true ∧ appliesTo_5ba7229fe39b_18 false false false true true = false := by decide
example : appliesTo_5ba7229fe39b_18 true false false true true = true := by decide
example : appliesTo_5ba7229fe39b_18 true true true false false = true := by decide
example : appliesTo_5ba7229fe39b_18 false false false true true = false := by decide
example : appliesTo_5ba7229fe39b_18 true false true false false = false := by decide
example : appliesTo_5ba7229fe39b_18 true true false false false = false := by decide
example : appliesTo_5ba7229fe39b_18 true false false false true = false := by decide
example : appliesTo_5ba7229fe39b_18 true false false true false = false := by decide

end LocalLaw.Supplement
