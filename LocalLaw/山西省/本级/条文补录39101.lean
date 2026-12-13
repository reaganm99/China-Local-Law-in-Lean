import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第八条（节选）　省、设区的市、县（市、区）三级地方志书每二十年左右编修一次。以县级以上行政区域名称冠名的地方综合年鉴按年度编辑出版。
地方综合年鉴编印周期
-/
-- 地方综合年鉴编印周期。限以县级以上行政区域名称冠名的综合年鉴，不将志书约二十年视作硬性期限。
def annualLocalBook_9b2b97be4d2e_8 (countyOrHigher areaNamed : Bool) (periodMonths : Nat) : Bool :=
  countyOrHigher && areaNamed && periodMonths == 12
theorem rule_9b2b97be4d2e_8 : annualLocalBook_9b2b97be4d2e_8 true true 12 = true ∧ annualLocalBook_9b2b97be4d2e_8 true false 12 = false := by decide
example : annualLocalBook_9b2b97be4d2e_8 true true 12 = true := by decide
example : annualLocalBook_9b2b97be4d2e_8 true false 12 = false := by decide
example : annualLocalBook_9b2b97be4d2e_8 true true 24 = false := by decide
example : annualLocalBook_9b2b97be4d2e_8 false true 12 = false := by decide

end LocalLaw.Supplement
