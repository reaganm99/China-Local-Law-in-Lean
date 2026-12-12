import Std

/-!
《盐城市绿化条例》 · 2024年6月24日通过修改决定，2024年7月31日江苏省人大常委会批准修正
https://www.jsrd.gov.cn/qwfb/d_sjfg/202408/t20240806_1191826.shtml

第21条第二款　城市新建区规划绿地占总用地面积至少 35%，旧城改造区至少 30%。

假定项目分区已认定。面积使用同一计量单位，要求总用地面积为正且规划绿地不超过总用地。
算式只比较两个分区的面积比例，不核验其他绿化要求。
-/

namespace LocalLaw.«江苏省».«盐城市».«规划绿地»

/- 原文 · 第二十一条（全文）
第二十一条　重点防护林和特种用途林的面积，不得低于森林总面积的百分之三十。沿海滩涂新围垦土地用于生态防护林建设的土地面积，不得低于总面积的百分之二十。
城市新建区的规划绿地面积不得低于总用地面积的百分之三十五，旧城改造区的规划绿地面积不得低于总用地面积的百分之三十。
-/
inductive Zone where
  | newArea | renewal

def meets (zone : Zone) (land green : Nat) : Prop :=
  0 < land ∧ green ≤ land ∧
    (match zone with | .newArea => 35 | .renewal => 30) * land ≤ 100 * green

theorem old_only_iff (land green : Nat) :
    (meets .renewal land green ∧ ¬ meets .newArea land green) ↔
      30 * land ≤ 100 * green ∧ 100 * green < 35 * land := by
  simp [meets]
  omega

example : meets .renewal 100 30 ∧ ¬ meets .newArea 100 30 := by
  unfold meets
  decide
example : meets .newArea 100 35 := by unfold meets; decide

end LocalLaw.«江苏省».«盐城市».«规划绿地»
