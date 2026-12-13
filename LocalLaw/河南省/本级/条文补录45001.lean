import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十条（节选）　对受威胁区，动物防疫监督机构应当密切监视疫病或者疫情的动态，并可以采取必要的限制、隔离等预防性措施，防止动物疫病的传入和扩散。
地方民生与行业管理的明确范围及对应职责
-/
-- 限本条受威胁区，核对法定防范动物疫病的两项目的。第一项取「动物防疫监督机构」这类主体或条件，第二项取「传入」这类对应事项。
def listedPair_7cfaf9c5b680_20 (scope item : String) : Bool :=
  (["动物防疫监督机构"] : List String).contains scope && (["传入", "扩散"] : List String).contains item
theorem rule_7cfaf9c5b680_20 (s i : String) :
    listedPair_7cfaf9c5b680_20 s i = true ↔ s ∈ (["动物防疫监督机构"] : List String) ∧ i ∈ (["传入", "扩散"] : List String) := by
  simp only [listedPair_7cfaf9c5b680_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7cfaf9c5b680_20 "动物防疫监督机构" "传入" = true := by decide
example : listedPair_7cfaf9c5b680_20 "动物防疫监督机构" "扩散" = true := by decide
example : listedPair_7cfaf9c5b680_20 "动物防疫监督机构" "未列事项" = false := by decide
example : listedPair_7cfaf9c5b680_20 "未列对象" "扩散" = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十九条（节选）　动物防疫监督机构依法对动物防疫工作进行监督。
地方民生与行业管理的明确范围及对应职责
-/
-- 只列首句依法监督的职责机关和对象。第一项取「动物防疫监督机构」这类主体或条件，第二项取「动物防疫工作」这类对应事项。
def listedPair_7cfaf9c5b680_29 (scope item : String) : Bool :=
  (["动物防疫监督机构"] : List String).contains scope && (["动物防疫工作"] : List String).contains item
theorem rule_7cfaf9c5b680_29 (s i : String) :
    listedPair_7cfaf9c5b680_29 s i = true ↔ s ∈ (["动物防疫监督机构"] : List String) ∧ i ∈ (["动物防疫工作"] : List String) := by
  simp only [listedPair_7cfaf9c5b680_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7cfaf9c5b680_29 "动物防疫监督机构" "动物防疫工作" = true := by decide
example : listedPair_7cfaf9c5b680_29 "动物防疫监督机构" "动物防疫工作" = true := by decide
example : listedPair_7cfaf9c5b680_29 "动物防疫监督机构" "未列事项" = false := by decide
example : listedPair_7cfaf9c5b680_29 "未列对象" "动物防疫工作" = false := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十九条（节选）　殡仪服务单位接到接运遗体的通知后，应及时接运遗体，并对遗体进行必要的技术处理，确保卫生，防止污染环境。
地方民生与行业管理的明确范围及对应职责
-/
-- 限收到接运通知后的法定服务和卫生责任。第一项取「殡仪服务单位」这类主体或条件，第二项取「及时接运遗体」这类对应事项。
def listedPair_64bafba1d763_19 (scope item : String) : Bool :=
  (["殡仪服务单位"] : List String).contains scope && (["及时接运遗体", "确保卫生", "防止污染环境"] : List String).contains item
theorem rule_64bafba1d763_19 (s i : String) :
    listedPair_64bafba1d763_19 s i = true ↔ s ∈ (["殡仪服务单位"] : List String) ∧ i ∈ (["及时接运遗体", "确保卫生", "防止污染环境"] : List String) := by
  simp only [listedPair_64bafba1d763_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_64bafba1d763_19 "殡仪服务单位" "及时接运遗体" = true := by decide
example : listedPair_64bafba1d763_19 "殡仪服务单位" "防止污染环境" = true := by decide
example : listedPair_64bafba1d763_19 "殡仪服务单位" "未列事项" = false := by decide
example : listedPair_64bafba1d763_19 "未列对象" "防止污染环境" = false := by decide

end LocalLaw.Supplement
