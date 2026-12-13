import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十五条（节选）　禁止屠宰、经营、运输、遗弃下列动物和生产、经营、加工、贮藏、运输、丢弃下列动物产品:（一）封锁疫区内与所发生动物疫病有关的;（二）疫区内易感染的;（三）依法应当检疫而未经检疫或者检疫不合格的;（四）染疫或者疑似染疫的;（五）病死或者死因不明的。
地方管理事项的主体与适用清单
-/
-- 只核对所列动物的禁止行为与第四第五项情形，不扩展到动物产品。第一项取「屠宰」这类主体或条件，第二项取「染疫或者疑似染疫」这类对应事项。
def listedPair_971ca9ff90e5_15 (scope item : String) : Bool :=
  (["屠宰", "经营", "运输", "遗弃"] : List String).contains scope && (["染疫或者疑似染疫", "病死或者死因不明"] : List String).contains item
theorem rule_971ca9ff90e5_15 (s i : String) :
    listedPair_971ca9ff90e5_15 s i = true ↔ s ∈ (["屠宰", "经营", "运输", "遗弃"] : List String) ∧ i ∈ (["染疫或者疑似染疫", "病死或者死因不明"] : List String) := by
  simp only [listedPair_971ca9ff90e5_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_971ca9ff90e5_15 "屠宰" "染疫或者疑似染疫" = true := by decide
example : listedPair_971ca9ff90e5_15 "遗弃" "病死或者死因不明" = true := by decide
example : listedPair_971ca9ff90e5_15 "屠宰" "未列事项" = false := by decide
example : listedPair_971ca9ff90e5_15 "未列对象" "病死或者死因不明" = false := by decide

end LocalLaw.Supplement
