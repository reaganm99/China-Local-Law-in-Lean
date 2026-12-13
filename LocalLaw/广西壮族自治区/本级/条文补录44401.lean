import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十五条（节选）　农村公路养护应当按照国家和自治区技术规范和操作规程进行，做好路基、路面、桥梁、隧道、涵洞以及有关设施的养护工作。
适用对象与法定事项的地方条文列举
-/
-- 须按国家和自治区技术规范及操作规程养护的部分对象。第一项取「农村公路养护」这类主体或条件，第二项取「路基」这类对应事项。
def listedPair_b794883fe0ab_25 (scope item : String) : Bool :=
  (["农村公路养护"] : List String).contains scope && (["路基", "路面", "桥梁", "隧道", "涵洞"] : List String).contains item
theorem rule_b794883fe0ab_25 (s i : String) :
    listedPair_b794883fe0ab_25 s i = true ↔ s ∈ (["农村公路养护"] : List String) ∧ i ∈ (["路基", "路面", "桥梁", "隧道", "涵洞"] : List String) := by
  simp only [listedPair_b794883fe0ab_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b794883fe0ab_25 "农村公路养护" "路基" = true := by decide
example : listedPair_b794883fe0ab_25 "农村公路养护" "涵洞" = true := by decide
example : listedPair_b794883fe0ab_25 "农村公路养护" "未列事项" = false := by decide
example : listedPair_b794883fe0ab_25 "未列对象" "涵洞" = false := by decide

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第三十二条（节选）　屠宰、经营或者运输动物和动物产品的货主或者承运人，应当持有有效的检疫证明、检疫标志或者畜禽标识。禁止转让、伪造、变造、冒用检疫证明、检疫标志或者畜禽标识。
适用对象与法定事项的地方条文列举
-/
-- 仅译第二句所列禁止行为和对应的证明标识。第一项取「转让」这类主体或条件，第二项取「检疫证明」这类对应事项。
def listedPair_3e6731c08208_32 (scope item : String) : Bool :=
  (["转让", "伪造", "变造", "冒用"] : List String).contains scope && (["检疫证明", "检疫标志", "畜禽标识"] : List String).contains item
theorem rule_3e6731c08208_32 (s i : String) :
    listedPair_3e6731c08208_32 s i = true ↔ s ∈ (["转让", "伪造", "变造", "冒用"] : List String) ∧ i ∈ (["检疫证明", "检疫标志", "畜禽标识"] : List String) := by
  simp only [listedPair_3e6731c08208_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3e6731c08208_32 "转让" "检疫证明" = true := by decide
example : listedPair_3e6731c08208_32 "冒用" "畜禽标识" = true := by decide
example : listedPair_3e6731c08208_32 "转让" "未列事项" = false := by decide
example : listedPair_3e6731c08208_32 "未列对象" "畜禽标识" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二条（节选）　本办法所称农业技术，是指应用于种植业、林业、畜牧业、渔业的科研成果和实用技术，包括良种繁育、施用肥料、病虫草鼠害防治、饲料加工、栽培和养殖技术，捕捞技术，农副产品加工、保鲜、贮运技术，农业机械技术和农用航空技术，农田水利、土壤改良与水土保持技术，农村供水、农村能源利用和农业环境保护技术，农业气象技术以及农业经营管理技术等。
适用对象与法定事项的地方条文列举
-/
-- 农业技术定义的适用行业和成果类型。第一项取「种植业」这类主体或条件，第二项取「科研成果」这类对应事项。
def listedPair_6397d64f1279_2 (scope item : String) : Bool :=
  (["种植业", "林业", "畜牧业", "渔业"] : List String).contains scope && (["科研成果", "实用技术"] : List String).contains item
theorem rule_6397d64f1279_2 (s i : String) :
    listedPair_6397d64f1279_2 s i = true ↔ s ∈ (["种植业", "林业", "畜牧业", "渔业"] : List String) ∧ i ∈ (["科研成果", "实用技术"] : List String) := by
  simp only [listedPair_6397d64f1279_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6397d64f1279_2 "种植业" "科研成果" = true := by decide
example : listedPair_6397d64f1279_2 "渔业" "实用技术" = true := by decide
example : listedPair_6397d64f1279_2 "种植业" "未列事项" = false := by decide
example : listedPair_6397d64f1279_2 "未列对象" "实用技术" = false := by decide

end LocalLaw.Supplement
