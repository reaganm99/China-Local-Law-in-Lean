import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
归档原文节选
第三十二条　本条例自2004年12月1日起施
归档字形有缺损。按对照材料核对末条所指起算日，不以修订日期替代。
对照材料 https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=68492
-/
def check_70c73e77f330_32 := reached 20041201
theorem rule_70c73e77f330_32 (d : Nat) (h : check_70c73e77f330_32 d) (later : Nat) (le : d ≤ later) :
    check_70c73e77f330_32 later := reached_later h le
example : ¬ check_70c73e77f330_32 20041130 ∧ check_70c73e77f330_32 20041201 := by
  unfold check_70c73e77f330_32 reached
  decide

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
归档原文节选
第二十条　各电压等级导线的边线在计算最大风偏、各电压等级导线在计算最大弧垂的情况下，与树木等高秆植物之间的安全距离为：
+-----------------+------------------+----------------+----------------+
| 电压等级        | 最小水平距离     | 最小垂直距离   |                |
+=================+==================+================+================+
|                 |                  | 果树、经       | 其他           |
|                 |                  | 济作物、城市绿 |                |
|                 |                  | 化灌木、街道树 |                |
+-----------------+------------------+----------------+----------------+
……
仅译表头及分类关系。水平和垂直条件均需达到。本条表格在档案中有断行，不解读电压标签。适用行、对应工况的实测距离和同一行的三个最低值均由外部核定，使用同一单位。
对照材料 https://wb.flk.npc.gov.cn/dfxfg/PDF/b2795ff37b824508a99637e54200c5fe.pdf#page=4
-/
def check_6609f2a8cf6b_20 (firstCategory : Bool)
    (horizontal vertical minHorizontal minListed minOther : Nat) : Prop :=
  minHorizontal ≤ horizontal ∧
  (if firstCategory then minListed else minOther) ≤ vertical

theorem rule_6609f2a8cf6b_20 (listed : Bool) (h v mh ml mo : Nat) :
    check_6609f2a8cf6b_20 listed h v mh ml mo ↔
    mh ≤ h ∧ ((listed = true ∧ ml ≤ v) ∨ (listed = false ∧ mo ≤ v)) := by
  cases listed <;> simp [check_6609f2a8cf6b_20]

-- 数字仅测试分支，不代表电压行的实际距离。
example : check_6609f2a8cf6b_20 true 10 5 10 5 8 := by unfold check_6609f2a8cf6b_20; decide
example : ¬ check_6609f2a8cf6b_20 false 10 5 10 5 8 := by unfold check_6609f2a8cf6b_20; decide
example : check_6609f2a8cf6b_20 false 10 8 10 5 8 := by unfold check_6609f2a8cf6b_20; decide
example : ¬ check_6609f2a8cf6b_20 true 9 8 10 5 8 := by unfold check_6609f2a8cf6b_20; decide

end LocalLaw.Supplement
