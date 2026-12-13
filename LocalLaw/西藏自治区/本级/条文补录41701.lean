import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第八条（节选）　生育过严重遗传性疾病或严重缺陷患儿的妇女再次妊娠前，夫妻双方应当到县级以上医疗、保健机构进行医学检查。
公共政策、机构分工与行政管理事项
-/
-- 仅核对原文所列检查机构的层级类别。第一项取「县级以上」这类主体或条件，第二项取「医疗」这类对应事项。
def listedPair_2d3f842df26e_8 (scope item : String) : Bool :=
  (["县级以上"] : List String).contains scope && (["医疗", "保健机构"] : List String).contains item
theorem rule_2d3f842df26e_8 (s i : String) :
    listedPair_2d3f842df26e_8 s i = true ↔ s ∈ (["县级以上"] : List String) ∧ i ∈ (["医疗", "保健机构"] : List String) := by
  simp only [listedPair_2d3f842df26e_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2d3f842df26e_8 "县级以上" "医疗" = true := by decide
example : listedPair_2d3f842df26e_8 "县级以上" "保健机构" = true := by decide
example : listedPair_2d3f842df26e_8 "县级以上" "未列事项" = false := by decide
example : listedPair_2d3f842df26e_8 "未列对象" "保健机构" = false := by decide

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十条（节选）　自治区联合驻地解放军和武警部队开展国防教育和拥军优属拥政爱民活动，支持开展军地民族团结进步模范创建工作，促进军民融合，共同守护边境安全。
公共政策、机构分工与行政管理事项
-/
-- 实行联合开展的工作类别。第一项取「自治区」这类主体或条件，第二项取「国防教育」这类对应事项。
def listedPair_a8e2555458c8_20 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["国防教育", "拥军优属拥政爱民活动"] : List String).contains item
theorem rule_a8e2555458c8_20 (s i : String) :
    listedPair_a8e2555458c8_20 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["国防教育", "拥军优属拥政爱民活动"] : List String) := by
  simp only [listedPair_a8e2555458c8_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a8e2555458c8_20 "自治区" "国防教育" = true := by decide
example : listedPair_a8e2555458c8_20 "自治区" "拥军优属拥政爱民活动" = true := by decide
example : listedPair_a8e2555458c8_20 "自治区" "未列事项" = false := by decide
example : listedPair_a8e2555458c8_20 "未列对象" "拥军优属拥政爱民活动" = false := by decide

end LocalLaw.Supplement
