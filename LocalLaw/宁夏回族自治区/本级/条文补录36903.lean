import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十三条（节选）　对因自然灾害使基本生活受到影响或者生命财产安全面临威胁的人员，给予受灾人员救助。
受灾人员救助情形
-/
-- 两项影响都按该自然灾害所致认定，任一项满足即可。
def disasterAid_719fa6e5c2d3_43 (naturalDisaster subsistenceAffected lifeOrPropertyThreatened : Bool) : Bool :=
  naturalDisaster && (subsistenceAffected || lifeOrPropertyThreatened)
theorem rule_719fa6e5c2d3_43 : disasterAid_719fa6e5c2d3_43 true false true = true ∧ disasterAid_719fa6e5c2d3_43 false true true = false := by decide
example : disasterAid_719fa6e5c2d3_43 true false true = true := by decide
example : disasterAid_719fa6e5c2d3_43 false true true = false := by decide
example : disasterAid_719fa6e5c2d3_43 true false false = false := by decide

end LocalLaw.Supplement
