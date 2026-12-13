import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十四条（节选）　国防教育应当因地制宜，创新方法，可以采用下列形式：（一）出版报刊、书籍、电子读物；
地方条文中可独立核对的职责、事项和对象
-/
-- 可采用的出版传播载体。第一项取「国防教育」这类主体或条件，第二项取「报刊」这类对应事项。
def listedPair_39cdaeadabad_14 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["报刊", "书籍", "电子读物"] : List String).contains item
theorem rule_39cdaeadabad_14 (s i : String) :
    listedPair_39cdaeadabad_14 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["报刊", "书籍", "电子读物"] : List String) := by
  simp only [listedPair_39cdaeadabad_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_39cdaeadabad_14 "国防教育" "报刊" = true := by decide
example : listedPair_39cdaeadabad_14 "国防教育" "电子读物" = true := by decide
example : listedPair_39cdaeadabad_14 "国防教育" "未列事项" = false := by decide
example : listedPair_39cdaeadabad_14 "未列对象" "电子读物" = false := by decide

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第十九条（节选）　民兵、预备役人员的国防教育应当结合政治教育、组织整顿、
地方条文中可独立核对的职责、事项和对象
-/
-- 国防教育应结合的其他工作。第一项取「民兵」这类主体或条件，第二项取「政治教育」这类对应事项。
def listedPair_39cdaeadabad_19 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["政治教育", "组织整顿"] : List String).contains item
theorem rule_39cdaeadabad_19 (s i : String) :
    listedPair_39cdaeadabad_19 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["政治教育", "组织整顿"] : List String) := by
  simp only [listedPair_39cdaeadabad_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_39cdaeadabad_19 "民兵" "政治教育" = true := by decide
example : listedPair_39cdaeadabad_19 "预备役人员" "组织整顿" = true := by decide
example : listedPair_39cdaeadabad_19 "民兵" "未列事项" = false := by decide
example : listedPair_39cdaeadabad_19 "未列对象" "组织整顿" = false := by decide

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第四条（节选）　教师是履行教育教学职责的专业人员，
地方条文中可独立核对的职责、事项和对象
-/
-- 条文首句的职业身份。第一项取「教师」这类主体或条件，第二项取「履行教育教学职责的专业人员」这类对应事项。
def listedPair_af53c6979373_4 (scope item : String) : Bool :=
  (["教师"] : List String).contains scope && (["履行教育教学职责的专业人员"] : List String).contains item
theorem rule_af53c6979373_4 (s i : String) :
    listedPair_af53c6979373_4 s i = true ↔ s ∈ (["教师"] : List String) ∧ i ∈ (["履行教育教学职责的专业人员"] : List String) := by
  simp only [listedPair_af53c6979373_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_af53c6979373_4 "教师" "履行教育教学职责的专业人员" = true := by decide
example : listedPair_af53c6979373_4 "教师" "履行教育教学职责的专业人员" = true := by decide
example : listedPair_af53c6979373_4 "教师" "未列事项" = false := by decide
example : listedPair_af53c6979373_4 "未列对象" "履行教育教学职责的专业人员" = false := by decide

end LocalLaw.Supplement
