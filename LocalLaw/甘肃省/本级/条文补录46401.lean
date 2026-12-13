import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第九条（节选）　人民防空工程属国防基础设施，享受国防设施建设的优惠政策；人民防空设施建设和开发利用按有关规定减免税费。
条文明列的对象与对应事项
-/
-- 仅译本条对工程的分类及所享政策范围，税费减免条件另核。第一项取「人民防空工程」这类主体或条件，第二项取「国防基础设施」这类对应事项。
def listedPair_02d3bc83e797_9 (scope item : String) : Bool :=
  (["人民防空工程"] : List String).contains scope && (["国防基础设施", "国防设施建设的优惠政策"] : List String).contains item
theorem rule_02d3bc83e797_9 (s i : String) :
    listedPair_02d3bc83e797_9 s i = true ↔ s ∈ (["人民防空工程"] : List String) ∧ i ∈ (["国防基础设施", "国防设施建设的优惠政策"] : List String) := by
  simp only [listedPair_02d3bc83e797_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_02d3bc83e797_9 "人民防空工程" "国防基础设施" = true := by decide
example : listedPair_02d3bc83e797_9 "人民防空工程" "国防设施建设的优惠政策" = true := by decide
example : listedPair_02d3bc83e797_9 "人民防空工程" "未列事项" = false := by decide
example : listedPair_02d3bc83e797_9 "未列对象" "国防设施建设的优惠政策" = false := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第十四条（节选）　城市地下空间的开发利用，应当兼顾人民防空需要。
条文明列的对象与对应事项
-/
-- 只译开发利用城市地下空间应当兼顾的事项，行政审批另计。第一项取「城市地下空间的开发利用」这类主体或条件，第二项取「人民防空需要」这类对应事项。
def listedPair_02d3bc83e797_14 (scope item : String) : Bool :=
  (["城市地下空间的开发利用"] : List String).contains scope && (["人民防空需要"] : List String).contains item
theorem rule_02d3bc83e797_14 (s i : String) :
    listedPair_02d3bc83e797_14 s i = true ↔ s ∈ (["城市地下空间的开发利用"] : List String) ∧ i ∈ (["人民防空需要"] : List String) := by
  simp only [listedPair_02d3bc83e797_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_02d3bc83e797_14 "城市地下空间的开发利用" "人民防空需要" = true := by decide
example : listedPair_02d3bc83e797_14 "城市地下空间的开发利用" "人民防空需要" = true := by decide
example : listedPair_02d3bc83e797_14 "城市地下空间的开发利用" "未列事项" = false := by decide
example : listedPair_02d3bc83e797_14 "未列对象" "人民防空需要" = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第八条（节选）　（四）退耕还林、荒山造林区为中华鼢鼠、达乌儿鼠兔等。
条文明列的对象与对应事项
-/
-- 仅译第四项中两类造林区域列明的预防对象名称。第一项取「退耕还林」这类主体或条件，第二项取「中华鼢鼠」这类对应事项。
def listedPair_633c78c6f876_8 (scope item : String) : Bool :=
  (["退耕还林", "荒山造林区"] : List String).contains scope && (["中华鼢鼠", "达乌儿鼠兔"] : List String).contains item
theorem rule_633c78c6f876_8 (s i : String) :
    listedPair_633c78c6f876_8 s i = true ↔ s ∈ (["退耕还林", "荒山造林区"] : List String) ∧ i ∈ (["中华鼢鼠", "达乌儿鼠兔"] : List String) := by
  simp only [listedPair_633c78c6f876_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_633c78c6f876_8 "退耕还林" "中华鼢鼠" = true := by decide
example : listedPair_633c78c6f876_8 "荒山造林区" "达乌儿鼠兔" = true := by decide
example : listedPair_633c78c6f876_8 "退耕还林" "未列事项" = false := by decide
example : listedPair_633c78c6f876_8 "未列对象" "达乌儿鼠兔" = false := by decide

end LocalLaw.Supplement
