import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十九条（节选）　自贸试验区服务和融入“一带一路”建设、长江经济带发展和长三角区域一体化发展等国家战略，增强对区域经济发展的示范引领和辐射带动作用。
区域协作及地方政策中明确对应的对象与事项
-/
-- 服务和融入的国家战略。第一项取「自贸试验区」这类主体或条件，第二项取「“一带一路”建设」这类对应事项。
def listedPair_3add263d9e0c_59 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["“一带一路”建设", "长江经济带发展", "长三角区域一体化发展"] : List String).contains item
theorem rule_3add263d9e0c_59 (s i : String) :
    listedPair_3add263d9e0c_59 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["“一带一路”建设", "长江经济带发展", "长三角区域一体化发展"] : List String) := by
  simp only [listedPair_3add263d9e0c_59, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3add263d9e0c_59 "自贸试验区" "“一带一路”建设" = true := by decide
example : listedPair_3add263d9e0c_59 "自贸试验区" "长三角区域一体化发展" = true := by decide
example : listedPair_3add263d9e0c_59 "自贸试验区" "未列事项" = false := by decide
example : listedPair_3add263d9e0c_59 "未列对象" "长三角区域一体化发展" = false := by decide

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十一条（节选）　自贸试验区服务长江经济带高质量发展，加快产业绿色低碳发展，建立健全生态环境保护修复、生态补偿和区域协作等机制。
区域协作及地方政策中明确对应的对象与事项
-/
-- 建立健全机制的领域。第一项取「自贸试验区」这类主体或条件，第二项取「生态环境保护修复」这类对应事项。
def listedPair_3add263d9e0c_61 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["生态环境保护修复", "生态补偿", "区域协作"] : List String).contains item
theorem rule_3add263d9e0c_61 (s i : String) :
    listedPair_3add263d9e0c_61 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["生态环境保护修复", "生态补偿", "区域协作"] : List String) := by
  simp only [listedPair_3add263d9e0c_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3add263d9e0c_61 "自贸试验区" "生态环境保护修复" = true := by decide
example : listedPair_3add263d9e0c_61 "自贸试验区" "区域协作" = true := by decide
example : listedPair_3add263d9e0c_61 "自贸试验区" "未列事项" = false := by decide
example : listedPair_3add263d9e0c_61 "未列对象" "区域协作" = false := by decide

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十二条（节选）　自贸试验区加强与长三角其他自贸试验区协作联动，主动服务长三角区域重点产业的优化布局和统筹发展，共同推动在投资管理、贸易监管、金融开放、人才流动、风险管控等方面形成改革试点经验。
区域协作及地方政策中明确对应的对象与事项
-/
-- 协作联动的区域伙伴。第一项取「自贸试验区」这类主体或条件，第二项取「长三角其他自贸试验区」这类对应事项。
def listedPair_3add263d9e0c_62 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["长三角其他自贸试验区"] : List String).contains item
theorem rule_3add263d9e0c_62 (s i : String) :
    listedPair_3add263d9e0c_62 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["长三角其他自贸试验区"] : List String) := by
  simp only [listedPair_3add263d9e0c_62, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3add263d9e0c_62 "自贸试验区" "长三角其他自贸试验区" = true := by decide
example : listedPair_3add263d9e0c_62 "自贸试验区" "长三角其他自贸试验区" = true := by decide
example : listedPair_3add263d9e0c_62 "自贸试验区" "未列事项" = false := by decide
example : listedPair_3add263d9e0c_62 "未列对象" "长三角其他自贸试验区" = false := by decide

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第六十三条（节选）　自贸试验区加强与苏南国家自主创新示范区、长三角区域其他国家级开发区、国际合作园区、海关特殊监管区域、口岸等重要开放平台联动发展，放大自贸试验区辐射带动效应，促进创新要素自由流动与高效配置。
区域协作及地方政策中明确对应的对象与事项
-/
-- 联动发展的开放平台。第一项取「自贸试验区」这类主体或条件，第二项取「苏南国家自主创新示范区」这类对应事项。
def listedPair_3add263d9e0c_63 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["苏南国家自主创新示范区", "长三角区域其他国家级开发区", "国际合作园区", "海关特殊监管区域"] : List String).contains item
theorem rule_3add263d9e0c_63 (s i : String) :
    listedPair_3add263d9e0c_63 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["苏南国家自主创新示范区", "长三角区域其他国家级开发区", "国际合作园区", "海关特殊监管区域"] : List String) := by
  simp only [listedPair_3add263d9e0c_63, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3add263d9e0c_63 "自贸试验区" "苏南国家自主创新示范区" = true := by decide
example : listedPair_3add263d9e0c_63 "自贸试验区" "海关特殊监管区域" = true := by decide
example : listedPair_3add263d9e0c_63 "自贸试验区" "未列事项" = false := by decide
example : listedPair_3add263d9e0c_63 "未列对象" "海关特殊监管区域" = false := by decide

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十六条（节选）　试验区建设两岸电子商务经济合作区，推动与台湾地区在电子商务相关领域的投资与合作。
区域协作及地方政策中明确对应的对象与事项
-/
-- 仅限试验区电子商务相关事项。第一项取「台湾地区」这类主体或条件，第二项取「投资」这类对应事项。
def listedPair_7fc69fc23cde_26 (scope item : String) : Bool :=
  (["台湾地区"] : List String).contains scope && (["投资", "合作"] : List String).contains item
theorem rule_7fc69fc23cde_26 (s i : String) :
    listedPair_7fc69fc23cde_26 s i = true ↔ s ∈ (["台湾地区"] : List String) ∧ i ∈ (["投资", "合作"] : List String) := by
  simp only [listedPair_7fc69fc23cde_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7fc69fc23cde_26 "台湾地区" "投资" = true := by decide
example : listedPair_7fc69fc23cde_26 "台湾地区" "合作" = true := by decide
example : listedPair_7fc69fc23cde_26 "台湾地区" "未列事项" = false := by decide
example : listedPair_7fc69fc23cde_26 "未列对象" "合作" = false := by decide

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第二十九条（节选）　试验区探索与台湾地区在金融机构准入、金融业务、金融市场、金融产品等方面合作的具体途径，拓展两岸金融合作领域。
区域协作及地方政策中明确对应的对象与事项
-/
-- 试验区探索的金融合作领域。第一项取「台湾地区」这类主体或条件，第二项取「金融机构准入」这类对应事项。
def listedPair_7fc69fc23cde_29 (scope item : String) : Bool :=
  (["台湾地区"] : List String).contains scope && (["金融机构准入", "金融业务", "金融市场", "金融产品"] : List String).contains item
theorem rule_7fc69fc23cde_29 (s i : String) :
    listedPair_7fc69fc23cde_29 s i = true ↔ s ∈ (["台湾地区"] : List String) ∧ i ∈ (["金融机构准入", "金融业务", "金融市场", "金融产品"] : List String) := by
  simp only [listedPair_7fc69fc23cde_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7fc69fc23cde_29 "台湾地区" "金融机构准入" = true := by decide
example : listedPair_7fc69fc23cde_29 "台湾地区" "金融产品" = true := by decide
example : listedPair_7fc69fc23cde_29 "台湾地区" "未列事项" = false := by decide
example : listedPair_7fc69fc23cde_29 "未列对象" "金融产品" = false := by decide

end LocalLaw.Supplement
