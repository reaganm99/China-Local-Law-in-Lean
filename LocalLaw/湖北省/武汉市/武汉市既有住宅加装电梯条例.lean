import Std

/-!
《武汉市既有住宅加装电梯条例》 · 2025年8月27日武汉市人大常委会通过，9月25日湖北省人大常委会批准，2026年1月1日起施行
https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml

仅处理属于本条例范围的同一住宅单元。专有部分面积采用相同的精确单位。
总量、参与量和同意量按同一口径汇总，人数与面积的对应关系由调用方核实。
本模型不判断其他申报、审查和施工条件。
-/

namespace LocalLaw.«湖北省».«武汉市».«加装电梯»

/- 原文 · 第七条（全文）
第七条　加装电梯应当由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
加装电梯需要占用业主专有部分的，还应当征得该专有部分的业主同意。
-/
structure Vote where
  total : Nat
  voting : Nat
  yes : Nat

def passes (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.voting ∧ v.voting ≤ v.total ∧
    2 * v.total ≤ 3 * v.voting ∧ 3 * v.voting ≤ 4 * v.yes

def meets (people area : Vote) (usesPrivate consent : Bool) : Prop :=
  passes people ∧ passes area ∧ (usesPrivate = true → consent = true)

theorem at_least_half (people area : Vote) (usesPrivate consent : Bool)
    (h : meets people area usesPrivate consent) :
    people.total ≤ 2 * people.yes ∧ area.total ≤ 2 * area.yes := by
  unfold meets passes at h
  omega

-- 6 户各 100 平方米。4 户参加、3 户同意，两个门槛都恰好达到。
example : meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ false false := by
  simp [meets, passes]
-- 同意户数和面积未变，若全员参加，同意比例变为一半。
example : ¬ meets ⟨6, 6, 3⟩ ⟨600, 600, 300⟩ false false := by
  simp [meets, passes]
-- 表决达标也不能替代被占用专有部分业主的同意。
example : ¬ meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ true false := by
  simp [meets, passes]

end LocalLaw.«湖北省».«武汉市».«加装电梯»
