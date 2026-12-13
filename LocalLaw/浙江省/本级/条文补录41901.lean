import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二条（节选）　国防教育是全民性终身教育。
地方条文中可独立核对的职责、事项和对象
-/
-- 首句明列教育属性。第一项取「国防教育」这类主体或条件，第二项取「全民性终身教育」这类对应事项。
def listedPair_f85d4123949c_2 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["全民性终身教育"] : List String).contains item
theorem rule_f85d4123949c_2 (s i : String) :
    listedPair_f85d4123949c_2 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["全民性终身教育"] : List String) := by
  simp only [listedPair_f85d4123949c_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f85d4123949c_2 "国防教育" "全民性终身教育" = true := by decide
example : listedPair_f85d4123949c_2 "国防教育" "全民性终身教育" = true := by decide
example : listedPair_f85d4123949c_2 "国防教育" "未列事项" = false := by decide
example : listedPair_f85d4123949c_2 "未列对象" "全民性终身教育" = false := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第十七条（节选）　民兵、预备役人员的国防教育，结合政治教育、组织整顿、
地方条文中可独立核对的职责、事项和对象
-/
-- 对上述人员开展国防教育相结合的部分事项。第一项取「民兵」这类主体或条件，第二项取「政治教育」这类对应事项。
def listedPair_f85d4123949c_17 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["政治教育", "组织整顿"] : List String).contains item
theorem rule_f85d4123949c_17 (s i : String) :
    listedPair_f85d4123949c_17 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["政治教育", "组织整顿"] : List String) := by
  simp only [listedPair_f85d4123949c_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f85d4123949c_17 "民兵" "政治教育" = true := by decide
example : listedPair_f85d4123949c_17 "预备役人员" "组织整顿" = true := by decide
example : listedPair_f85d4123949c_17 "民兵" "未列事项" = false := by decide
example : listedPair_f85d4123949c_17 "未列对象" "组织整顿" = false := by decide

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第二十三条（节选）　国防教育教员应当热爱国防教育事业，具有基本的国防知识
地方条文中可独立核对的职责、事项和对象
-/
-- 核对任教的部分条件。第一项取「国防教育教员」这类主体或条件，第二项取「热爱国防教育事业」这类对应事项。
def listedPair_f85d4123949c_23 (scope item : String) : Bool :=
  (["国防教育教员"] : List String).contains scope && (["热爱国防教育事业", "基本的国防知识"] : List String).contains item
theorem rule_f85d4123949c_23 (s i : String) :
    listedPair_f85d4123949c_23 s i = true ↔ s ∈ (["国防教育教员"] : List String) ∧ i ∈ (["热爱国防教育事业", "基本的国防知识"] : List String) := by
  simp only [listedPair_f85d4123949c_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f85d4123949c_23 "国防教育教员" "热爱国防教育事业" = true := by decide
example : listedPair_f85d4123949c_23 "国防教育教员" "基本的国防知识" = true := by decide
example : listedPair_f85d4123949c_23 "国防教育教员" "未列事项" = false := by decide
example : listedPair_f85d4123949c_23 "未列对象" "基本的国防知识" = false := by decide

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第二十条（节选）　本省推进政治安全体系和能力建设，维护国家政权安全、制度安全和意识形态安全，
地方条文中可独立核对的职责、事项和对象
-/
-- 推进政治安全体系建设的维护对象。第一项取「本省」这类主体或条件，第二项取「国家政权安全」这类对应事项。
def listedPair_444d655d7443_20 (scope item : String) : Bool :=
  (["本省"] : List String).contains scope && (["国家政权安全", "制度安全", "意识形态安全"] : List String).contains item
theorem rule_444d655d7443_20 (s i : String) :
    listedPair_444d655d7443_20 s i = true ↔ s ∈ (["本省"] : List String) ∧ i ∈ (["国家政权安全", "制度安全", "意识形态安全"] : List String) := by
  simp only [listedPair_444d655d7443_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_444d655d7443_20 "本省" "国家政权安全" = true := by decide
example : listedPair_444d655d7443_20 "本省" "意识形态安全" = true := by decide
example : listedPair_444d655d7443_20 "本省" "未列事项" = false := by decide
example : listedPair_444d655d7443_20 "未列对象" "意识形态安全" = false := by decide

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第四十六条（节选）　受灾地区人民政府应当妥善做好灾民安置、灾后救助、
地方条文中可独立核对的职责、事项和对象
-/
-- 政府妥善办理的部分事项。第一项取「受灾地区人民政府」这类主体或条件，第二项取「灾民安置」这类对应事项。
def listedPair_95084866da84_46 (scope item : String) : Bool :=
  (["受灾地区人民政府"] : List String).contains scope && (["灾民安置", "灾后救助"] : List String).contains item
theorem rule_95084866da84_46 (s i : String) :
    listedPair_95084866da84_46 s i = true ↔ s ∈ (["受灾地区人民政府"] : List String) ∧ i ∈ (["灾民安置", "灾后救助"] : List String) := by
  simp only [listedPair_95084866da84_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_95084866da84_46 "受灾地区人民政府" "灾民安置" = true := by decide
example : listedPair_95084866da84_46 "受灾地区人民政府" "灾后救助" = true := by decide
example : listedPair_95084866da84_46 "受灾地区人民政府" "未列事项" = false := by decide
example : listedPair_95084866da84_46 "未列对象" "灾后救助" = false := by decide

end LocalLaw.Supplement
