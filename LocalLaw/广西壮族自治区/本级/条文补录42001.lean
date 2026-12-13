import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f233853202
原文节选
第二十二条（节选）　在下列场所周边距离10米至300米内，不得举行集会、游行、示威，经自治区人民政府批准的除外：（一）国宾下榻处；
场所周边集会游行示威的许可例外
-/
-- 场所周边集会游行示威的许可例外。限第一项，按整米闭区间判断且排除获自治区人民政府批准的情形。
def permitException_3bc7113b5e5a_22 (listedGathering aroundGuestResidence regionApproved : Bool) (meters : Nat) : Bool :=
  listedGathering && aroundGuestResidence && !regionApproved && decide (10 ≤ meters) && decide (meters ≤ 300)
theorem rule_3bc7113b5e5a_22 : permitException_3bc7113b5e5a_22 true true false 10 = true ∧ permitException_3bc7113b5e5a_22 true true false 9 = false := by decide
example : permitException_3bc7113b5e5a_22 true true false 10 = true := by decide
example : permitException_3bc7113b5e5a_22 true true false 300 = true := by decide
example : permitException_3bc7113b5e5a_22 true true false 9 = false := by decide
example : permitException_3bc7113b5e5a_22 true true false 301 = false := by decide
example : permitException_3bc7113b5e5a_22 true true true 200 = false := by decide

end LocalLaw.Supplement
