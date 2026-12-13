import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第一条（节选）　为了实施《中华人民共和国国防动员法》，结合本省实际，制定本办法。
地方行政主体、公共职责与适用对象
-/
-- 本省制定办法明示实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国国防动员法」这类对应事项。
def listedPair_c3ed34ecc74f_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国国防动员法"] : List String).contains item
theorem rule_c3ed34ecc74f_1 (s i : String) :
    listedPair_c3ed34ecc74f_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国国防动员法"] : List String) := by
  simp only [listedPair_c3ed34ecc74f_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c3ed34ecc74f_1 "本办法" "中华人民共和国国防动员法" = true := by decide
example : listedPair_c3ed34ecc74f_1 "本办法" "中华人民共和国国防动员法" = true := by decide
example : listedPair_c3ed34ecc74f_1 "本办法" "未列事项" = false := by decide
example : listedPair_c3ed34ecc74f_1 "未列对象" "中华人民共和国国防动员法" = false := by decide

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第一条（节选）　为实施《中华人民共和国国防教育法》，结合本省实际，制定本办法。
地方行政主体、公共职责与适用对象
-/
-- 本省制定办法明示实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国国防教育法」这类对应事项。
def listedPair_f9f04e62cf01_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国国防教育法"] : List String).contains item
theorem rule_f9f04e62cf01_1 (s i : String) :
    listedPair_f9f04e62cf01_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国国防教育法"] : List String) := by
  simp only [listedPair_f9f04e62cf01_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9f04e62cf01_1 "本办法" "中华人民共和国国防教育法" = true := by decide
example : listedPair_f9f04e62cf01_1 "本办法" "中华人民共和国国防教育法" = true := by decide
example : listedPair_f9f04e62cf01_1 "本办法" "未列事项" = false := by decide
example : listedPair_f9f04e62cf01_1 "未列对象" "中华人民共和国国防教育法" = false := by decide

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第二十二条（节选）　严禁捕捞、贩卖大鲵等国家规定禁止捕捞的珍贵水生野生动物。
地方行政主体、公共职责与适用对象
-/
-- 所列禁止捕捞的珍贵水生野生动物对应的两项禁令。第一项取「大鲵」这类主体或条件，第二项取「捕捞」这类对应事项。
def listedPair_5926530a6f55_22 (scope item : String) : Bool :=
  (["大鲵"] : List String).contains scope && (["捕捞", "贩卖"] : List String).contains item
theorem rule_5926530a6f55_22 (s i : String) :
    listedPair_5926530a6f55_22 s i = true ↔ s ∈ (["大鲵"] : List String) ∧ i ∈ (["捕捞", "贩卖"] : List String) := by
  simp only [listedPair_5926530a6f55_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5926530a6f55_22 "大鲵" "捕捞" = true := by decide
example : listedPair_5926530a6f55_22 "大鲵" "贩卖" = true := by decide
example : listedPair_5926530a6f55_22 "大鲵" "未列事项" = false := by decide
example : listedPair_5926530a6f55_22 "未列对象" "贩卖" = false := by decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十七条（节选）　技术贸易活动可通过常设技术市场、技术交易会、招标会、洽谈会、科技集市等多种形式进行。
地方行政主体、公共职责与适用对象
-/
-- 可选择的交易组织形式。第一项取「技术贸易活动」这类主体或条件，第二项取「常设技术市场」这类对应事项。
def listedPair_6dd7ebcc7278_17 (scope item : String) : Bool :=
  (["技术贸易活动"] : List String).contains scope && (["常设技术市场", "技术交易会", "招标会", "洽谈会", "科技集市"] : List String).contains item
theorem rule_6dd7ebcc7278_17 (s i : String) :
    listedPair_6dd7ebcc7278_17 s i = true ↔ s ∈ (["技术贸易活动"] : List String) ∧ i ∈ (["常设技术市场", "技术交易会", "招标会", "洽谈会", "科技集市"] : List String) := by
  simp only [listedPair_6dd7ebcc7278_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6dd7ebcc7278_17 "技术贸易活动" "常设技术市场" = true := by decide
example : listedPair_6dd7ebcc7278_17 "技术贸易活动" "科技集市" = true := by decide
example : listedPair_6dd7ebcc7278_17 "技术贸易活动" "未列事项" = false := by decide
example : listedPair_6dd7ebcc7278_17 "未列对象" "科技集市" = false := by decide

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十八条（节选）　整沟治理中因生态修复工程产生的土石料以及原地遗留土石料，河道疏浚产生的淤泥、泥沙，优质表土和乡土植物，优先用于本修复工程。
地方行政主体、公共职责与适用对象
-/
-- 整沟治理中优先利用去向，淤泥泥沙限河道疏浚产生。第一项取「原地遗留土石料」这类主体或条件，第二项取「本修复工程」这类对应事项。
def listedPair_7fc4d16f0a1f_18 (scope item : String) : Bool :=
  (["原地遗留土石料", "淤泥", "泥沙", "优质表土", "乡土植物"] : List String).contains scope && (["本修复工程"] : List String).contains item
theorem rule_7fc4d16f0a1f_18 (s i : String) :
    listedPair_7fc4d16f0a1f_18 s i = true ↔ s ∈ (["原地遗留土石料", "淤泥", "泥沙", "优质表土", "乡土植物"] : List String) ∧ i ∈ (["本修复工程"] : List String) := by
  simp only [listedPair_7fc4d16f0a1f_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7fc4d16f0a1f_18 "原地遗留土石料" "本修复工程" = true := by decide
example : listedPair_7fc4d16f0a1f_18 "乡土植物" "本修复工程" = true := by decide
example : listedPair_7fc4d16f0a1f_18 "原地遗留土石料" "未列事项" = false := by decide
example : listedPair_7fc4d16f0a1f_18 "未列对象" "本修复工程" = false := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第五条（节选）　公安、国家安全、国土资源、环境保护、住房和城乡建设、城乡规划、工商行政管理、质量技术监督、新闻出版广电、通信管理等有关部门和海关按照规定职责，协助做好无线电监督管理的有关工作。
地方行政主体、公共职责与适用对象
-/
-- 按规定职责协助的部分部门。第一项取「国土资源」这类主体或条件，第二项取「无线电监督管理」这类对应事项。
def listedPair_86d81edf253f_5 (scope item : String) : Bool :=
  (["国土资源", "环境保护", "住房和城乡建设", "城乡规划", "新闻出版广电", "通信管理", "海关"] : List String).contains scope && (["无线电监督管理"] : List String).contains item
theorem rule_86d81edf253f_5 (s i : String) :
    listedPair_86d81edf253f_5 s i = true ↔ s ∈ (["国土资源", "环境保护", "住房和城乡建设", "城乡规划", "新闻出版广电", "通信管理", "海关"] : List String) ∧ i ∈ (["无线电监督管理"] : List String) := by
  simp only [listedPair_86d81edf253f_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_86d81edf253f_5 "国土资源" "无线电监督管理" = true := by decide
example : listedPair_86d81edf253f_5 "海关" "无线电监督管理" = true := by decide
example : listedPair_86d81edf253f_5 "国土资源" "未列事项" = false := by decide
example : listedPair_86d81edf253f_5 "未列对象" "无线电监督管理" = false := by decide

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十三条（节选）　水工程管理单位按批准的计划进行洪水调度、防洪抢险。
地方行政主体、公共职责与适用对象
-/
-- 首句按批准计划执行的事项。第一项取「水工程管理单位」这类主体或条件，第二项取「洪水调度」这类对应事项。
def listedPair_3de1d05ccfc0_13 (scope item : String) : Bool :=
  (["水工程管理单位"] : List String).contains scope && (["洪水调度", "防洪抢险"] : List String).contains item
theorem rule_3de1d05ccfc0_13 (s i : String) :
    listedPair_3de1d05ccfc0_13 s i = true ↔ s ∈ (["水工程管理单位"] : List String) ∧ i ∈ (["洪水调度", "防洪抢险"] : List String) := by
  simp only [listedPair_3de1d05ccfc0_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3de1d05ccfc0_13 "水工程管理单位" "洪水调度" = true := by decide
example : listedPair_3de1d05ccfc0_13 "水工程管理单位" "防洪抢险" = true := by decide
example : listedPair_3de1d05ccfc0_13 "水工程管理单位" "未列事项" = false := by decide
example : listedPair_3de1d05ccfc0_13 "未列对象" "防洪抢险" = false := by decide

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第十八条（节选）　恢复汾河流域水域和湿地，在确保防洪安全的前提下，增强河道及其两侧调蓄水功能，科学利用洪水资源。
地方行政主体、公共职责与适用对象
-/
-- 该流域明确恢复的生态对象。第一项取「水域」这类主体或条件，第二项取「汾河流域」这类对应事项。
def listedPair_900383ee45fc_18 (scope item : String) : Bool :=
  (["水域", "湿地"] : List String).contains scope && (["汾河流域"] : List String).contains item
theorem rule_900383ee45fc_18 (s i : String) :
    listedPair_900383ee45fc_18 s i = true ↔ s ∈ (["水域", "湿地"] : List String) ∧ i ∈ (["汾河流域"] : List String) := by
  simp only [listedPair_900383ee45fc_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_900383ee45fc_18 "水域" "汾河流域" = true := by decide
example : listedPair_900383ee45fc_18 "湿地" "汾河流域" = true := by decide
example : listedPair_900383ee45fc_18 "水域" "未列事项" = false := by decide
example : listedPair_900383ee45fc_18 "未列对象" "汾河流域" = false := by decide

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第十九条（节选）　[燃煤发电企业应当对锅炉、汽轮机冷端等余热资源进行综合利用。
地方行政主体、公共职责与适用对象
-/
-- 企业应当综合利用的余热来源。第一项取「燃煤发电企业」这类主体或条件，第二项取「锅炉」这类对应事项。
def listedPair_0606e41092f9_19 (scope item : String) : Bool :=
  (["燃煤发电企业"] : List String).contains scope && (["锅炉", "汽轮机冷端"] : List String).contains item
theorem rule_0606e41092f9_19 (s i : String) :
    listedPair_0606e41092f9_19 s i = true ↔ s ∈ (["燃煤发电企业"] : List String) ∧ i ∈ (["锅炉", "汽轮机冷端"] : List String) := by
  simp only [listedPair_0606e41092f9_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0606e41092f9_19 "燃煤发电企业" "锅炉" = true := by decide
example : listedPair_0606e41092f9_19 "燃煤发电企业" "汽轮机冷端" = true := by decide
example : listedPair_0606e41092f9_19 "燃煤发电企业" "未列事项" = false := by decide
example : listedPair_0606e41092f9_19 "未列对象" "汽轮机冷端" = false := by decide

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第十四条（节选）　科协应协同学校及有关单位在青少年中开展适合其特点的科学技术活动，提高青少年科学技术素质，培养科学技术事业的后备人才。
地方行政主体、公共职责与适用对象
-/
-- 开展青少年科技活动的协作对象。第一项取「科协」这类主体或条件，第二项取「学校」这类对应事项。
def listedPair_07071f8c04c6_14 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["学校", "有关单位"] : List String).contains item
theorem rule_07071f8c04c6_14 (s i : String) :
    listedPair_07071f8c04c6_14 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["学校", "有关单位"] : List String) := by
  simp only [listedPair_07071f8c04c6_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_07071f8c04c6_14 "科协" "学校" = true := by decide
example : listedPair_07071f8c04c6_14 "科协" "有关单位" = true := by decide
example : listedPair_07071f8c04c6_14 "科协" "未列事项" = false := by decide
example : listedPair_07071f8c04c6_14 "未列对象" "有关单位" = false := by decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第三十七条（节选）　公安、民政、交通运输、海关、铁路、民航、邮政等部门和单位，应当为无偿献血、遗体和人体器官、角膜等组织捐献和造血干细胞捐献的转运提供绿色快捷通道，确保高效畅通。
地方行政主体、公共职责与适用对象
-/
-- 对本条所列转运应提供的便利。第一项取「民政」这类主体或条件，第二项取「绿色快捷通道」这类对应事项。
def listedPair_ff18f64d3188_37 (scope item : String) : Bool :=
  (["民政", "交通运输", "海关", "铁路", "民航", "邮政"] : List String).contains scope && (["绿色快捷通道"] : List String).contains item
theorem rule_ff18f64d3188_37 (s i : String) :
    listedPair_ff18f64d3188_37 s i = true ↔ s ∈ (["民政", "交通运输", "海关", "铁路", "民航", "邮政"] : List String) ∧ i ∈ (["绿色快捷通道"] : List String) := by
  simp only [listedPair_ff18f64d3188_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff18f64d3188_37 "民政" "绿色快捷通道" = true := by decide
example : listedPair_ff18f64d3188_37 "邮政" "绿色快捷通道" = true := by decide
example : listedPair_ff18f64d3188_37 "民政" "未列事项" = false := by decide
example : listedPair_ff18f64d3188_37 "未列对象" "绿色快捷通道" = false := by decide

/- 《山西省组织实施宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4
原文节选
第三条（节选）　宣誓誓词如下：我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强、民主、文明、和谐的社会主义国家努力奋斗！
地方行政主体、公共职责与适用对象
-/
-- 核对誓词中的承诺事项。第一项取「宣誓誓词」这类主体或条件，第二项取「维护宪法权威」这类对应事项。
def listedPair_547eb08acc24_3 (scope item : String) : Bool :=
  (["宣誓誓词"] : List String).contains scope && (["维护宪法权威", "履行法定职责", "恪尽职守", "廉洁奉公", "接受人民监督"] : List String).contains item
theorem rule_547eb08acc24_3 (s i : String) :
    listedPair_547eb08acc24_3 s i = true ↔ s ∈ (["宣誓誓词"] : List String) ∧ i ∈ (["维护宪法权威", "履行法定职责", "恪尽职守", "廉洁奉公", "接受人民监督"] : List String) := by
  simp only [listedPair_547eb08acc24_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_547eb08acc24_3 "宣誓誓词" "维护宪法权威" = true := by decide
example : listedPair_547eb08acc24_3 "宣誓誓词" "接受人民监督" = true := by decide
example : listedPair_547eb08acc24_3 "宣誓誓词" "未列事项" = false := by decide
example : listedPair_547eb08acc24_3 "未列对象" "接受人民监督" = false := by decide

end LocalLaw.Supplement
