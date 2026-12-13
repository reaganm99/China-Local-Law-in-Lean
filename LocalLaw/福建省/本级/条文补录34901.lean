import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十八条（节选）　本条例实施后参加工作、个人缴费年限累计满十五年的职工和城镇个体劳动者（以下简称参保人员），退休后按月发给基本养老金，直至死亡。
按本地档案区分退休待遇的条件
-/
-- 仅核所引待遇分支的入口。按月待遇限仍在世的参保人，结算分支不计算余额。
def monthlyBasic_ba140424a521_28 (covered startedAfter retired : Bool) (months : Nat) : Bool :=
  covered && startedAfter && retired && decide (180 ≤ months)
theorem rule_ba140424a521_28 (n : Nat) (a b : Bool) : monthlyBasic_ba140424a521_28 a false b n = false := by simp [monthlyBasic_ba140424a521_28]
example : monthlyBasic_ba140424a521_28 true true true 180 = true := by decide
example : monthlyBasic_ba140424a521_28 true true true 179 = false := by decide
example : monthlyBasic_ba140424a521_28 true true false 180 = false := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十九条（节选）　本条例实施后参加工作、个人缴费年限累计不满十五年的参保人员，退休后不享受基础养老金，其个人账户储存额部分一次性支付给本人，同时终止基本养老保险关系。
按本地档案区分退休待遇的条件
-/
-- 仅核所引待遇分支的入口。按月待遇限仍在世的参保人，结算分支不计算余额。
def oneTimeAccountPayout_ba140424a521_29 (covered startedAfter retired : Bool) (months : Nat) : Bool :=
  covered && startedAfter && retired && decide (months < 180)
theorem rule_ba140424a521_29 (n : Nat) (a b : Bool) : oneTimeAccountPayout_ba140424a521_29 a false b n = false := by simp [oneTimeAccountPayout_ba140424a521_29]
example : oneTimeAccountPayout_ba140424a521_29 true true true 179 = true := by decide
example : oneTimeAccountPayout_ba140424a521_29 true true true 180 = false := by decide
example : oneTimeAccountPayout_ba140424a521_29 true true false 179 = false := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三十条（节选）　本条例实施前参加工作、实施后退休且个人缴费年限和视同缴费年限累计满十五年的参保人员，在发给基础养老金和个人账户养老金基础上，再按月发给过渡性养老金，过渡性养老金从社会统筹基金中解决。
按本地档案区分退休待遇的条件
-/
-- 两类月份按原条口径事先去重。只核过渡性养老金的附加分支。
def transitionPension_ba140424a521_30 (insured joinedBefore retiredAfter : Bool) (paid credited : Nat) : Bool :=
  insured && joinedBefore && retiredAfter && decide (180 ≤ paid + credited)
theorem rule_ba140424a521_30 (x y : Nat) : transitionPension_ba140424a521_30 true true true x y = true ↔ 180 ≤ x+y := by simp [transitionPension_ba140424a521_30]
example : transitionPension_ba140424a521_30 true true true 120 60 = true := by decide
example : transitionPension_ba140424a521_30 true true true 120 59 = false := by decide
example : transitionPension_ba140424a521_30 true false true 180 0 = false := by decide

end LocalLaw.Supplement
