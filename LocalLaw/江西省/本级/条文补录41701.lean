import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十二条（节选）　生育过严重遗传性疾病或者严重缺陷患儿的妇女再次妊娠前，夫妻双方应当到取得产前诊断和遗传病诊断许可证的医疗、保健机构接受医学检查。
公共政策、机构分工与行政管理事项
-/
-- 仅列原文适用情形中医疗保健机构应具备的许可类别。第一项取「夫妻双方」这类主体或条件，第二项取「产前诊断」这类对应事项。
def listedPair_930992925cd6_12 (scope item : String) : Bool :=
  (["夫妻双方"] : List String).contains scope && (["产前诊断", "遗传病诊断"] : List String).contains item
theorem rule_930992925cd6_12 (s i : String) :
    listedPair_930992925cd6_12 s i = true ↔ s ∈ (["夫妻双方"] : List String) ∧ i ∈ (["产前诊断", "遗传病诊断"] : List String) := by
  simp only [listedPair_930992925cd6_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_930992925cd6_12 "夫妻双方" "产前诊断" = true := by decide
example : listedPair_930992925cd6_12 "夫妻双方" "遗传病诊断" = true := by decide
example : listedPair_930992925cd6_12 "夫妻双方" "未列事项" = false := by decide
example : listedPair_930992925cd6_12 "未列对象" "遗传病诊断" = false := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第十三条（节选）　建设农业有害生物监测预报站点，需要在农田、果园或者其他农业生产场所安装监测预报设施，或者植物保护人员因监测和预报防治需要，进入农田、果园或者其他农业生产场所，农民和农业生产经营组织应当配合，不得阻挠。
公共政策、机构分工与行政管理事项
-/
-- 本条指定情形下的协助义务。第一项取「农民」这类主体或条件，第二项取「配合」这类对应事项。
def listedPair_57b3eac4a48f_13 (scope item : String) : Bool :=
  (["农民", "农业生产经营组织"] : List String).contains scope && (["配合", "不得阻挠"] : List String).contains item
theorem rule_57b3eac4a48f_13 (s i : String) :
    listedPair_57b3eac4a48f_13 s i = true ↔ s ∈ (["农民", "农业生产经营组织"] : List String) ∧ i ∈ (["配合", "不得阻挠"] : List String) := by
  simp only [listedPair_57b3eac4a48f_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_57b3eac4a48f_13 "农民" "配合" = true := by decide
example : listedPair_57b3eac4a48f_13 "农业生产经营组织" "不得阻挠" = true := by decide
example : listedPair_57b3eac4a48f_13 "农民" "未列事项" = false := by decide
example : listedPair_57b3eac4a48f_13 "未列对象" "不得阻挠" = false := by decide

end LocalLaw.Supplement
