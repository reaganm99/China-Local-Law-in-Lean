import Std

/- 《上海市促进邮轮经济发展若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2025-12-30，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
-/

namespace LocalLaw.«上海市».«上海市促进邮轮经济发展若干规定»

/- 原文
第七条　本市加强邮轮枢纽港建设，鼓励邮轮公司以上海为母港以及始发港开发不同船型、不同航程的国际邮轮航线。
本市有序发展外国籍邮轮多点挂靠航线，鼓励外国籍邮轮在国际航线运营中连续挂靠包含上海在内的两个及以上境内邮轮港口。
本市探索试点邮轮无目的地海上游航线，鼓励国际邮轮以上海为始发港，在经批准的水域范围内进行海上巡游，期间不停靠任何港口并返回始发港。
-/

/- 第二款外国籍邮轮多点挂靠航线。鼓励外国籍邮轮在国际航线运营中连续挂靠包含上海在内的至少两个境内邮轮港口。 -/
def encouragedMultiPort (foreignFlag internationalRoute includesShanghai : Prop)
    (consecutiveDomesticPorts : Nat) : Prop :=
  foreignFlag ∧ internationalRoute ∧ includesShanghai ∧ 2 ≤ consecutiveDomesticPorts

theorem encouragedMultiPortCount {foreignFlag internationalRoute includesShanghai : Prop}
    {ports : Nat} (h : encouragedMultiPort foreignFlag internationalRoute includesShanghai ports) :
    2 ≤ ports := h.2.2.2

example : encouragedMultiPort True True True 2 := ⟨trivial, trivial, trivial, by decide⟩
example : ¬ encouragedMultiPort True True True 1 := by
  unfold encouragedMultiPort
  decide
example : ¬ encouragedMultiPort True True False 3 := by
  unfold encouragedMultiPort
  decide

end LocalLaw.«上海市».«上海市促进邮轮经济发展若干规定»
