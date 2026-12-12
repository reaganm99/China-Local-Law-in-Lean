import Std

/-
《广西壮族自治区人口和计划生育条例》第27条第二款（2026年9月24日第五次修正）
https://www.gxrd.gov.cn/html/art191908.html
建模范围　符合法律、法规规定生育的夫妻，女方分娩后按一孩、二孩、三孩分别增加产假 60、70、80 天。
孩次由调用者根据适用规则认定，不从本次分娩的婴儿数推算。只计本款增加额，不计国家规定的假期。
none 表示未建模，不能据此认定没有产假。
-/

namespace LocalLaw.«广西壮族自治区».«分档产假»

/- 原文 · 第二十七条（全条）
第二十七条　依法办理结婚登记的夫妻，除享受国家规定的婚假以外，增加婚假十五天。
符合法律、法规规定生育子女的夫妻，女方怀孕期间，男方享受产前检查陪护假五天；分娩后，女方除享受国家规定的生育假期以外，一孩增加产假六十天，二孩增加产假七十天，三孩增加产假八十天，同时给予男方护理假二十五天；夫妻双方在子女零至三周岁期间，每年分别累计享受育儿假十天。
职工享受前两款规定的假期期间的工资、津贴、补贴和奖金，其工作单位不得扣减。
参加生育保险的，产假期间的生育津贴按照生育保险有关规定发放；未参加生育保险的，按照女职工产假前工资的标准由用人单位支付。
建立健全假期用工成本分担机制。
-/
def additionalDays : Nat → Option Nat
  | 1 => some 60
  | 2 => some 70
  | 3 => some 80
  | _ => none

theorem atLeastSeventy (order : Nat) :
    (∃ days, additionalDays order = some days ∧ 70 ≤ days) ↔
      order = 2 ∨ order = 3 := by
  match order with
  | 0 | 1 | 2 | 3 | _ + 4 => simp [additionalDays]

example : additionalDays 2 = some 70 := by decide
example : additionalDays 4 = none := by decide

end LocalLaw.«广西壮族自治区».«分档产假»
