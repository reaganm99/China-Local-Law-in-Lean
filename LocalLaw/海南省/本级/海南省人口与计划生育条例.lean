import Std

/-
《海南省人口与计划生育条例》第28条第一句（2021年12月30日第四次修正）
https://news.hndaily.cn/html/2021-12/31/content_58483_14331443.htm
建模范围　符合条例规定生育子女且在法定年龄区间内，夫妻每人每年分别累计享受 10 日育儿假。
年龄区间、年度起止和生育条件由外部核定。只计算同一年度、同一对夫妻的额度。
每人单独扣减，未假定可以相互调剂。超过额度的数据不在定理前提内。
-/

namespace LocalLaw.«海南省».«育儿假»

/- 原文 · 第二十八条（全条）
第二十八条　符合本条例规定生育子女的夫妻，在子女零至三周岁期间，每年分别享受累计十日的育儿假。育儿假期间，工资照发，享受全勤待遇。
-/
def remaining (used : Nat) : Nat := 10 - used

theorem remainingSum (a b : Nat) (ha : a ≤ 10) (hb : b ≤ 10) :
    remaining a + remaining b = 20 - (a + b) := by
  unfold remaining
  omega

example : (remaining 10, remaining 4) = (0, 6) := by decide
example : remaining 11 + remaining 0 ≠ 20 - (11 + 0) := by decide

end LocalLaw.«海南省».«育儿假»
