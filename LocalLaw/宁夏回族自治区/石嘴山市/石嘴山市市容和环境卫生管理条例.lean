import Std

/- 《石嘴山市市容和环境卫生管理条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市市容和环境卫生管理条例»

/- 原文
第三十四条　户外广告设置人应当履行下列义务：
（一）保持户外广告内容健康，外形完好整洁。对破损、脱色、字体残缺、灯光或屏幕显示不完整的，及时维护；
（二）保持户外广告和门头店牌安全牢固，定期进行安全检查，承担安全责任；
（三）遇恶劣天气预警时，及时采取安全防范措施；
（四）出现安全隐患的，立即予以修复或者拆除，并采取措施防止安全事故发生。
-/

/- 第一项所列户外广告外观及显示缺损。户外广告出现破损、脱色、字体残缺、灯光显示不完整或屏幕显示不完整时，设置人应及时维护。 -/
def timelyMaintenanceRequired (damaged faded incompleteText incompleteLighting
    incompleteScreen : Bool) : Bool :=
  damaged || faded || incompleteText || incompleteLighting || incompleteScreen

theorem screenDefectRequiresMaintenance :
    timelyMaintenanceRequired false false false false true = true := by
  rfl

example : timelyMaintenanceRequired false true false false false = true := by rfl
example : timelyMaintenanceRequired false false false false false = false := by rfl

/- 原文
第四十九条　违反本条例规定，个人有第四十四条第（一）、第（二）项规定行为之一的，由市容和环境卫生管理部门给予警告，可以并处五元至五十元的罚款；有第（四）、第（六）项规定行为之一的，责令限期改正，给予警告，可以并处五十元至五百元罚款。
-/

/- 个人实施第四十四条指定行为时的警告、限期改正和可选罚款。按第四十四条第（一）、（二）项或第（四）、（六）项的归属，核对警告、限期改正以及选择并处罚款时的含端点金额区间。 -/
def optionalFineWithin (lower upper : Nat) (fine : Option Nat) : Bool :=
  match fine with
  | none => true
  | some amount => decide (lower ≤ amount ∧ amount ≤ upper)

def individualEnforcementMeetsRequirements (item : Nat) (warning correction : Bool)
    (fine : Option Nat) : Bool :=
  match item with
  | 1 | 2 => warning && optionalFineWithin 5 50 fine
  | 4 | 6 => warning && correction && optionalFineWithin 50 500 fine
  | _ => false

theorem higherTierRequiresCorrection (item : Nat) (fine : Option Nat) :
    (item = 4 ∨ item = 6) →
      individualEnforcementMeetsRequirements item true false fine = false := by
  rintro (rfl | rfl) <;> rfl

example : individualEnforcementMeetsRequirements 2 true false (some 5) = true := by
  decide
example : individualEnforcementMeetsRequirements 4 true true (some 500) = true := by
  decide
example : individualEnforcementMeetsRequirements 6 true true none = true := by
  decide
example : individualEnforcementMeetsRequirements 1 true false (some 51) = false := by
  decide
example : individualEnforcementMeetsRequirements 4 true true (some 49) = false := by
  decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市市容和环境卫生管理条例»
