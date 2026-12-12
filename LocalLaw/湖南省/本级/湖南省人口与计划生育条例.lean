import Std

/-!
《湖南省人口与计划生育条例》 · 2023年5月31日修正
https://wjw.hunan.gov.cn/wjw/xxgk/zcfg/dfxfg/202502/t20250226_33596385.html

第16条第一款、第三款　符合法定生育条件的夫妻，女方产假增加 60 天，男方享受 20 天护理假，相关假期视为出勤。

分别核算本条的新增产假和护理假，假定所报天数只来自这两项。
超出本项的部分留给其他依据处理。此处不计算国家规定的产假、育儿假或实际工资。
-/

namespace LocalLaw.«湖南省».«婚育假期»

/- 原文 · 第十六条（全文）
第十六条　符合法定生育条件的夫妻，女方除享受国家规定的产假外增加产假六十天，男方享受护理假二十天。
符合法定生育条件的夫妻，在子女三周岁以内，夫妻双方每年均可享受十天育儿假。
产假、护理假和育儿假视为出勤。
-/
def credited (maternity nursing : Nat) : Nat :=
  min maternity 60 + min nursing 20

theorem credit_eq (m n : Nat) :
    credited m n = m + n ↔ m ≤ 60 ∧ n ≤ 20 := by
  unfold credited
  omega

example : credited 60 20 = 80 := by decide
example : credited 61 19 = 79 := by decide

end LocalLaw.«湖南省».«婚育假期»
