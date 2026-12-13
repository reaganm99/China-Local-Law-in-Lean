import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第四十九条（节选）　鼓励和支持建立大数据安全实验室、大数据安全靶场、技术验证基地等，
管理制度、保护对象和法定职责的列举范围
-/
-- 只译鼓励支持建立的三类机构或场所，其他事项另计。第一项取「鼓励」这类主体或条件，第二项取「大数据安全实验室」这类对应事项。
def listedPair_a29264758ec6_49 (scope item : String) : Bool :=
  (["鼓励", "支持"] : List String).contains scope && (["大数据安全实验室", "大数据安全靶场", "技术验证基地"] : List String).contains item
theorem rule_a29264758ec6_49 (s i : String) :
    listedPair_a29264758ec6_49 s i = true ↔ s ∈ (["鼓励", "支持"] : List String) ∧ i ∈ (["大数据安全实验室", "大数据安全靶场", "技术验证基地"] : List String) := by
  simp only [listedPair_a29264758ec6_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a29264758ec6_49 "鼓励" "大数据安全实验室" = true := by decide
example : listedPair_a29264758ec6_49 "支持" "技术验证基地" = true := by decide
example : listedPair_a29264758ec6_49 "鼓励" "未列事项" = false := by decide
example : listedPair_a29264758ec6_49 "未列对象" "技术验证基地" = false := by decide

end LocalLaw.Supplement
