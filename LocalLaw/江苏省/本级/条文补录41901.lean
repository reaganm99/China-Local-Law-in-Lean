import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十五条（节选）　自贸试验区建立跨部门、跨区域的信息互换、监管互认和执法互助机制，
地方条文中可独立核对的职责、事项和对象
-/
-- 自贸试验区建立机制的范围和事项。第一项取「跨部门」这类主体或条件，第二项取「信息互换」这类对应事项。
def listedPair_3add263d9e0c_35 (scope item : String) : Bool :=
  (["跨部门", "跨区域"] : List String).contains scope && (["信息互换", "监管互认", "执法互助"] : List String).contains item
theorem rule_3add263d9e0c_35 (s i : String) :
    listedPair_3add263d9e0c_35 s i = true ↔ s ∈ (["跨部门", "跨区域"] : List String) ∧ i ∈ (["信息互换", "监管互认", "执法互助"] : List String) := by
  simp only [listedPair_3add263d9e0c_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3add263d9e0c_35 "跨部门" "信息互换" = true := by decide
example : listedPair_3add263d9e0c_35 "跨区域" "执法互助" = true := by decide
example : listedPair_3add263d9e0c_35 "跨部门" "未列事项" = false := by decide
example : listedPair_3add263d9e0c_35 "未列对象" "执法互助" = false := by decide

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第三十七条（节选）　自贸试验区推进实体经济创新发展，探索产业转型升级和开放合作新模式，
地方条文中可独立核对的职责、事项和对象
-/
-- 探索新模式的两个方向。第一项取「自贸试验区」这类主体或条件，第二项取「产业转型升级」这类对应事项。
def listedPair_3add263d9e0c_37 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["产业转型升级", "开放合作"] : List String).contains item
theorem rule_3add263d9e0c_37 (s i : String) :
    listedPair_3add263d9e0c_37 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["产业转型升级", "开放合作"] : List String) := by
  simp only [listedPair_3add263d9e0c_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3add263d9e0c_37 "自贸试验区" "产业转型升级" = true := by decide
example : listedPair_3add263d9e0c_37 "自贸试验区" "开放合作" = true := by decide
example : listedPair_3add263d9e0c_37 "自贸试验区" "未列事项" = false := by decide
example : listedPair_3add263d9e0c_37 "未列对象" "开放合作" = false := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二十七条（节选）　国防教育教员应当热爱国防教育事业，具有基本国防知识
地方条文中可独立核对的职责、事项和对象
-/
-- 任教要求中的部分条件。第一项取「国防教育教员」这类主体或条件，第二项取「热爱国防教育事业」这类对应事项。
def listedPair_3954124550da_27 (scope item : String) : Bool :=
  (["国防教育教员"] : List String).contains scope && (["热爱国防教育事业", "基本国防知识"] : List String).contains item
theorem rule_3954124550da_27 (s i : String) :
    listedPair_3954124550da_27 s i = true ↔ s ∈ (["国防教育教员"] : List String) ∧ i ∈ (["热爱国防教育事业", "基本国防知识"] : List String) := by
  simp only [listedPair_3954124550da_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3954124550da_27 "国防教育教员" "热爱国防教育事业" = true := by decide
example : listedPair_3954124550da_27 "国防教育教员" "基本国防知识" = true := by decide
example : listedPair_3954124550da_27 "国防教育教员" "未列事项" = false := by decide
example : listedPair_3954124550da_27 "未列对象" "基本国防知识" = false := by decide

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第三十七条（节选）　本办法所指森林资源，包括森林、林木和林地，
地方条文中可独立核对的职责、事项和对象
-/
-- 本办法列举的资源范围。第一项取「森林资源」这类主体或条件，第二项取「森林」这类对应事项。
def listedPair_00d744c7fbe9_37 (scope item : String) : Bool :=
  (["森林资源"] : List String).contains scope && (["森林", "林木", "林地"] : List String).contains item
theorem rule_00d744c7fbe9_37 (s i : String) :
    listedPair_00d744c7fbe9_37 s i = true ↔ s ∈ (["森林资源"] : List String) ∧ i ∈ (["森林", "林木", "林地"] : List String) := by
  simp only [listedPair_00d744c7fbe9_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_00d744c7fbe9_37 "森林资源" "森林" = true := by decide
example : listedPair_00d744c7fbe9_37 "森林资源" "林地" = true := by decide
example : listedPair_00d744c7fbe9_37 "森林资源" "未列事项" = false := by decide
example : listedPair_00d744c7fbe9_37 "未列对象" "林地" = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第十七条（节选）　娱乐场所以及酒吧、网吧、旅馆、会所、俱乐部、洗浴店、按摩店、美容美发室等服务场所应当依法落实禁毒防范措施，公布举报电话，
地方条文中可独立核对的职责、事项和对象
-/
-- 所列服务场所应履行的公开告知事项。第一项取「酒吧」这类主体或条件，第二项取「公布举报电话」这类对应事项。
def listedPair_e3534dd3b7ce_17 (scope item : String) : Bool :=
  (["酒吧", "网吧", "旅馆", "会所", "俱乐部", "洗浴店", "按摩店", "美容美发室"] : List String).contains scope && (["公布举报电话"] : List String).contains item
theorem rule_e3534dd3b7ce_17 (s i : String) :
    listedPair_e3534dd3b7ce_17 s i = true ↔ s ∈ (["酒吧", "网吧", "旅馆", "会所", "俱乐部", "洗浴店", "按摩店", "美容美发室"] : List String) ∧ i ∈ (["公布举报电话"] : List String) := by
  simp only [listedPair_e3534dd3b7ce_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3534dd3b7ce_17 "酒吧" "公布举报电话" = true := by decide
example : listedPair_e3534dd3b7ce_17 "美容美发室" "公布举报电话" = true := by decide
example : listedPair_e3534dd3b7ce_17 "酒吧" "未列事项" = false := by decide
example : listedPair_e3534dd3b7ce_17 "未列对象" "公布举报电话" = false := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第三条（节选）　本条例所称红色资源，是指中国共产党领导全国各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的，
地方条文中可独立核对的职责、事项和对象
-/
-- 定义的历史时期范围，价值条件另计。第一项取「红色资源」这类主体或条件，第二项取「新民主主义革命时期」这类对应事项。
def listedPair_0b778cd6cc46_3 (scope item : String) : Bool :=
  (["红色资源"] : List String).contains scope && (["新民主主义革命时期", "社会主义革命和建设时期", "改革开放和社会主义现代化建设新时期", "中国特色社会主义新时代"] : List String).contains item
theorem rule_0b778cd6cc46_3 (s i : String) :
    listedPair_0b778cd6cc46_3 s i = true ↔ s ∈ (["红色资源"] : List String) ∧ i ∈ (["新民主主义革命时期", "社会主义革命和建设时期", "改革开放和社会主义现代化建设新时期", "中国特色社会主义新时代"] : List String) := by
  simp only [listedPair_0b778cd6cc46_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0b778cd6cc46_3 "红色资源" "新民主主义革命时期" = true := by decide
example : listedPair_0b778cd6cc46_3 "红色资源" "中国特色社会主义新时代" = true := by decide
example : listedPair_0b778cd6cc46_3 "红色资源" "未列事项" = false := by decide
example : listedPair_0b778cd6cc46_3 "未列对象" "中国特色社会主义新时代" = false := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十九条（节选）　本条例所称的艾滋病（AIDS），是指获得性免疫缺陷综合症。
地方条文中可独立核对的职责、事项和对象
-/
-- 按原文用语核对所称疾病的全称。第一项取「艾滋病（AIDS）」这类主体或条件，第二项取「获得性免疫缺陷综合症」这类对应事项。
def listedPair_bad29c58b597_39 (scope item : String) : Bool :=
  (["艾滋病（AIDS）"] : List String).contains scope && (["获得性免疫缺陷综合症"] : List String).contains item
theorem rule_bad29c58b597_39 (s i : String) :
    listedPair_bad29c58b597_39 s i = true ↔ s ∈ (["艾滋病（AIDS）"] : List String) ∧ i ∈ (["获得性免疫缺陷综合症"] : List String) := by
  simp only [listedPair_bad29c58b597_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bad29c58b597_39 "艾滋病（AIDS）" "获得性免疫缺陷综合症" = true := by decide
example : listedPair_bad29c58b597_39 "艾滋病（AIDS）" "获得性免疫缺陷综合症" = true := by decide
example : listedPair_bad29c58b597_39 "艾滋病（AIDS）" "未列事项" = false := by decide
example : listedPair_bad29c58b597_39 "未列对象" "获得性免疫缺陷综合症" = false := by decide

end LocalLaw.Supplement
