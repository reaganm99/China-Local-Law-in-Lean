import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十一条（节选）　单位缴纳养老保险费按财税法规规定列支。个人缴纳养老保险费在征收个人所得税前扣缴。
个人养老保险费税前扣除
-/
-- 个人养老保险费税前扣除。仅核对个人缴费与所得税前扣除处理，不涉及单位缴费科目。
def pensionTax_dbc68c29efae_11 (individual deductionBeforeIncomeTax : Bool)  : Bool :=
  individual && deductionBeforeIncomeTax
theorem rule_dbc68c29efae_11 : pensionTax_dbc68c29efae_11 true true = true ∧ pensionTax_dbc68c29efae_11 false true = false := by decide
example : pensionTax_dbc68c29efae_11 true true = true := by decide
example : pensionTax_dbc68c29efae_11 false true = false := by decide
example : pensionTax_dbc68c29efae_11 true false = false := by decide

end LocalLaw.Supplement
