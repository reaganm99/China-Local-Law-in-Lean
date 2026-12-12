import Std

/-!
《黑龙江省人口与计划生育条例》 · 2021年10月29日第六次修正
https://www.tangyuan.gov.cn/tyx/c101951/202203/c04_269390.shtml

第34条第一款　依法登记结婚的夫妻享有 15 日婚假，参加婚前医学检查再加 10 日。
第49条第三款　婚假按工作日计算，法定休假日不计入。产假另有口径。

仅讨论依法登记的夫妻。先按工作日历标出拟休区间内的工作日，再剔除其中的法定休假日。
第二个参数只计两类日期的交集，避免将周末和法定休假日重复扣减。
-/

namespace LocalLaw.«黑龙江省».«婚育假期»

/- 原文 · 第三十四条（全文）
第三十四条　依法办理结婚登记的夫妻享受婚假十五日，参加婚前医学检查的，增加婚假十日，假期工资照发。
女职工享受产假一百八十日，不影响聘任、工资调整、职级晋升，假期待遇按照《黑龙江省女职工劳动保护条例》执行;男职工享受护理假十五日，特殊情况可以参照医疗单位意见适当延长，护理假期间工资照发。
用人单位每年给予三周岁以下婴幼儿的父母各十日育儿假，假期工资照发。
公民实行计划生育手术，享受国家规定的休假。休假期间工资照发，不影响聘任、工资调整、职级晋升及原有福利待遇。
-/
def quota (screened : Bool) : Nat := if screened then 15 + 10 else 15

theorem both_cases_iff (days : Nat) :
    (∀ screened, quota screened ≤ days) ↔ 25 ≤ days := by
  constructor
  · intro h
    exact h true
  · intro h screened
    cases screened <;> simp [quota] <;> omega

/- 原文 · 第四十九条（全文）
第四十九条　本条例所称农村居民是指户籍所在地在乡村的人员。
本条例第二章规定的生育子女数是指夫妻双方共同生育、送养子女的存活数。
本条例假期所称的“日”，除产假以外，均指工作日，不含法定休假日。
-/
def counted (scheduled overlap : Nat) : Nat := scheduled - overlap

theorem holiday_iff (screened : Bool) (overlap : Nat) :
    counted (quota screened) overlap < quota screened ↔ 0 < overlap := by
  cases screened <;> simp [counted, quota] <;> omega

example : quota true = 25 ∧ quota false = 15 := by decide
example : counted 25 1 < quota true ∧ counted 26 1 = quota true := by decide

end LocalLaw.«黑龙江省».«婚育假期»
