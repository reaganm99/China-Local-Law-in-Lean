import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十条（节选）　自治区发展和改革、经济和信息化、商务、国土资源、环境保护、工商行政、质监、地税、国税、海关、检验检疫、边防、金融监管、公安、道路运输、路政海事、消防等主管部门可以在开发区设立机构或派驻监管人员，办理业务，实施监督管理。
地方管理事项的主体与适用清单
-/
-- 仅核对自治区相关主管部门在开发区办理业务和实施监管的两种可选方式。第一项取「发展和改革」这类主体或条件，第二项取「设立机构」这类对应事项。
def listedPair_71aceb39468a_10 (scope item : String) : Bool :=
  (["发展和改革", "经济和信息化", "商务", "国土资源", "环境保护", "工商行政", "质监", "地税", "国税", "海关", "检验检疫", "边防", "金融监管", "公安", "道路运输", "路政海事", "消防"] : List String).contains scope && (["设立机构", "派驻监管人员"] : List String).contains item
theorem rule_71aceb39468a_10 (s i : String) :
    listedPair_71aceb39468a_10 s i = true ↔ s ∈ (["发展和改革", "经济和信息化", "商务", "国土资源", "环境保护", "工商行政", "质监", "地税", "国税", "海关", "检验检疫", "边防", "金融监管", "公安", "道路运输", "路政海事", "消防"] : List String) ∧ i ∈ (["设立机构", "派驻监管人员"] : List String) := by
  simp only [listedPair_71aceb39468a_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_71aceb39468a_10 "发展和改革" "设立机构" = true := by decide
example : listedPair_71aceb39468a_10 "消防" "派驻监管人员" = true := by decide
example : listedPair_71aceb39468a_10 "发展和改革" "未列事项" = false := by decide
example : listedPair_71aceb39468a_10 "未列对象" "派驻监管人员" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第四条（节选）　自治区人民政府、新疆军区领导全区人民防空工作。
地方管理事项的主体与适用清单
-/
-- 仅译首句的共同领导主体，未列具体工作内容。第一项取「自治区人民政府」这类主体或条件，第二项取「领导全区人民防空工作」这类对应事项。
def listedPair_5696afbbb09f_4 (scope item : String) : Bool :=
  (["自治区人民政府", "新疆军区"] : List String).contains scope && (["领导全区人民防空工作"] : List String).contains item
theorem rule_5696afbbb09f_4 (s i : String) :
    listedPair_5696afbbb09f_4 s i = true ↔ s ∈ (["自治区人民政府", "新疆军区"] : List String) ∧ i ∈ (["领导全区人民防空工作"] : List String) := by
  simp only [listedPair_5696afbbb09f_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5696afbbb09f_4 "自治区人民政府" "领导全区人民防空工作" = true := by decide
example : listedPair_5696afbbb09f_4 "新疆军区" "领导全区人民防空工作" = true := by decide
example : listedPair_5696afbbb09f_4 "自治区人民政府" "未列事项" = false := by decide
example : listedPair_5696afbbb09f_4 "未列对象" "领导全区人民防空工作" = false := by decide

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十八条（节选）　本条例规定的货值金额按照同类检疫合格以及肉品品质检验合格的畜禽、畜禽产品的市场价格计算。
地方管理事项的主体与适用清单
-/
-- 限同类且检疫以及肉品品质检验合格的取价对象。第一项取「畜禽」这类主体或条件，第二项取「市场价格」这类对应事项。
def listedPair_fa1568400a61_48 (scope item : String) : Bool :=
  (["畜禽", "畜禽产品"] : List String).contains scope && (["市场价格"] : List String).contains item
theorem rule_fa1568400a61_48 (s i : String) :
    listedPair_fa1568400a61_48 s i = true ↔ s ∈ (["畜禽", "畜禽产品"] : List String) ∧ i ∈ (["市场价格"] : List String) := by
  simp only [listedPair_fa1568400a61_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fa1568400a61_48 "畜禽" "市场价格" = true := by decide
example : listedPair_fa1568400a61_48 "畜禽产品" "市场价格" = true := by decide
example : listedPair_fa1568400a61_48 "畜禽" "未列事项" = false := by decide
example : listedPair_fa1568400a61_48 "未列对象" "市场价格" = false := by decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第六条（节选）　自治区加强国家实验室（基地）、全国重点实验室、新疆实验室、高水平科学技术研究开发机构和研究型大学、科技领军企业等战略科技力量建设，提升核心竞争力和支持保障能力。
地方管理事项的主体与适用清单
-/
-- 自治区加强战略科技力量建设的对象和两项提升目标。第一项取「国家实验室（基地）」这类主体或条件，第二项取「核心竞争力」这类对应事项。
def listedPair_a983a44f3999_6 (scope item : String) : Bool :=
  (["国家实验室（基地）", "全国重点实验室", "新疆实验室", "高水平科学技术研究开发机构", "研究型大学", "科技领军企业"] : List String).contains scope && (["核心竞争力", "支持保障能力"] : List String).contains item
theorem rule_a983a44f3999_6 (s i : String) :
    listedPair_a983a44f3999_6 s i = true ↔ s ∈ (["国家实验室（基地）", "全国重点实验室", "新疆实验室", "高水平科学技术研究开发机构", "研究型大学", "科技领军企业"] : List String) ∧ i ∈ (["核心竞争力", "支持保障能力"] : List String) := by
  simp only [listedPair_a983a44f3999_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a983a44f3999_6 "国家实验室（基地）" "核心竞争力" = true := by decide
example : listedPair_a983a44f3999_6 "科技领军企业" "支持保障能力" = true := by decide
example : listedPair_a983a44f3999_6 "国家实验室（基地）" "未列事项" = false := by decide
example : listedPair_a983a44f3999_6 "未列对象" "支持保障能力" = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十条（节选）　艾滋病病毒感染者和艾滋病病人原则上在其住所地接受随访、治疗与救助。
地方管理事项的主体与适用清单
-/
-- 仅核对原则上在住所地接受各项服务的对象，不排除例外。第一项取「艾滋病病毒感染者」这类主体或条件，第二项取「随访」这类对应事项。
def listedPair_ff72401dd178_40 (scope item : String) : Bool :=
  (["艾滋病病毒感染者", "艾滋病病人"] : List String).contains scope && (["随访", "治疗", "救助"] : List String).contains item
theorem rule_ff72401dd178_40 (s i : String) :
    listedPair_ff72401dd178_40 s i = true ↔ s ∈ (["艾滋病病毒感染者", "艾滋病病人"] : List String) ∧ i ∈ (["随访", "治疗", "救助"] : List String) := by
  simp only [listedPair_ff72401dd178_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff72401dd178_40 "艾滋病病毒感染者" "随访" = true := by decide
example : listedPair_ff72401dd178_40 "艾滋病病人" "救助" = true := by decide
example : listedPair_ff72401dd178_40 "艾滋病病毒感染者" "未列事项" = false := by decide
example : listedPair_ff72401dd178_40 "未列对象" "救助" = false := by decide

end LocalLaw.Supplement
