import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第四十二条（节选）　本条例中用语的含义：（一）"百亩方"是指耕地集中连片，面积大于或等于100亩、小于1000亩的高标准粮田；"千亩方"是指耕地集中连片，面积大于或等于1000亩、小于10000亩的高标准粮田；"万亩方"是指耕地集中连片，面积大于或等于10000亩的高标准粮田。
高标准粮田的连片分级
-/
-- 高标准粮田的连片分级。按整亩核对集中连片耕地，编号一至三依次为百亩方、千亩方与万亩方。
def fieldScale_5a858afb2679_42 (contiguous highStandard : Bool) (mu rankCode : Nat) : Bool :=
  contiguous && highStandard && decide (100 ≤ mu) && rankCode == (if mu < 1000 then 1 else if mu < 10000 then 2 else 3)
theorem rule_5a858afb2679_42 : fieldScale_5a858afb2679_42 true true 100 1 = true ∧ fieldScale_5a858afb2679_42 true true 99 1 = false := by decide
example : fieldScale_5a858afb2679_42 true true 100 1 = true := by decide
example : fieldScale_5a858afb2679_42 true true 999 1 = true := by decide
example : fieldScale_5a858afb2679_42 true true 1000 2 = true := by decide
example : fieldScale_5a858afb2679_42 true true 9999 2 = true := by decide
example : fieldScale_5a858afb2679_42 true true 10000 3 = true := by decide
example : fieldScale_5a858afb2679_42 true true 99 1 = false := by decide
example : fieldScale_5a858afb2679_42 true true 1000 1 = false := by decide
example : fieldScale_5a858afb2679_42 true true 10000 2 = false := by decide
example : fieldScale_5a858afb2679_42 false true 100 1 = false := by decide

end LocalLaw.Supplement
