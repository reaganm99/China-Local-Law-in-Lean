import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef5a448cf79b4
原文节选
第十四条（节选）　城市规划区和人口疏散安置区域内自然形成的岩溶洞穴以及开采矿产资源后形成的山洞，符合人民防空需要的，应当纳入人民防空规划管理。
纳入规划管理的范围
-/
-- 本条列出的地域、来源与需求均由外部确认，仅判断纳入规划管理义务。
def appliesTo_46bc5766f329_14 (urbanPlanArea resettlementArea naturalKarst postMiningCave meetsPlanningNeed : Bool) : Bool :=
  (urbanPlanArea || resettlementArea) && (naturalKarst || postMiningCave) && meetsPlanningNeed
theorem rule_46bc5766f329_14 : appliesTo_46bc5766f329_14 false true false true true = true ∧ appliesTo_46bc5766f329_14 false false false true true = false := by decide
example : appliesTo_46bc5766f329_14 false true false true true = true := by decide
example : appliesTo_46bc5766f329_14 false true true false true = true := by decide
example : appliesTo_46bc5766f329_14 true false false true true = true := by decide
example : appliesTo_46bc5766f329_14 true false true false true = true := by decide
example : appliesTo_46bc5766f329_14 false false false true true = false := by decide
example : appliesTo_46bc5766f329_14 false true false false true = false := by decide
example : appliesTo_46bc5766f329_14 false true false true false = false := by decide

end LocalLaw.Supplement
