import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十四条（节选）　经营者不得采用下列手段侵犯商业秘密：（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密；
公共政策、机构分工与行政管理事项
-/
-- 禁止以所列不正当手段获取。第一项取「商业秘密」这类主体或条件，第二项取「盗窃」这类对应事项。
def listedPair_3d6bc906a97c_14 (scope item : String) : Bool :=
  (["商业秘密"] : List String).contains scope && (["盗窃", "利诱", "胁迫"] : List String).contains item
theorem rule_3d6bc906a97c_14 (s i : String) :
    listedPair_3d6bc906a97c_14 s i = true ↔ s ∈ (["商业秘密"] : List String) ∧ i ∈ (["盗窃", "利诱", "胁迫"] : List String) := by
  simp only [listedPair_3d6bc906a97c_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3d6bc906a97c_14 "商业秘密" "盗窃" = true := by decide
example : listedPair_3d6bc906a97c_14 "商业秘密" "胁迫" = true := by decide
example : listedPair_3d6bc906a97c_14 "商业秘密" "未列事项" = false := by decide
example : listedPair_3d6bc906a97c_14 "未列对象" "胁迫" = false := by decide

end LocalLaw.Supplement
