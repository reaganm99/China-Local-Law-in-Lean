import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第五十条（节选）　全程电子化登记中，加具电子签名的电子文件、电子档案与纸质形式材料具有同等法律效力。
全程电子化登记的材料效力
-/
-- 同一事项的材料已分类，电子签名是否有效由外部核实。比较法律效力类别编号。
def signedElectronic_9722add26f57_50 (fullyElectronic signedDocument file archive : Bool) (digitalRank paperRank : Nat) : Bool :=
  fullyElectronic && signedDocument && (file || archive) && digitalRank == paperRank
theorem rule_9722add26f57_50 : signedElectronic_9722add26f57_50 true true true false 3 3 = true ∧ signedElectronic_9722add26f57_50 true false true false 3 3 = false := by decide
example : signedElectronic_9722add26f57_50 true true true false 3 3 = true := by decide
example : signedElectronic_9722add26f57_50 true true false true 3 3 = true := by decide
example : signedElectronic_9722add26f57_50 true false true false 3 3 = false := by decide
example : signedElectronic_9722add26f57_50 true true true false 3 4 = false := by decide
example : signedElectronic_9722add26f57_50 false true false true 3 3 = false := by decide

end LocalLaw.Supplement
