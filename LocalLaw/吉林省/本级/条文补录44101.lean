import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十三条（节选）　在湖面区严禁从事下列活动：（一）埋放和倾倒放射性物体、有害矿物原料及废弃物；
地方行政责任与适用对象的列举
-/
-- 只列首项禁止的行为，限所列放射性物体、有害矿物原料及废弃物。第一项取「湖面区」这类主体或条件，第二项取「埋放」这类对应事项。
def listedPair_bed2be018281_13 (scope item : String) : Bool :=
  (["湖面区"] : List String).contains scope && (["埋放", "倾倒"] : List String).contains item
theorem rule_bed2be018281_13 (s i : String) :
    listedPair_bed2be018281_13 s i = true ↔ s ∈ (["湖面区"] : List String) ∧ i ∈ (["埋放", "倾倒"] : List String) := by
  simp only [listedPair_bed2be018281_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2be018281_13 "湖面区" "埋放" = true := by decide
example : listedPair_bed2be018281_13 "湖面区" "倾倒" = true := by decide
example : listedPair_bed2be018281_13 "湖面区" "未列事项" = false := by decide
example : listedPair_bed2be018281_13 "未列对象" "倾倒" = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十五条（节选）　监管场所应当对监管场所内的艾滋病病毒感染者和艾滋病病人采取防治措施，防止艾滋病的传播。
地方行政责任与适用对象的列举
-/
-- 只核对监管场所对场所内人员负有防治责任的对象。第一项取「监管场所」这类主体或条件，第二项取「艾滋病病毒感染者」这类对应事项。
def listedPair_5bf8b144e547_25 (scope item : String) : Bool :=
  (["监管场所"] : List String).contains scope && (["艾滋病病毒感染者", "艾滋病病人"] : List String).contains item
theorem rule_5bf8b144e547_25 (s i : String) :
    listedPair_5bf8b144e547_25 s i = true ↔ s ∈ (["监管场所"] : List String) ∧ i ∈ (["艾滋病病毒感染者", "艾滋病病人"] : List String) := by
  simp only [listedPair_5bf8b144e547_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5bf8b144e547_25 "监管场所" "艾滋病病毒感染者" = true := by decide
example : listedPair_5bf8b144e547_25 "监管场所" "艾滋病病人" = true := by decide
example : listedPair_5bf8b144e547_25 "监管场所" "未列事项" = false := by decide
example : listedPair_5bf8b144e547_25 "未列对象" "艾滋病病人" = false := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十六条（节选）　监管场所医疗机构或者承担监管场所医疗职责的医疗机构，应当按规定程序对监管场所内符合抗病毒治疗条件的艾滋病病毒感染者和艾滋病病人开展抗病毒治疗;及时将解除监管的艾滋病病毒感染者和艾滋病病人的有关信息告知监管场所所在地和其户籍地或者居住地的疾病预防控制机构。
地方行政责任与适用对象的列举
-/
-- 只译解除监管时这两类机构对所列人员信息的及时告知职责，受领机关另核。第一项取「监管场所医疗机构」这类主体或条件，第二项取「告知」这类对应事项。
def listedPair_5bf8b144e547_36 (scope item : String) : Bool :=
  (["监管场所医疗机构", "承担监管场所医疗职责的医疗机构"] : List String).contains scope && (["告知"] : List String).contains item
theorem rule_5bf8b144e547_36 (s i : String) :
    listedPair_5bf8b144e547_36 s i = true ↔ s ∈ (["监管场所医疗机构", "承担监管场所医疗职责的医疗机构"] : List String) ∧ i ∈ (["告知"] : List String) := by
  simp only [listedPair_5bf8b144e547_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5bf8b144e547_36 "监管场所医疗机构" "告知" = true := by decide
example : listedPair_5bf8b144e547_36 "承担监管场所医疗职责的医疗机构" "告知" = true := by decide
example : listedPair_5bf8b144e547_36 "监管场所医疗机构" "未列事项" = false := by decide
example : listedPair_5bf8b144e547_36 "未列对象" "告知" = false := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十条（节选）　鼓励医疗机构根据本医疗机构临床用药需要配制和使用中药制剂，支持应用传统工艺配制中药制剂，支持以中药制剂为基础研制中药新药，促进中医药发展。
地方行政责任与适用对象的列举
-/
-- 限本机构临床用药需要下对中药制剂的鼓励性规定。第一项取「医疗机构」这类主体或条件，第二项取「配制」这类对应事项。
def listedPair_2ec210b2fe84_30 (scope item : String) : Bool :=
  (["医疗机构"] : List String).contains scope && (["配制", "使用"] : List String).contains item
theorem rule_2ec210b2fe84_30 (s i : String) :
    listedPair_2ec210b2fe84_30 s i = true ↔ s ∈ (["医疗机构"] : List String) ∧ i ∈ (["配制", "使用"] : List String) := by
  simp only [listedPair_2ec210b2fe84_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2ec210b2fe84_30 "医疗机构" "配制" = true := by decide
example : listedPair_2ec210b2fe84_30 "医疗机构" "使用" = true := by decide
example : listedPair_2ec210b2fe84_30 "医疗机构" "未列事项" = false := by decide
example : listedPair_2ec210b2fe84_30 "未列对象" "使用" = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十八条（节选）　放射性工作场所应当实行分区管理，划分为控制区和监督区，严格控制污染扩散，保障环境安全。
地方行政责任与适用对象的列举
-/
-- 仅译分区管理的两类法定区域。第一项取「放射性工作场所」这类主体或条件，第二项取「控制区」这类对应事项。
def listedPair_480a04fad682_18 (scope item : String) : Bool :=
  (["放射性工作场所"] : List String).contains scope && (["控制区", "监督区"] : List String).contains item
theorem rule_480a04fad682_18 (s i : String) :
    listedPair_480a04fad682_18 s i = true ↔ s ∈ (["放射性工作场所"] : List String) ∧ i ∈ (["控制区", "监督区"] : List String) := by
  simp only [listedPair_480a04fad682_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_480a04fad682_18 "放射性工作场所" "控制区" = true := by decide
example : listedPair_480a04fad682_18 "放射性工作场所" "监督区" = true := by decide
example : listedPair_480a04fad682_18 "放射性工作场所" "未列事项" = false := by decide
example : listedPair_480a04fad682_18 "未列对象" "监督区" = false := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十九条（节选）　生产、销售、使用、贮存、处置放射性物质和射线装置的场所以及运输放射性物质和含放射源的射线装置的工具，应当设置明显的放射性标识、标志和中文警示说明。
地方行政责任与适用对象的列举
-/
-- 限涉及放射性物质和射线装置的对应场所应当设置的明显提示。第一项取「生产」这类主体或条件，第二项取「放射性标识」这类对应事项。
def listedPair_480a04fad682_19 (scope item : String) : Bool :=
  (["生产", "销售", "使用", "贮存", "处置"] : List String).contains scope && (["放射性标识", "标志", "中文警示说明"] : List String).contains item
theorem rule_480a04fad682_19 (s i : String) :
    listedPair_480a04fad682_19 s i = true ↔ s ∈ (["生产", "销售", "使用", "贮存", "处置"] : List String) ∧ i ∈ (["放射性标识", "标志", "中文警示说明"] : List String) := by
  simp only [listedPair_480a04fad682_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_480a04fad682_19 "生产" "放射性标识" = true := by decide
example : listedPair_480a04fad682_19 "处置" "中文警示说明" = true := by decide
example : listedPair_480a04fad682_19 "生产" "未列事项" = false := by decide
example : listedPair_480a04fad682_19 "未列对象" "中文警示说明" = false := by decide

end LocalLaw.Supplement
