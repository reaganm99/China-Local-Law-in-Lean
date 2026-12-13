import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二十六条（节选）　在一个纳税年度内，企业技术转让所得不超过500万元的部分，免征企业所得税；超过500万元的部分，减半征收企业所得税。
年度技术转让所得分段待遇
-/
-- 按同一纳税年度企业技术转让所得整元数，核对免征部分与按减半征收处理的所得部分。两个分量均非税额。
def transferParts_0eb8de38e23c_26 (annualYuan exemptPart halfRatePart : Nat) : Bool :=
  exemptPart == min annualYuan 5000000 && halfRatePart == annualYuan - 5000000
theorem rule_0eb8de38e23c_26 : transferParts_0eb8de38e23c_26 5000000 5000000 0 = true ∧ transferParts_0eb8de38e23c_26 5000001 0 5000001 = false := by decide
example : transferParts_0eb8de38e23c_26 5000000 5000000 0 = true := by decide
example : transferParts_0eb8de38e23c_26 5000001 5000000 1 = true := by decide
example : transferParts_0eb8de38e23c_26 100 100 0 = true := by decide
example : transferParts_0eb8de38e23c_26 5000001 0 5000001 = false := by decide
example : transferParts_0eb8de38e23c_26 5000001 5000000 0 = false := by decide

end LocalLaw.Supplement
