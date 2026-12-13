import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十六条（节选）　组建民兵组织除按照《民兵工作条例》规定的编组范围和原则执行外，还应遵守下列规定：（一）生产比较稳定，适龄青年较多，符合建立民兵组织条件的乡属企业，可单独编组；
乡属企业单独编组的允许条件
-/
-- 乡属企业单独编组的允许条件。只核对第一项企业条件，资格人数和引用规范要求从外部给定。
def separateOrganization_7b8bcce6671f_16 (townshipEnterprise stableProduction manyEligible qualifies : Bool)  : Bool :=
  townshipEnterprise && stableProduction && manyEligible && qualifies
theorem rule_7b8bcce6671f_16 : separateOrganization_7b8bcce6671f_16 true true true true = true ∧ separateOrganization_7b8bcce6671f_16 true false true true = false := by decide
example : separateOrganization_7b8bcce6671f_16 true true true true = true := by decide
example : separateOrganization_7b8bcce6671f_16 true false true true = false := by decide
example : separateOrganization_7b8bcce6671f_16 true true false true = false := by decide
example : separateOrganization_7b8bcce6671f_16 true true true false = false := by decide

end LocalLaw.Supplement
