import Std

/-
《昆明市学校食品安全管理条例》第二十九条首句中的留样时长（2025年10月31日市人大常委会通过，2025年11月26日省人大常委会批准）
https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270
建模范围　学校食堂、供餐单位每餐次按品种留样，须在专用冷藏设备中存放至少 48 小时。
只比较同一餐次两个品种的留样时长。假设分别存放在符合要求的设备中，时间连续且以整数秒准确计量。
未检查品种是否齐全、容器、留样量、检验需要等其他条件，也不判断何时应当处置留样。
-/

namespace LocalLaw.«昆明市».«学校留样»

/- 原文 · 第二十九条（全条）
第二十九条　学校食堂、供餐单位应当对每餐次食品成品进行留样，按照品种将留样食品分别盛放于清洗消毒后的专用密闭容器内，在专用冷藏设备中存放48小时以上。每个品种留样量应当满足检验检测需要，并符合国家要求。
-/
def keptLongEnough (start finish : Nat) : Prop :=
  start + 48 * 60 * 60 ≤ finish

theorem laterStartControls (a b finish : Nat) :
    (keptLongEnough a finish ∧ keptLongEnough b finish) ↔
      max a b + 172800 ≤ finish := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172800 ∧ ¬ keptLongEnough 1 172800 := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172801 ∧ keptLongEnough 1 172801 := by
  unfold keptLongEnough
  omega

end LocalLaw.«昆明市».«学校留样»
