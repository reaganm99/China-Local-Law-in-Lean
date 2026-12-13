import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十二条（节选）　以县级以上行政区域名称冠名的地方志书每二十年左右编修一次，公开出版。以县级以上行政区域名称冠名的地方综合年鉴实行一年一鉴，公开出版。
地方综合年鉴一年一鉴
-/
-- 地方综合年鉴一年一鉴。以县级以上行政区域名称冠名，且公开出版。
def yearbook_86e00acbdc40_12 (namedCountyOrHigher publicPublication : Bool) (annualIssues : Nat) : Bool :=
  namedCountyOrHigher && publicPublication && annualIssues == 1
theorem rule_86e00acbdc40_12 : yearbook_86e00acbdc40_12 true true 1 = true ∧ yearbook_86e00acbdc40_12 true true 2 = false := by decide
example : yearbook_86e00acbdc40_12 true true 1 = true := by decide
example : yearbook_86e00acbdc40_12 true true 2 = false := by decide
example : yearbook_86e00acbdc40_12 true false 1 = false := by decide
example : yearbook_86e00acbdc40_12 false true 1 = false := by decide

end LocalLaw.Supplement
