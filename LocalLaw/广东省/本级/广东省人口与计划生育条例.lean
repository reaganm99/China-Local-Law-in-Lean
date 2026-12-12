import Std

/-
《广东省人口与计划生育条例》第30条第一款（2021年12月1日第九次修正）
https://www.hengqin.gov.cn/lab/flfg/sgaflfg/gdsfg/content/post_3859921.html
建模范围　符合法律、法规规定生育子女的夫妻，女方奖励假 80 日，男方陪产假 15 日。
本例假定生育条件已满足，分别核对两项额度。合计仅用于检验分配错误，条文未设共享额度。
仅计算本款两项假期，不处理工资、福利、其他假期或实际休假天数。
-/

namespace LocalLaw.«广东省».«生育假期»

/- 原文 · 第三十条（全条）
第三十条　符合法律、法规规定生育子女的夫妻，女方享受八十日的奖励假，男方享受十五日的陪产假。在规定假期内照发工资，不影响福利待遇和全勤评奖。
符合法律、法规规定生育子女的，在子女三周岁以内，父母每年各享受十日的育儿假。假期用工成本分担，按照国家和省的有关规定执行。
-/
def meetsBoth (reward partner : Nat) : Prop :=
  80 ≤ reward ∧ 15 ≤ partner

theorem exactAllocation (reward partner : Nat) (total : reward + partner = 95) :
    meetsBoth reward partner ↔ reward = 80 ∧ partner = 15 := by
  unfold meetsBoth
  omega

example : meetsBoth 80 15 := by unfold meetsBoth; omega
example : ¬ meetsBoth 81 14 := by unfold meetsBoth; omega

end LocalLaw.«广东省».«生育假期»
