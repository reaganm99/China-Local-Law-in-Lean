import Std

/-
《苏州市供水条例》 · 2020年10月28日市人大常委会通过，11月27日省人大常委会批准，2021年3月22日起施行
https://www.suzhou.gov.cn/szsrmzf/gbdfxfg/202101/beb8ccb375834edf8729e9df73e0b140.shtml
-/

namespace LocalLaw.«苏州市».«供水»

/- 原文 · 第二十四条
第二十四条　供水设施的保护范围为：
（一）直径一千毫米以上的供水管（含原水管）中心线两侧各五米；
（二）直径五百毫米以上不足一千毫米的供水管中心线两侧各二米；
（三）直径一百毫米以上不足五百毫米的供水管中心线两侧各一米；
（四）直径一百毫米以下的供水管中心线两侧各五百毫米；
（五）窨井、阀门、消火栓、伸缩器、计量仪表（箱）外一米；
（六）结算水表、排水阀、排气阀等其他管线附属设施四周五百毫米。
公共管廊（管井）内供水设施的保护范围另有规定的，从其规定。
在保护范围内，任何单位和个人不得从事法律、法规禁止的危害供水设施安全的活动。
-/

/- 第二十四条第一款第三、四项。只看普通供水管，假定没有适用第二款的
公共管廊（管井）特别规定。直径、到中心线的距离均用精确整毫米表示。
将“以上”“以下”及保护距离的边界按包含端点处理，未选择哪一项优先。 -/
def third (diameter : Nat) : Prop := 100 ≤ diameter ∧ diameter < 500
def fourth (diameter : Nat) : Prop := diameter ≤ 100

theorem sharedDiameter (diameter : Nat) :
    (third diameter ∧ fourth diameter) ↔ diameter = 100 := by
  unfold third fourth
  omega

/-- 两个管径条件同时满足，但两种保护距离得出不同判断。 -/
def different (diameter distance : Nat) : Prop :=
  third diameter ∧ fourth diameter ∧ ¬ (distance ≤ 1000 ↔ distance ≤ 500)

theorem differentCoverage (d r : Nat) :
    different d r ↔ d = 100 ∧ 500 < r ∧ r ≤ 1000 := by
  unfold different third fourth
  omega

example : different 100 750 := by simp [different, third, fourth]
example : ¬ different 100 500 := by simp [different]

/- 原文 · 第三十二条
第三十二条　用户或者供水企业对结算水表计量有异议，提出由计量部门进行检定的，另一方应当予以配合。送检期间，供水企业应当提供替换水表。
送检水表经计量部门检定，符合国家标准的，检验和更换费用由提出异议方承担；不符合国家标准的，由供水企业承担并负责更换水表。对发生异议前最近一个抄表周期的用水量，由供水企业根据检定结果计算用水量后追收或者退还水费。
插卡式水表、远传表的读数与其机械表不一致的，以机械表读数为准核定水量并结算水费。
-/

/- 第三十二条第二款。异议方为用户或供水企业之一，水表已经计量部门检定。
仅分配检验和更换费用，未涉及检定后追收或退还的水费。 -/
inductive Party where
  | customer
  | supplier
  deriving DecidableEq

def costs (objector : Party) (meetsStandard : Bool) : Party :=
  if meetsStandard then objector else .supplier

theorem supplierAlwaysPays (objector : Party) :
    (∀ result, costs objector result = .supplier) ↔ objector = .supplier := by
  constructor
  · intro h
    exact h true
  · rintro rfl result
    cases result <;> rfl

example : costs .customer false = .supplier := rfl

end LocalLaw.«苏州市».«供水»
