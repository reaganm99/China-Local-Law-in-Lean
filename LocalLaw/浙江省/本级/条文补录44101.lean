import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十条（节选）　动物饲养场、屠宰企业的执业兽医或者动物防疫技术人员应当协助官方兽医做好动物临床健康检查、动物疫病检测、动物屠宰同步检疫、动物检疫标识加施等检疫协助工作。
地方行政责任与适用对象的列举
-/
-- 仅译应当协助官方兽医的单位与人员范围。第一项取「动物饲养场」这类主体或条件，第二项取「执业兽医」这类对应事项。
def listedPair_9948e00ffb02_20 (scope item : String) : Bool :=
  (["动物饲养场", "屠宰企业"] : List String).contains scope && (["执业兽医", "动物防疫技术人员"] : List String).contains item
theorem rule_9948e00ffb02_20 (s i : String) :
    listedPair_9948e00ffb02_20 s i = true ↔ s ∈ (["动物饲养场", "屠宰企业"] : List String) ∧ i ∈ (["执业兽医", "动物防疫技术人员"] : List String) := by
  simp only [listedPair_9948e00ffb02_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9948e00ffb02_20 "动物饲养场" "执业兽医" = true := by decide
example : listedPair_9948e00ffb02_20 "屠宰企业" "动物防疫技术人员" = true := by decide
example : listedPair_9948e00ffb02_20 "动物饲养场" "未列事项" = false := by decide
example : listedPair_9948e00ffb02_20 "未列对象" "动物防疫技术人员" = false := by decide

end LocalLaw.Supplement
