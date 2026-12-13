import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第四十条（节选）　本办法适用于中国人民武装警察部队。军队离休、退休干部和退休士官的抚恤优待，按照本办法有关现役军人抚恤优待的规定执行。
地方行政责任与适用对象的列举
-/
-- 仅译军队退休干部和退休士官的抚恤优待适用依据。第一项取「退休干部」这类主体或条件，第二项取「本办法有关现役军人抚恤优待的规定」这类对应事项。
def listedPair_4fc0fa2ae057_40 (scope item : String) : Bool :=
  (["退休干部", "退休士官"] : List String).contains scope && (["本办法有关现役军人抚恤优待的规定"] : List String).contains item
theorem rule_4fc0fa2ae057_40 (s i : String) :
    listedPair_4fc0fa2ae057_40 s i = true ↔ s ∈ (["退休干部", "退休士官"] : List String) ∧ i ∈ (["本办法有关现役军人抚恤优待的规定"] : List String) := by
  simp only [listedPair_4fc0fa2ae057_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4fc0fa2ae057_40 "退休干部" "本办法有关现役军人抚恤优待的规定" = true := by decide
example : listedPair_4fc0fa2ae057_40 "退休士官" "本办法有关现役军人抚恤优待的规定" = true := by decide
example : listedPair_4fc0fa2ae057_40 "退休干部" "未列事项" = false := by decide
example : listedPair_4fc0fa2ae057_40 "未列对象" "本办法有关现役军人抚恤优待的规定" = false := by decide

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第九条（节选）　驻省人民解放军和人民武装警察部队要大力支持、配合地方开展国防教育工作，积极开展国防教育的理论研究活动。
地方行政责任与适用对象的列举
-/
-- 限驻省部队对地方国防教育工作的职责。第一项取「驻省人民解放军」这类主体或条件，第二项取「支持」这类对应事项。
def listedPair_6946faa686b2_9 (scope item : String) : Bool :=
  (["驻省人民解放军", "人民武装警察部队"] : List String).contains scope && (["支持", "配合"] : List String).contains item
theorem rule_6946faa686b2_9 (s i : String) :
    listedPair_6946faa686b2_9 s i = true ↔ s ∈ (["驻省人民解放军", "人民武装警察部队"] : List String) ∧ i ∈ (["支持", "配合"] : List String) := by
  simp only [listedPair_6946faa686b2_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6946faa686b2_9 "驻省人民解放军" "支持" = true := by decide
example : listedPair_6946faa686b2_9 "人民武装警察部队" "配合" = true := by decide
example : listedPair_6946faa686b2_9 "驻省人民解放军" "未列事项" = false := by decide
example : listedPair_6946faa686b2_9 "未列对象" "配合" = false := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第五十三条（节选）　鼓励有条件的地区对其他畜禽实行集中屠宰、集中检疫制度，参照本条例进行管理，具体办法由设区的市根据实际情况制定。
地方行政责任与适用对象的列举
-/
-- 限对其他畜禽的鼓励性制度安排。第一项取「有条件的地区」这类主体或条件，第二项取「集中屠宰」这类对应事项。
def listedPair_8049c53ef6ec_53 (scope item : String) : Bool :=
  (["有条件的地区"] : List String).contains scope && (["集中屠宰", "集中检疫制度"] : List String).contains item
theorem rule_8049c53ef6ec_53 (s i : String) :
    listedPair_8049c53ef6ec_53 s i = true ↔ s ∈ (["有条件的地区"] : List String) ∧ i ∈ (["集中屠宰", "集中检疫制度"] : List String) := by
  simp only [listedPair_8049c53ef6ec_53, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8049c53ef6ec_53 "有条件的地区" "集中屠宰" = true := by decide
example : listedPair_8049c53ef6ec_53 "有条件的地区" "集中检疫制度" = true := by decide
example : listedPair_8049c53ef6ec_53 "有条件的地区" "未列事项" = false := by decide
example : listedPair_8049c53ef6ec_53 "未列对象" "集中检疫制度" = false := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第五十四条（节选）　本条例规定的货值金额按照肉品品质检验合格和检疫合格的同类家畜、家畜产品的市场价格计算。
地方行政责任与适用对象的列举
-/
-- 本条例货值金额使用肉品品质检验和检疫合格的同类对象市场价格。第一项取「家畜」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_8049c53ef6ec_54 (scope item : String) : Bool :=
  (["家畜", "家畜产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_8049c53ef6ec_54 (s i : String) :
    listedPair_8049c53ef6ec_54 s i = true ↔ s ∈ (["家畜", "家畜产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_8049c53ef6ec_54, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8049c53ef6ec_54 "家畜" "市场价格" = true := by decide
example : listedPair_8049c53ef6ec_54 "家畜产品" "市场价格" = true := by decide
example : listedPair_8049c53ef6ec_54 "家畜" "未列事项" = false := by decide
example : listedPair_8049c53ef6ec_54 "未列对象" "市场价格" = false := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三十四条（节选）　逐步推行政府向具备专业技术条件的社会化防治组织购买林业有害生物疫情除治、疫情调查等服务。
地方行政责任与适用对象的列举
-/
-- 逐步推行向具备专业技术条件的社会化防治组织购买的林业有害生物防治服务。第一项取「政府」这类主体或条件，第二项取「疫情除治」这类对应事项。
def listedPair_bbfd0346473f_34 (scope item : String) : Bool :=
  (["政府"] : List String).contains scope && (["疫情除治", "疫情调查"] : List String).contains item
theorem rule_bbfd0346473f_34 (s i : String) :
    listedPair_bbfd0346473f_34 s i = true ↔ s ∈ (["政府"] : List String) ∧ i ∈ (["疫情除治", "疫情调查"] : List String) := by
  simp only [listedPair_bbfd0346473f_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bbfd0346473f_34 "政府" "疫情除治" = true := by decide
example : listedPair_bbfd0346473f_34 "政府" "疫情调查" = true := by decide
example : listedPair_bbfd0346473f_34 "政府" "未列事项" = false := by decide
example : listedPair_bbfd0346473f_34 "未列对象" "疫情调查" = false := by decide

end LocalLaw.Supplement
