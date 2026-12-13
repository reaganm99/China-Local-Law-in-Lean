import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十三条（节选）　对以营利为目的，聚众赌博或者以赌博为业的，依法追究刑事责任。
违法事由与价格例外
-/
-- 仅核地方条款列出的营利目的与两项行为之一，不作刑事定性。
def profitGambling_993d59fb52a0_13 (forProfit gathersGamblers occupational : Bool) : Bool :=
  forProfit && (gathersGamblers || occupational)
theorem rule_993d59fb52a0_13 : profitGambling_993d59fb52a0_13 true true false = true ∧ profitGambling_993d59fb52a0_13 true false false = false := by decide
example : profitGambling_993d59fb52a0_13 true true false = true := by decide
example : profitGambling_993d59fb52a0_13 true false false = false := by decide
example : profitGambling_993d59fb52a0_13 false true true = false := by decide

end LocalLaw.Supplement
