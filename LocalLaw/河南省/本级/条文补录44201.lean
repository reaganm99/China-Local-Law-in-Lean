import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二十三条（节选）　水文测验河段的保护范围为水文基本测验断面上、下游各五百米和水文测量过河索道两岸固定建筑物外二十米以内区域；
水文测量过河索道两岸固定建筑物周边
-/
-- 水文测量过河索道两岸固定建筑物周边。仅核对首项中自固定建筑物外缘起算的二十米部分，限适用首项的有堤防河道。
def hydroRopeway_458597ad7836_23 (bankFixture : Bool) (externalCm : Nat) : Bool :=
  bankFixture && decide (externalCm ≤ 2000)
theorem rule_458597ad7836_23 : hydroRopeway_458597ad7836_23 true 2000 = true ∧ hydroRopeway_458597ad7836_23 true 2001 = false := by decide
example : hydroRopeway_458597ad7836_23 true 2000 = true := by decide
example : hydroRopeway_458597ad7836_23 true 10 = true := by decide
example : hydroRopeway_458597ad7836_23 true 2001 = false := by decide
example : hydroRopeway_458597ad7836_23 false 60 = false := by decide

end LocalLaw.Supplement
