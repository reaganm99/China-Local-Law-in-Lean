import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十九条（节选）　平时训练、演练、遂行非战争军事行动征用民用资源的，由使用单位按照租用方式计价结算补偿费用。
地方行政责任与适用对象的列举
-/
-- 限征用民用资源时负责计价结算补偿费用的单位及计价方式。第一项取「平时训练」这类主体或条件，第二项取「使用单位」这类对应事项。
def listedPair_d3a595e3c30e_49 (scope item : String) : Bool :=
  (["平时训练", "演练", "遂行非战争军事行动"] : List String).contains scope && (["使用单位", "租用方式"] : List String).contains item
theorem rule_d3a595e3c30e_49 (s i : String) :
    listedPair_d3a595e3c30e_49 s i = true ↔ s ∈ (["平时训练", "演练", "遂行非战争军事行动"] : List String) ∧ i ∈ (["使用单位", "租用方式"] : List String) := by
  simp only [listedPair_d3a595e3c30e_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d3a595e3c30e_49 "平时训练" "使用单位" = true := by decide
example : listedPair_d3a595e3c30e_49 "遂行非战争军事行动" "租用方式" = true := by decide
example : listedPair_d3a595e3c30e_49 "平时训练" "未列事项" = false := by decide
example : listedPair_d3a595e3c30e_49 "未列对象" "租用方式" = false := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第十三条（节选）　驻军利用符合国土空间规划的自用土地建设供部队使用的住房的，执行军队和当地人民政府住房建设有关规定，并享受相应的优惠政策。
地方行政责任与适用对象的列举
-/
-- 限驻军用符合国土空间规划的自用土地为部队建设住房应遵循的两方规定。第一项取「军队」这类主体或条件，第二项取「住房建设有关规定」这类对应事项。
def listedPair_e28281b09d7b_13 (scope item : String) : Bool :=
  (["军队", "当地人民政府"] : List String).contains scope && (["住房建设有关规定"] : List String).contains item
theorem rule_e28281b09d7b_13 (s i : String) :
    listedPair_e28281b09d7b_13 s i = true ↔ s ∈ (["军队", "当地人民政府"] : List String) ∧ i ∈ (["住房建设有关规定"] : List String) := by
  simp only [listedPair_e28281b09d7b_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e28281b09d7b_13 "军队" "住房建设有关规定" = true := by decide
example : listedPair_e28281b09d7b_13 "当地人民政府" "住房建设有关规定" = true := by decide
example : listedPair_e28281b09d7b_13 "军队" "未列事项" = false := by decide
example : listedPair_e28281b09d7b_13 "未列对象" "住房建设有关规定" = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十五条（节选）　产地检疫、调运检疫或者复检，应当按照有关技术规程实施。
地方行政责任与适用对象的列举
-/
-- 只列三类工作共同遵循的依据。第一项取「产地检疫」这类主体或条件，第二项取「有关技术规程」这类对应事项。
def listedPair_cdf282c000bd_25 (scope item : String) : Bool :=
  (["产地检疫", "调运检疫", "复检"] : List String).contains scope && (["有关技术规程"] : List String).contains item
theorem rule_cdf282c000bd_25 (s i : String) :
    listedPair_cdf282c000bd_25 s i = true ↔ s ∈ (["产地检疫", "调运检疫", "复检"] : List String) ∧ i ∈ (["有关技术规程"] : List String) := by
  simp only [listedPair_cdf282c000bd_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cdf282c000bd_25 "产地检疫" "有关技术规程" = true := by decide
example : listedPair_cdf282c000bd_25 "复检" "有关技术规程" = true := by decide
example : listedPair_cdf282c000bd_25 "产地检疫" "未列事项" = false := by decide
example : listedPair_cdf282c000bd_25 "未列对象" "有关技术规程" = false := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第四条（节选）　鼓励发展和引进高新水产养殖技术，开发名特优养殖新品种和出口创汇产品；
地方行政责任与适用对象的列举
-/
-- 所列为鼓励性政策。第一项取「发展」这类主体或条件，第二项取「高新水产养殖技术」这类对应事项。
def listedPair_c9b5488f0aca_4 (scope item : String) : Bool :=
  (["发展", "引进"] : List String).contains scope && (["高新水产养殖技术"] : List String).contains item
theorem rule_c9b5488f0aca_4 (s i : String) :
    listedPair_c9b5488f0aca_4 s i = true ↔ s ∈ (["发展", "引进"] : List String) ∧ i ∈ (["高新水产养殖技术"] : List String) := by
  simp only [listedPair_c9b5488f0aca_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c9b5488f0aca_4 "发展" "高新水产养殖技术" = true := by decide
example : listedPair_c9b5488f0aca_4 "引进" "高新水产养殖技术" = true := by decide
example : listedPair_c9b5488f0aca_4 "发展" "未列事项" = false := by decide
example : listedPair_c9b5488f0aca_4 "未列对象" "高新水产养殖技术" = false := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第五十六条（节选）　本条例规定的货值金额按照同类检疫合格及肉品品质检验合格的牲畜、牲畜产品的市场价格计算。
地方行政责任与适用对象的列举
-/
-- 货值金额以同类且检疫和肉品品质检验均合格的对象为取价依据。第一项取「牲畜」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_f61940fa982d_56 (scope item : String) : Bool :=
  (["牲畜", "牲畜产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_f61940fa982d_56 (s i : String) :
    listedPair_f61940fa982d_56 s i = true ↔ s ∈ (["牲畜", "牲畜产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_f61940fa982d_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f61940fa982d_56 "牲畜" "市场价格" = true := by decide
example : listedPair_f61940fa982d_56 "牲畜产品" "市场价格" = true := by decide
example : listedPair_f61940fa982d_56 "牲畜" "未列事项" = false := by decide
example : listedPair_f61940fa982d_56 "未列对象" "市场价格" = false := by decide

end LocalLaw.Supplement
