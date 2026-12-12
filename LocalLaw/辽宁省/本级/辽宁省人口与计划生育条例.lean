import Std

/-!
《辽宁省人口与计划生育条例》 · 2021年11月26日第六次修正
https://wjw.shenyang.gov.cn/zwgk/fdzdgknr/rkjcyjtfz/202208/t20220803_3794939.html

第19条第二款　持独生子女父母光荣证的夫妻年满 60 周岁后住院治疗，其子女享有的照料假每年累计不超过 15 日。

持证、年龄、住院及受益人身份先由外部核对。按同一年度累计，只检验天数上限。
申请量限定为正整数。即便已经超额，自然数减法的截断也不会放行新的申请。
-/

namespace LocalLaw.«辽宁省».«婚育假期»

/- 原文 · 第十九条（全文）
第十九条　依法办理婚姻登记的夫妻，除享受国家规定的婚假外，增加婚假七日；符合本条例规定生育子女的，女方除享受国家规定的产假外，增加产假六十日，男方享有护理假二十日。子女不满三周岁的夫妻，每年分别享受累计十日的育儿假。休假期间工资照发，福利待遇不变。
获得《独生子女父母光荣证》的夫妻年满六十周岁后住院治疗的，其子女所在单位应当支持其子女照料陪护，给予其子女每年累计不超过十五日的照料假。照料假期间，可以享受与在岗人员同等的待遇。
-/
def fits (used requested : Nat) : Prop :=
  0 < requested ∧ used + requested ≤ 15

theorem fits_iff (used requested : Nat) :
    fits used requested ↔ 1 ≤ requested ∧ requested ≤ 15 - used := by
  unfold fits
  omega

example : fits 13 2 := by unfold fits; decide
example : ¬ fits 13 3 ∧ ¬ fits 16 1 := by unfold fits; decide

end LocalLaw.«辽宁省».«婚育假期»
