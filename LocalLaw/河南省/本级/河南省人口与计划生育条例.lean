import Std

/-!
《河南省人口与计划生育条例》 · 2021年11月27日第六次修正
https://sj.jiceng.zhengzhou.gov.cn/021005001/6544135.jhtml

第25条第一款（婚假）　依法办理婚姻登记的夫妻，在国家规定婚假之外增加 18 日，参加婚前医学检查的再加 7 日。

只考虑已依法登记的夫妻。国家规定的基础天数由外部传入，婚检事实已确认。
本款另有按月计算的产假和护理假，此处不将月数换算为日数。
测试中的 3 日只是输入示例。
-/

namespace LocalLaw.«河南省».«婚育假期»

/- 原文 · 第二十五条（全文）
第二十五条　依法办理婚姻登记的夫妻，除国家规定的婚假外，增加婚假十八日，参加婚前医学检查的，再增加婚假七日；符合法律、法规规定生育子女的，除国家规定的产假外，增加产假三个月，给予其配偶护理假一个月；婚假、产假、护理假期间视为出勤。
符合法律、法规规定生育子女的，在子女年满三周岁前，每年应当分别给予夫妻双方十日育儿假，育儿假期间视为出勤。
-/
def marriageDays (base : Nat) (screened : Bool) : Nat :=
  base + 18 + if screened then 7 else 0

theorem increment_iff (base : Nat) (screened : Bool) :
    marriageDays base true = marriageDays base false + 7 ∧
      (marriageDays base screened = base + 25 ↔ screened = true) := by
  cases screened <;> simp [marriageDays]

example : marriageDays 3 false = 21 ∧ marriageDays 3 true = 28 := by decide

end LocalLaw.«河南省».«婚育假期»
