import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第十八条（节选）　企业方和职工方应当就本企业下列劳动报酬等内容进行协商：
地方条文中可独立核对的职责、事项和对象
-/
-- 本企业协商的主体与议题。第一项取「企业方」这类主体或条件，第二项取「劳动报酬」这类对应事项。
def listedPair_044effc70ce4_18 (scope item : String) : Bool :=
  (["企业方", "职工方"] : List String).contains scope && (["劳动报酬"] : List String).contains item
theorem rule_044effc70ce4_18 (s i : String) :
    listedPair_044effc70ce4_18 s i = true ↔ s ∈ (["企业方", "职工方"] : List String) ∧ i ∈ (["劳动报酬"] : List String) := by
  simp only [listedPair_044effc70ce4_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_044effc70ce4_18 "企业方" "劳动报酬" = true := by decide
example : listedPair_044effc70ce4_18 "职工方" "劳动报酬" = true := by decide
example : listedPair_044effc70ce4_18 "企业方" "未列事项" = false := by decide
example : listedPair_044effc70ce4_18 "未列对象" "劳动报酬" = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二条（节选）　国防教育是使公民增强国防观念，掌握基本的国防知识，
地方条文中可独立核对的职责、事项和对象
-/
-- 教育目标。第一项取「国防教育」这类主体或条件，第二项取「增强国防观念」这类对应事项。
def listedPair_d7341324dec9_2 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["增强国防观念", "掌握基本的国防知识"] : List String).contains item
theorem rule_d7341324dec9_2 (s i : String) :
    listedPair_d7341324dec9_2 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["增强国防观念", "掌握基本的国防知识"] : List String) := by
  simp only [listedPair_d7341324dec9_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d7341324dec9_2 "国防教育" "增强国防观念" = true := by decide
example : listedPair_d7341324dec9_2 "国防教育" "掌握基本的国防知识" = true := by decide
example : listedPair_d7341324dec9_2 "国防教育" "未列事项" = false := by decide
example : listedPair_d7341324dec9_2 "未列对象" "掌握基本的国防知识" = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第十四条（节选）　国防教育的内容应当弘扬社会主义核心价值观，突出爱国主义，
地方条文中可独立核对的职责、事项和对象
-/
-- 教育内容要求。第一项取「国防教育」这类主体或条件，第二项取「弘扬社会主义核心价值观」这类对应事项。
def listedPair_d7341324dec9_14 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["弘扬社会主义核心价值观", "突出爱国主义"] : List String).contains item
theorem rule_d7341324dec9_14 (s i : String) :
    listedPair_d7341324dec9_14 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["弘扬社会主义核心价值观", "突出爱国主义"] : List String) := by
  simp only [listedPair_d7341324dec9_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d7341324dec9_14 "国防教育" "弘扬社会主义核心价值观" = true := by decide
example : listedPair_d7341324dec9_14 "国防教育" "突出爱国主义" = true := by decide
example : listedPair_d7341324dec9_14 "国防教育" "未列事项" = false := by decide
example : listedPair_d7341324dec9_14 "未列对象" "突出爱国主义" = false := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十三条（节选）　国防教育教师应当具备下列基本条件:（一）具有较高的思想政治素质，热爱国防教育事业；
地方条文中可独立核对的职责、事项和对象
-/
-- 第一项基本条件。第一项取「国防教育教师」这类主体或条件，第二项取「较高的思想政治素质」这类对应事项。
def listedPair_d7341324dec9_33 (scope item : String) : Bool :=
  (["国防教育教师"] : List String).contains scope && (["较高的思想政治素质", "热爱国防教育事业"] : List String).contains item
theorem rule_d7341324dec9_33 (s i : String) :
    listedPair_d7341324dec9_33 s i = true ↔ s ∈ (["国防教育教师"] : List String) ∧ i ∈ (["较高的思想政治素质", "热爱国防教育事业"] : List String) := by
  simp only [listedPair_d7341324dec9_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d7341324dec9_33 "国防教育教师" "较高的思想政治素质" = true := by decide
example : listedPair_d7341324dec9_33 "国防教育教师" "热爱国防教育事业" = true := by decide
example : listedPair_d7341324dec9_33 "国防教育教师" "未列事项" = false := by decide
example : listedPair_d7341324dec9_33 "未列对象" "热爱国防教育事业" = false := by decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十一条（节选）　评审机构和评审专家评审矿产资源储量应当依据下列规定:（一）国家发布的矿产资源储量分类标准和技术标准；
地方条文中可独立核对的职责、事项和对象
-/
-- 限国家已经发布对应标准的矿种的储量评审。第一项取「评审机构」这类主体或条件，第二项取「矿产资源储量分类标准」这类对应事项。
def listedPair_958672ca2485_11 (scope item : String) : Bool :=
  (["评审机构", "评审专家"] : List String).contains scope && (["矿产资源储量分类标准", "技术标准"] : List String).contains item
theorem rule_958672ca2485_11 (s i : String) :
    listedPair_958672ca2485_11 s i = true ↔ s ∈ (["评审机构", "评审专家"] : List String) ∧ i ∈ (["矿产资源储量分类标准", "技术标准"] : List String) := by
  simp only [listedPair_958672ca2485_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_958672ca2485_11 "评审机构" "矿产资源储量分类标准" = true := by decide
example : listedPair_958672ca2485_11 "评审专家" "技术标准" = true := by decide
example : listedPair_958672ca2485_11 "评审机构" "未列事项" = false := by decide
example : listedPair_958672ca2485_11 "未列对象" "技术标准" = false := by decide

end LocalLaw.Supplement
