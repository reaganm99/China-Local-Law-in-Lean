import Std

/-!
《福建省人口与计划生育条例》 · 2022年3月30日修正
https://fgw.fujian.gov.cn/zwgk/fgzd/szcfg/202205/t20220531_5922511.htm

第24条第一款（产假）　符合条例规定生育的夫妻，女方产假延长至 158 至 180 日。

将“延长为”理解为延长后的总天数，区间包含两个端点。
已确认适用本款，不选择实际天数，不推算其他特别规定。
-/

namespace LocalLaw.«福建省».«婚育假期»

/- 原文 · 第二十四条（全文）
第二十四条　依法办理结婚登记的夫妻享受婚假十五日；符合本条例生育子女的夫妻，女方产假延长为一百五十八日至一百八十日，男方照顾假为十五日，在其子女年满三周岁之前，每年给予夫妻双方各十天育儿假。婚假、产假、照顾假、育儿假期间，工资、福利待遇不变，不影响晋升。
妇女怀孕、生育和哺乳期间，按照国家和本省有关规定享受特殊劳动保护并可以获得帮助和补偿。
将生育友好作为用人单位承担社会责任的重要方面，支持用人单位制定有利于职工平衡工作和家庭关系的措施，依法协商确定有利于照顾婴幼儿的灵活休假和弹性工作方式。
地方各级人民政府保障妇女就业合法权益，为因生育中断就业的妇女提供再就业培训服务。
-/
def inRange (total : Nat) : Prop := 158 ≤ total ∧ total ≤ 180

theorem range_iff (total : Nat) :
    inRange total ↔ ∃ extra : Nat, extra ≤ 22 ∧ total = 158 + extra := by
  unfold inRange
  constructor
  · intro h
    exact ⟨total - 158, by omega, by omega⟩
  · rintro ⟨extra, h, rfl⟩
    omega

example : inRange 158 ∧ inRange 180 := by unfold inRange; decide
example : ¬ inRange 157 ∧ ¬ inRange 181 := by unfold inRange; decide

end LocalLaw.«福建省».«婚育假期»
