import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十八条（节选）　对遭受自然灾害侵害，自救能力弱、生活困难、急需救助的受灾人员，给予因灾临时生活困难救助。
因灾临时生活救助条件
-/
-- 各条件由救助事实给出，只核对本条临时生活困难救助对象。
def temporaryAid_719fa6e5c2d3_48 (disasterVictim limitedSelfHelp hardship urgentNeed : Bool) : Bool :=
  disasterVictim && limitedSelfHelp && hardship && urgentNeed
theorem rule_719fa6e5c2d3_48 : temporaryAid_719fa6e5c2d3_48 true true true true = true ∧ temporaryAid_719fa6e5c2d3_48 false true true true = false := by decide
example : temporaryAid_719fa6e5c2d3_48 true true true true = true := by decide
example : temporaryAid_719fa6e5c2d3_48 false true true true = false := by decide
example : temporaryAid_719fa6e5c2d3_48 true false true true = false := by decide
example : temporaryAid_719fa6e5c2d3_48 true true false true = false := by decide
example : temporaryAid_719fa6e5c2d3_48 true true true false = false := by decide

end LocalLaw.Supplement
