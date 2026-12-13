import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十九条（节选）　承包方分户或者离婚需要对原承包地进行分割承包的，分户各方或者离婚双方可分别与发包方重新签订书面承包合同，并申请换发农村土地承包经营权证、草原使用权证或者林权证。分割后的承包期限为家庭承包的剩余期限。
分割后的承包期限
-/
-- 分割后的承包期限。分户或离婚需分割的原家庭承包，使用同一时间单位比较剩余期限。
def splitTerm_3f743455ffc4_19 (splitRequired householdSplit divorce : Bool) (remaining term : Nat) : Bool :=
  splitRequired && (householdSplit || divorce) && remaining == term
theorem rule_3f743455ffc4_19 : splitTerm_3f743455ffc4_19 true true false 9 9 = true ∧ splitTerm_3f743455ffc4_19 true true false 9 10 = false := by decide
example : splitTerm_3f743455ffc4_19 true true false 9 9 = true := by decide
example : splitTerm_3f743455ffc4_19 true false true 12 12 = true := by decide
example : splitTerm_3f743455ffc4_19 true true false 9 10 = false := by decide
example : splitTerm_3f743455ffc4_19 true false false 9 9 = false := by decide

end LocalLaw.Supplement
