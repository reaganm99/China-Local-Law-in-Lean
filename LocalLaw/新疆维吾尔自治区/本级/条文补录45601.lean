import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第五条（节选）　反恐怖主义、反极端主义工作应当标本兼治、综合施策，依法打击、宽严相济，尊重习俗、保障人权。
公共服务及行政工作列举的职责
-/
-- 仅列两类工作应当遵循的六项原则。第一项取「反恐怖主义」这类主体或条件，第二项取「标本兼治」这类对应事项。
def listedPair_e68acf1bd3be_5 (scope item : String) : Bool :=
  (["反恐怖主义", "反极端主义"] : List String).contains scope && (["标本兼治", "综合施策", "依法打击", "宽严相济", "尊重习俗", "保障人权"] : List String).contains item
theorem rule_e68acf1bd3be_5 (s i : String) :
    listedPair_e68acf1bd3be_5 s i = true ↔ s ∈ (["反恐怖主义", "反极端主义"] : List String) ∧ i ∈ (["标本兼治", "综合施策", "依法打击", "宽严相济", "尊重习俗", "保障人权"] : List String) := by
  simp only [listedPair_e68acf1bd3be_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_5 "反恐怖主义" "标本兼治" = true := by decide
example : listedPair_e68acf1bd3be_5 "反极端主义" "保障人权" = true := by decide
example : listedPair_e68acf1bd3be_5 "反恐怖主义" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_5 "未列对象" "保障人权" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第三十七条（节选）　上级反恐怖主义工作领导机构可以对下级反恐怖主义工作领导机构防范和应对处置工作进行调查、评估。
公共服务及行政工作列举的职责
-/
-- 仅列上级对下级相关工作的行政权限，非必行义务。第一项取「上级反恐怖主义工作领导机构」这类主体或条件，第二项取「调查」这类对应事项。
def listedPair_e68acf1bd3be_37 (scope item : String) : Bool :=
  (["上级反恐怖主义工作领导机构"] : List String).contains scope && (["调查", "评估"] : List String).contains item
theorem rule_e68acf1bd3be_37 (s i : String) :
    listedPair_e68acf1bd3be_37 s i = true ↔ s ∈ (["上级反恐怖主义工作领导机构"] : List String) ∧ i ∈ (["调查", "评估"] : List String) := by
  simp only [listedPair_e68acf1bd3be_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_37 "上级反恐怖主义工作领导机构" "调查" = true := by decide
example : listedPair_e68acf1bd3be_37 "上级反恐怖主义工作领导机构" "评估" = true := by decide
example : listedPair_e68acf1bd3be_37 "上级反恐怖主义工作领导机构" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_37 "未列对象" "评估" = false := by decide

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三条（节选）　新疆自古以来就是祖国领土不可分割的一部分。维护国家统一、民族团结、社会稳定，反对民族分裂势力、宗教极端势力、暴力恐怖势力是公民的基本义务。
公共服务及行政工作列举的职责
-/
-- 只译条文列举的三项维护义务。第一项取「公民」这类主体或条件，第二项取「维护国家统一」这类对应事项。
def listedPair_8a20a2d4bd7c_3 (scope item : String) : Bool :=
  (["公民"] : List String).contains scope && (["维护国家统一", "民族团结", "社会稳定"] : List String).contains item
theorem rule_8a20a2d4bd7c_3 (s i : String) :
    listedPair_8a20a2d4bd7c_3 s i = true ↔ s ∈ (["公民"] : List String) ∧ i ∈ (["维护国家统一", "民族团结", "社会稳定"] : List String) := by
  simp only [listedPair_8a20a2d4bd7c_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8a20a2d4bd7c_3 "公民" "维护国家统一" = true := by decide
example : listedPair_8a20a2d4bd7c_3 "公民" "社会稳定" = true := by decide
example : listedPair_8a20a2d4bd7c_3 "公民" "未列事项" = false := by decide
example : listedPair_8a20a2d4bd7c_3 "未列对象" "社会稳定" = false := by decide

end LocalLaw.Supplement
