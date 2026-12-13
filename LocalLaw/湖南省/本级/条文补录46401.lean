import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769364f51015c0
原文节选
第二十五条（节选）　（三）向人民防空工程内部和孔口附近排泄废水、废气，倾倒废弃物；
条文明列的对象与对应事项
-/
-- 仅译第三项所禁排泄废水、废气的情形，实施地点须在该项所限定范围内。第一项取「排泄」这类主体或条件，第二项取「废水」这类对应事项。
def listedPair_e41c11b29d9b_25 (scope item : String) : Bool :=
  (["排泄"] : List String).contains scope && (["废水", "废气"] : List String).contains item
theorem rule_e41c11b29d9b_25 (s i : String) :
    listedPair_e41c11b29d9b_25 s i = true ↔ s ∈ (["排泄"] : List String) ∧ i ∈ (["废水", "废气"] : List String) := by
  simp only [listedPair_e41c11b29d9b_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e41c11b29d9b_25 "排泄" "废水" = true := by decide
example : listedPair_e41c11b29d9b_25 "排泄" "废气" = true := by decide
example : listedPair_e41c11b29d9b_25 "排泄" "未列事项" = false := by decide
example : listedPair_e41c11b29d9b_25 "未列对象" "废气" = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第六条（节选）　军事设施保护范围包括军事禁区及其外围安全控制范围、军事管理区以及没有划入军事禁区和军事管理区的军事设施的安全保护范围。
条文明列的对象与对应事项
-/
-- 仅译条文明列的两类区域，未列入两类区域的保护范围另核。第一项取「军事设施保护范围」这类主体或条件，第二项取「军事禁区」这类对应事项。
def listedPair_99c123dc9228_6 (scope item : String) : Bool :=
  (["军事设施保护范围"] : List String).contains scope && (["军事禁区", "军事管理区"] : List String).contains item
theorem rule_99c123dc9228_6 (s i : String) :
    listedPair_99c123dc9228_6 s i = true ↔ s ∈ (["军事设施保护范围"] : List String) ∧ i ∈ (["军事禁区", "军事管理区"] : List String) := by
  simp only [listedPair_99c123dc9228_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99c123dc9228_6 "军事设施保护范围" "军事禁区" = true := by decide
example : listedPair_99c123dc9228_6 "军事设施保护范围" "军事管理区" = true := by decide
example : listedPair_99c123dc9228_6 "军事设施保护范围" "未列事项" = false := by decide
example : listedPair_99c123dc9228_6 "未列对象" "军事管理区" = false := by decide

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二十二条（节选）　公路用地两侧各五米范围内禁止新建和改建建筑物、构筑物。
条文明列的对象与对应事项
-/
-- 仅核对条文末句规定范围内两类禁止建设活动和对象，不换算距离。第一项取「新建」这类主体或条件，第二项取「建筑物」这类对应事项。
def listedPair_99c123dc9228_22 (scope item : String) : Bool :=
  (["新建", "改建"] : List String).contains scope && (["建筑物", "构筑物"] : List String).contains item
theorem rule_99c123dc9228_22 (s i : String) :
    listedPair_99c123dc9228_22 s i = true ↔ s ∈ (["新建", "改建"] : List String) ∧ i ∈ (["建筑物", "构筑物"] : List String) := by
  simp only [listedPair_99c123dc9228_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99c123dc9228_22 "新建" "建筑物" = true := by decide
example : listedPair_99c123dc9228_22 "改建" "构筑物" = true := by decide
example : listedPair_99c123dc9228_22 "新建" "未列事项" = false := by decide
example : listedPair_99c123dc9228_22 "未列对象" "构筑物" = false := by decide

/- 《湖南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688ee0a441683
原文节选
第二十九条（节选）　违反本办法第十二条、第十五条、第十六条第一款和第二款以及第十七条、第十九条规定的，分别按照《中华人民共和国反恐怖主义法》第八十八条、第八十五条、第八十六条、第八十七条处罚。
条文明列的对象与对应事项
-/
-- 仅核对本条转引的处罚条号集合，未将本办法列举项与被引条号作一一配对。第一项取「处罚」这类主体或条件，第二项取「第八十八条」这类对应事项。
def listedPair_22c157c3bc7f_29 (scope item : String) : Bool :=
  (["处罚"] : List String).contains scope && (["第八十八条", "第八十五条", "第八十六条", "第八十七条"] : List String).contains item
theorem rule_22c157c3bc7f_29 (s i : String) :
    listedPair_22c157c3bc7f_29 s i = true ↔ s ∈ (["处罚"] : List String) ∧ i ∈ (["第八十八条", "第八十五条", "第八十六条", "第八十七条"] : List String) := by
  simp only [listedPair_22c157c3bc7f_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_22c157c3bc7f_29 "处罚" "第八十八条" = true := by decide
example : listedPair_22c157c3bc7f_29 "处罚" "第八十七条" = true := by decide
example : listedPair_22c157c3bc7f_29 "处罚" "未列事项" = false := by decide
example : listedPair_22c157c3bc7f_29 "未列对象" "第八十七条" = false := by decide

end LocalLaw.Supplement
